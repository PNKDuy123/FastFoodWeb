package servlet;

import java.io.IOException;
import java.util.List;

import model.Cart;
import model.User;
import dao.CartDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?redirect=cart");
            return;
        }
        
        // Lấy danh sách giỏ hàng
        List<Cart> cartList = cartDAO.getCartByUserId(user.getUserId());
        double total = cartDAO.getCartTotal(user.getUserId());
        
        request.setAttribute("cartItems", cartList);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "add":
                    addToCart(request, response, user);
                    break;
                case "update":
                    updateCart(request, response);
                    break;
                case "remove":
                    removeFromCart(request, response);
                    break;
                case "clear":
                    clearCart(request, response, user);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/cart");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/cart?error=true");
        }
    }
    
    private void addToCart(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        Cart cart = new Cart(user.getUserId(), productId, quantity);
        
        if (cartDAO.addToCart(cart)) {
            response.sendRedirect(request.getContextPath() + "/cart?add=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/cart?add=error");
        }
    }
    
    private void updateCart(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        if (quantity <= 0) {
            cartDAO.removeFromCart(cartId);
        } else {
            cartDAO.updateCartQuantity(cartId, quantity);
        }
        
        response.sendRedirect(request.getContextPath() + "/cart");
    }
    
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        
        cartDAO.removeFromCart(cartId);
        response.sendRedirect(request.getContextPath() + "/cart");
    }
    
    private void clearCart(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {
        cartDAO.clearCart(user.getUserId());
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}