package servlet;

import java.io.IOException;
import java.util.List;

import model.Product;
import dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product-detail")
public class ProductDetailServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String productIdParam = request.getParameter("id");
        
        // Kiểm tra tham số ID có tồn tại không
        if (productIdParam == null || productIdParam.isEmpty()) {
            request.setAttribute("error", "Không tìm thấy sản phẩm!");
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        
        try {
            int productId = Integer.parseInt(productIdParam);
            
            // Lấy thông tin sản phẩm
            Product product = productDAO.getProductById(productId);
            
            // Kiểm tra sản phẩm có tồn tại không
            if (product == null) {
                request.setAttribute("error", "Sản phẩm không tồn tại!");
                response.sendRedirect(request.getContextPath() + "/index.jsp");
                return;
            }
            
            // Lấy danh sách sản phẩm liên quan (cùng category, tối đa 4 sản phẩm)
            List<Product> relatedProducts = productDAO.getProductsByCategory(product.getCategory(), 4);
            
            // Loại bỏ sản phẩm hiện tại khỏi danh sách sản phẩm liên quan
            relatedProducts.removeIf(p -> p.getProductId() == productId);
            
            // Nếu không đủ 4 sản phẩm cùng category, lấy thêm sản phẩm mới nhất
            if (relatedProducts.size() < 4) {
                List<Product> latestProducts = productDAO.getLatestProducts(4);
                for (Product p : latestProducts) {
                    if (p.getProductId() != productId && 
                        !relatedProducts.contains(p) && 
                        relatedProducts.size() < 4) {
                        relatedProducts.add(p);
                    }
                }
            }
            
            // Đặt attributes
            request.setAttribute("product", product);
            request.setAttribute("relatedProducts", relatedProducts);
            
            // Forward đến trang chi tiết sản phẩm
            request.getRequestDispatcher("product-detail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            // ID không hợp lệ
            request.setAttribute("error", "ID sản phẩm không hợp lệ!");
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        } catch (Exception e) {
            // Lỗi khác
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra khi tải sản phẩm!");
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect POST requests to GET
        doGet(request, response);
    }
}