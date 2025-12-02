package servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;


import dao.OrderDAO;
import dao.CartDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Order;
import model.OrderDetail;
import model.User;
import model.Cart;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private OrderDAO orderDAO;
    private CartDAO cartDAO;
    
    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
        cartDAO = new CartDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Kiểm tra đăng nhập
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "history";
        }
        
        try {
            switch (action) {
                case "history":
                    showOrderHistory(request, response, user);
                    break;
                case "detail":
                    showOrderDetail(request, response);
                    break;
                case "cancel":
                    cancelOrder(request, response);
                    break;
                case "reorder":
                    reorder(request, response, user);
                    break;
                default:
                    showOrderHistory(request, response, user);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("order.jsp?error=" + 
                java.net.URLEncoder.encode("Có lỗi xảy ra!", "UTF-8"));
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                createOrder(request, response, user);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=" + 
                java.net.URLEncoder.encode("Đặt hàng thất bại!", "UTF-8"));
        }
    }
    
    // Hiển thị lịch sử đơn hàng
    private void showOrderHistory(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        List<Order> orders = orderDAO.getOrdersByUserId(user.getUserId());
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("order.jsp").forward(request, response);
    }
    
    // Hiển thị chi tiết đơn hàng (AJAX)
    private void showOrderDetail(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        Order order = orderDAO.getOrderById(orderId);
        
        if (order != null) {
            request.setAttribute("selectedOrder", order);
            request.getRequestDispatcher("order-detail-content.jsp").forward(request, response);
        } else {
            response.getWriter().write("<div class='error-message'>" +
                "<i class='fas fa-exclamation-triangle'></i>" +
                "<p>Không tìm thấy đơn hàng!</p></div>");
        }
    }
    
    // Tạo đơn hàng mới
    private void createOrder(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        
        try {
            // Lấy giỏ hàng
            List<Cart> cartItems = cartDAO.getCartByUserId(user.getUserId());
            
            if (cartItems == null || cartItems.isEmpty()) {
                response.sendRedirect("cart.jsp?error=" + 
                    java.net.URLEncoder.encode("Giỏ hàng trống!", "UTF-8"));
                return;
            }
            
            // Tính tổng tiền
            double total = cartDAO.getCartTotal(user.getUserId());
            
            // Thêm phí ship nếu < 200k
            if (total < 200000) {
                total += 20000;
            }
            
            // Tạo đơn hàng
            Order order = new Order();
            order.setUserId(user.getUserId());
            order.setTotalAmount(BigDecimal.valueOf(total));
            order.setStatus("Pending");
            
            int orderId = orderDAO.createOrder(order);
            
            if (orderId > 0) {
                // Thêm chi tiết đơn hàng
                for (Cart item : cartItems) {
                    OrderDetail detail = new OrderDetail();
                    detail.setOrderId(orderId);
                    detail.setProductId(item.getProductId());
                    detail.setQuantity(item.getQuantity());
                    detail.setPrice(BigDecimal.valueOf(item.getProductPrice()));
                    
                    orderDAO.addOrderDetail(detail);
                }
                
                // Xóa giỏ hàng sau khi đặt hàng thành công
                cartDAO.clearCart(user.getUserId());
                
                // Chuyển đến trang thành công
                response.sendRedirect("order-success.jsp?orderId=" + orderId);
            } else {
                response.sendRedirect("cart.jsp?error=" + 
                    java.net.URLEncoder.encode("Đặt hàng thất bại!", "UTF-8"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=" + 
                java.net.URLEncoder.encode("Có lỗi xảy ra khi đặt hàng!", "UTF-8"));
        }
    }
    
    // Hủy đơn hàng
    private void cancelOrder(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            Order order = orderDAO.getOrderById(orderId);
            
            if (order != null && "Pending".equals(order.getStatus())) {
                boolean success = orderDAO.updateOrderStatus(orderId, "Cancelled");
                
                if (success) {
                    response.sendRedirect("order?action=history&success=" + 
                        java.net.URLEncoder.encode("Đã hủy đơn hàng thành công!", "UTF-8"));
                } else {
                    response.sendRedirect("order?action=history&error=" + 
                        java.net.URLEncoder.encode("Hủy đơn hàng thất bại!", "UTF-8"));
                }
            } else {
                response.sendRedirect("order?action=history&error=" + 
                    java.net.URLEncoder.encode("Không thể hủy đơn hàng này!", "UTF-8"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("order?action=history&error=" + 
                java.net.URLEncoder.encode("Có lỗi xảy ra!", "UTF-8"));
        }
    }
    
    // Đặt lại đơn hàng
    private void reorder(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        
        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            Order order = orderDAO.getOrderById(orderId);
            
            if (order != null) {
                // Xóa giỏ hàng hiện tại
                cartDAO.clearCart(user.getUserId());
                
                // Thêm các sản phẩm từ đơn hàng cũ vào giỏ hàng
                List<OrderDetail> orderDetails = order.getOrderDetails();
                
                for (OrderDetail detail : orderDetails) {
                    Cart cartItem = new Cart();
                    cartItem.setUserId(user.getUserId());
                    cartItem.setProductId(detail.getProductId());
                    cartItem.setQuantity(detail.getQuantity());
                    
                    cartDAO.addToCart(cartItem);
                }
                
                response.sendRedirect("cart.jsp?success=" + 
                    java.net.URLEncoder.encode("Đã thêm lại sản phẩm vào giỏ hàng!", "UTF-8"));
            } else {
                response.sendRedirect("order?action=history&error=" + 
                    java.net.URLEncoder.encode("Không tìm thấy đơn hàng!", "UTF-8"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("order?action=history&error=" + 
                java.net.URLEncoder.encode("Có lỗi xảy ra!", "UTF-8"));
        }
    }
}