<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="model.Product" %>
<%@ page import="java.util.List" %>
<%
    String contextPath = request.getContextPath();
    ProductDAO productDAO = new ProductDAO();
    // Get latest products
    List<Product> latestProducts = productDAO.getLatestProducts(8);
    // Get products by category
    List<Product> burgers = productDAO.getProductsByCategory("Burger", 4);
    List<Product> pizzas = productDAO.getProductsByCategory("Pizza", 4);
    List<Product> drinks = productDAO.getProductsByCategory("Đồ uống", 4);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FastFood - Trang chủ</title>
    <!-- CSS -->
    <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/header.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/footer.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/product.css">
</head>
<body>
    <div class="wrapper">
        <!-- Header -->
        <%@ include file="includes/header.jsp" %>
        <!-- Banner -->
        <%@ include file="includes/banner.jsp" %>
        <!-- Main Content -->
        <main class="content">
            <div class="container">
                <!-- Welcome Section -->
                <section class="welcome-section text-center mb-3">
                    <h2>Chào mừng đến với FastFood</h2>
                    <p style="font-size: 18px; color: #666; max-width: 800px; margin: 0 auto;">
                        Thưởng thức những món ăn nhanh ngon miệng, được chế biến từ nguyên liệu tươi ngon nhất
                    </p>
                </section>
                <!-- Features -->
                <section class="features mb-3" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
                    <div class="feature-card" style="background: white; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
                        <i class="fas fa-shipping-fast" style="font-size: 48px; color: #666666; margin-bottom: 15px;"></i>
                        <h3 style="margin-bottom: 10px;">Giao hàng nhanh</h3>
                        <p style="color: #666;">Miễn phí ship cho đơn từ 200k</p>
                    </div>
                    <div class="feature-card" style="background: white; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
                        <i class="fas fa-shield-alt" style="font-size: 48px; color: #666666; margin-bottom: 15px;"></i>
                        <h3 style="margin-bottom: 10px;">An toàn vệ sinh</h3>
                        <p style="color: #666;">Cam kết chất lượng 100%</p>
                    </div>
                    <div class="feature-card" style="background: white; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
                        <i class="fas fa-tags" style="font-size: 48px; color: #666666; margin-bottom: 15px;"></i>
                        <h3 style="margin-bottom: 10px;">Giá tốt nhất</h3>
                        <p style="color: #666;">Nhiều ưu đãi hấp dẫn</p>
                    </div>
                    <div class="feature-card" style="background: white; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
                        <i class="fas fa-headset" style="font-size: 48px; color: #666666; margin-bottom: 15px;"></i>
                        <h3 style="margin-bottom: 10px;">Hỗ trợ 24/7</h3>
                        <p style="color: #666;">Luôn sẵn sàng phục vụ bạn</p>
                    </div>
                </section>
                <!-- Latest Products -->
                <section class="products-section mb-3">
                    <h2 class="text-center mb-2" style="font-size: 32px; color: #2c3e50;">
                        <i class="fas fa-fire"></i> Sản phẩm mới nhất
                    </h2>
                    <div class="products-grid">
                        <% for (Product product : latestProducts) { %>
                            <div class="product-card">
                                <div class="product-image">
                                    <span class="product-badge new">Mới</span>
                                    <img src="<%= contextPath %>/image?id=<%= product.getProductId() %>" alt="<%= product.getName() %>" onerror="this.src='<%= contextPath %>/images/no-image.png'">
                                    <a href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>" class="quick-view">Xem chi tiết</a>
                                </div>
                                <div class="product-info">
                                    <div class="product-category">
                                        <%= product.getCategory() %>
                                    </div>
                                    <h3 class="product-name">
                                        <a href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>">
                                            <%= product.getName() %>
                                        </a>
                                    </h3>
                                    <% if (product.getDescription() != null && !product.getDescription().isEmpty()) { %>
                                        <p class="product-description">
                                            <%= product.getDescription() %>
                                        </p>
                                    <% } %>
                                    <div class="product-price">
                                        <span class="price">
                                            <%= String.format("%,.0f", product.getPrice()) %>đ
                                        </span>
                                    </div>
                                    <button class="add-to-cart-btn" data-product-id="<%= product.getProductId() %>">
                                        <i class="fas fa-shopping-cart"></i> Thêm vào giỏ
                                    </button>
                                </div>
                            </div>
                        <% } %>
                    </div>
                    <div class="text-center mt-3">
                        <a href="<%= contextPath %>/products.jsp" class="btn btn-primary" style="padding: 15px 40px; font-size: 18px;">
                            Xem tất cả sản phẩm <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </section>
                <!-- Burger Category -->
                <% if (!burgers.isEmpty()) { %>
                    <section class="products-section mb-3">
                        <h2 class="text-center mb-2" style="font-size: 32px; color: #2c3e50;">
                            <i class="fas fa-hamburger"></i> Burger
                        </h2>
                        <div class="products-grid">
                            <% for (Product product : burgers) { %>
                                <div class="product-card">
                                    <div class="product-image">
                                        <img src="<%= contextPath %>/image?id=<%= product.getProductId() %>" alt="<%= product.getName() %>" onerror="this.src='<%= contextPath %>/images/no-image.png'">
                                    </div>
                                    <div class="product-info">
                                        <h3 class="product-name">
                                            <a href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>">
                                                <%= product.getName() %>
                                            </a>
                                        </h3>
                                        <div class="product-price">
                                            <span class="price">
                                                <%= String.format("%,.0f", product.getPrice()) %>đ
                                            </span>
                                        </div>
                                        <button class="add-to-cart-btn" data-product-id="<%= product.getProductId() %>">
                                            <i class="fas fa-shopping-cart"></i> Thêm vào giỏ
                                        </button>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    </section>
                <% } %>
                <!-- Pizza Category -->
                <% if (!pizzas.isEmpty()) { %>
                    <section class="products-section mb-3">
                        <h2 class="text-center mb-2" style="font-size: 32px; color: #2c3e50;">
                            <i class="fas fa-pizza-slice"></i> Pizza
                        </h2>
                        <div class="products-grid">
                            <% for (Product product : pizzas) { %>
                                <div class="product-card">
                                    <div class="product-image">
                                        \<img src="<%= contextPath %>/image?id=<%= product.getProductId() %>" alt="<%= product.getName() %>" onerror="this.src='<%= contextPath %>/images/no-image.png'">
                                    </div>
                                    <div class="product-info">
                                        <h3 class="product-name">
                                            <a href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>">
                                                <%= product.getName() %>
                                            </a>
                                        </h3>
                                        <div class="product-price">
                                            <span class="price">
                                                <%= String.format("%,.0f", product.getPrice()) %>đ
                                            </span>
                                        </div>
                                        <button class="add-to-cart-btn" data-product-id="<%= product.getProductId() %>">
                                            <i class="fas fa-shopping-cart"></i> Thêm vào giỏ
                                        </button>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    </section>
                <% } %>
            </div>
        </main>
        <!-- Footer -->
        <%@ include file="includes/footer.jsp" %>
    </div>
    <!-- JavaScript -->
    <script src="<%= contextPath %>/js/main.js"></script>
    <script src="<%= contextPath %>/js/cart.js"></script>
</body>
</html>