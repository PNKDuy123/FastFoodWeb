<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Product" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="java.util.List" %>

<%
    // Khởi tạo DAO và lấy danh sách categories
    ProductDAO dao = new ProductDAO();
    List<String> categories = dao.getAllCategories();

    // Lấy category hiện tại từ request
    String currentCategory = request.getParameter("category");

    // Lấy các sản phẩm phổ biến
    List<Product> popularProducts = dao.getLatestProducts(3);
    

%>

<aside class="sidebar">
    <!-- Category Menu -->
    <div class="sidebar-title">
        <i class="fas fa-list"></i> Danh mục sản phẩm
    </div>

    <ul class="category-menu">
        <li>
            <a href="<%= request.getContextPath() %>/products.jsp"
               class="<%= currentCategory == null ? "active" : "" %>">
                <span><i class="fas fa-th-large category-icon"></i> Tất cả sản phẩm</span>
                <span class="category-count"><%= dao.getTotalProducts() %></span>
            </a>
        </li>

        <% if (categories != null && !categories.isEmpty()) {
               for (String cat : categories) {
                   int count = dao.getProductsByCategory(cat).size();
        %>
            <li>
                <a href="<%= request.getContextPath() %>/products.jsp?category=<%= cat %>"
                   class="<%= cat.equals(currentCategory) ? "active" : "" %>">
                    <span><i class="fas fa-utensils category-icon"></i> <%= cat %></span>
                    <span class="category-count"><%= count %></span>
                </a>
            </li>
        <%   }
           } %>
    </ul>

    <!-- Price Filter -->
    <div class="filter-section">
        <h4><i class="fas fa-filter"></i> Lọc theo giá</h4>
        <form action="<%= request.getContextPath() %>/products.jsp" method="GET" class="filter-group">
            <% if (currentCategory != null) { %>
                <input type="hidden" name="category" value="<%= currentCategory %>">
            <% } %>
            <div class="price-range">
                <input type="number" name="minPrice" placeholder="Từ" min="0">
                <span>-</span>
                <input type="number" name="maxPrice" placeholder="Đến" min="0">
            </div>
            <button type="submit" class="filter-btn">
                <i class="fas fa-search"></i> Áp dụng
            </button>
        </form>
    </div>

    <!-- Special Offer -->
    <div class="special-offer">
        <h3><i class="fas fa-gift"></i> Ưu đãi đặc biệt</h3>
        <p>Giảm giá 20% cho đơn hàng đầu tiên!</p>
        <a href="<%= request.getContextPath() %>/register.jsp" class="btn">Đăng ký ngay</a>
    </div>

    <!-- Popular Products -->
    <div class="popular-products">
        <div class="sidebar-title">
            <i class="fas fa-fire"></i> Sản phẩm phổ biến
        </div>

        <% for (Product p : popularProducts) { %>
            <a href="<%= request.getContextPath() %>/product-detail?id=<%= p.getProductId() %>"
               class="popular-item">
               <img src="<%= request.getContextPath() %>/image?id=<%= p.getProductId() %>"
     alt="<%= p.getName() %>"
     onerror="this.src='<%= request.getContextPath() %>/images/no-image.png'">

                <div class="popular-item-info">
                    <h5><%= p.getName() %></h5>
                    <div class="popular-item-price">
                        <%= String.format("%,.0f", p.getPrice()) %>đ
                    </div>
                </div>
            </a>
        <% } %>
    </div>

    <!-- Contact Info Box -->
    <div class="sidebar-contact"
         style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-top: 20px; text-align: center;">
        <h4 style="color: #2c3e50; margin-bottom: 15px;">
            <i class="fas fa-headset"></i> Hỗ trợ khách hàng
        </h4>
        <p style="margin-bottom: 10px; color: #555;">Hotline</p>
        <p style="font-size: 24px; font-weight: bold; color: #e74c3c; margin-bottom: 15px;">
            1900 1234
        </p>
        <p style="font-size: 14px; color: #7f8c8d;">
            Thời gian: 8:00 - 22:00<br>
            Tất cả các ngày trong tuần
        </p>
    </div>
</aside>
