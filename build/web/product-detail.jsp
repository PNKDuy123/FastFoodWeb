<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.Product" %>
        <%@ page import="dao.ProductDAO" %>
            <%
    // Lấy product_id từ URL
    String productIdStr = request.getParameter("id");
    Product product = null;
    ProductDAO productDAO = new ProductDAO();

    if (productIdStr != null && !productIdStr.isEmpty()) {
        try {
            int productId = Integer.parseInt(productIdStr);
            product = productDAO.getProductById(productId);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    }

    // Nếu sản phẩm không tồn tại, redirect về trang chủ
    if (product == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>
                        <%= product.getName() %> - Fast Food
                    </title>
                    <link rel="stylesheet" href="css/style.css">
                    <link rel="stylesheet" href="css/product.css">
                    <link rel="stylesheet" href="css/header.css">
                    <link rel="stylesheet" href="css/footer.css">
                    <link rel="stylesheet" href="css/banner.css">
                    <link rel="stylesheet" href="css/product-detail.css">
                </head>

                <body>
                    <%@ include file="includes/header.jsp" %>
                        <%@ include file="includes/banner.jsp" %>

                            <div class="container">
                                <div class="main-content">
                                   

                                        <div class="content">
                                            <div class="breadcrumb">
                                                <a href="index.jsp">Trang chủ</a> /
                                                <a href="index.jsp?category=<%= product.getCategory() %>">
                                                    <%= product.getCategory() %>
                                                </a> /
                                                <span>
                                                    <%= product.getName() %>
                                                </span>
                                            </div>

                                            <div class="product-detail">
                                                <div class="product-image">
                                                   <img src="<%= request.getContextPath() %>/image?id=<%= product.getProductId() %>" alt="<%= product.getName() %>" onerror="this.src='<%= request.getContextPath() %>/images/no-image.png'">
                                                </div>

                                                <div class="product-info">
                                                    <h1 class="product-name">
                                                        <%= product.getName() %>
                                                    </h1>

                                                    <div class="product-category">
                                                        <strong>Danh mục:</strong>
                                                        <%= product.getCategory() %>
                                                    </div>

                                                    <div class="product-price">
                                                        <%= String.format("%,.0f", product.getPrice()) %>đ
                                                    </div>

                                                    <div class="product-description">
                                                        <h3>Mô tả sản phẩm</h3>
                                                        <p>
                                                            <%= product.getDescription() !=null ?
                                                                product.getDescription()
                                                                : "Sản phẩm chất lượng, ngon miệng, được chế biến từ nguyên liệu tươi sạch."
                                                                %>
                                                        </p>
                                                    </div>

                                                    <form action="cart" method="post" class="add-to-cart-form">
                                                        <input type="hidden" name="action" value="add">
                                                        <input type="hidden" name="productId"
                                                            value="<%= product.getProductId() %>">

                                                        <div class="quantity-selector">
                                                            <label for="quantity">Số lượng:</label>
                                                            <input type="number" id="quantity" name="quantity" value="1"
                                                                min="1" max="99">
                                                        </div>

                                                        <% if (session.getAttribute("user") !=null) { %>
                                                            <button type="submit" class="btn-add-cart">
                                                                <i class="icon-cart"></i> Thêm vào giỏ hàng
                                                            </button>
                                                            <% } else { %>
                                                                <a href="login.jsp" class="btn-add-cart">
                                                                    Đăng nhập để mua hàng
                                                                </a>
                                                                                                                                <% } %>
                                                    </form>

                                                    <div class="product-meta">
                                                        <p><strong>Mã sản phẩm:</strong> SP<%= String.format("%05d",
                                                                product.getProductId()) %>
                                                        </p>
                                                        <p><strong>Tình trạng:</strong> <span class="in-stock">Còn
                                                                hàng</span></p>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="related-products">
                                                <h2>Sản phẩm liên quan</h2>
                                                <div class="products-grid">
                                                    <% ProductDAO dao=new ProductDAO(); java.util.List<Product>
                                                        relatedProducts =
                                                        dao.getProductsByCategory(product.getCategory(), 4);
                                                        for (Product p : relatedProducts) {
                                                        if (p.getProductId() != product.getProductId()) {
                                                        %>
                                                        <div class="product-card">
                                                            <a href="product-detail.jsp?id=<%= p.getProductId() %>">
                                                                <img src="<%= request.getContextPath() %>/image?id=<%= p.getProductId() %> " alt="<%= p.getName()%>" onerror="this.src='<%= request.getContextPath() %>/images/no-image.png'"
                                                                <h3>
                                                                    <%= p.getName() %>
                                                                </h3>
                                                                <p class="price">
                                                                    <%= String.format("%,.0f", p.getPrice()) %>đ
                                                                </p>
                                                            </a>
                                                        </div>
                                                        <% } } %>
                                                </div>
                                            </div>
                                        </div>
                                </div>
                            </div>

                            <%@ include file="includes/footer.jsp" %>
                                <script src="js/main.js"></script>
                </body>

                </html>