<%@page import="dao.ProductDAO"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="dao.ProductDAO" %>
        <%@ page import="model.Product" %>
            <%@ page import="java.util.List" %>
                <%
    String contextPath = request.getContextPath();
    ProductDAO productDAO = new ProductDAO();

    // Get parameters
    String category = request.getParameter("category");
    String minPriceStr = request.getParameter("minPrice");
    String maxPriceStr = request.getParameter("maxPrice");
    String keyword = request.getParameter("keyword");

    // Get products
    List<Product> products;
    if (keyword != null && !keyword.trim().isEmpty()) {
        products = productDAO.searchProducts(keyword);
    } else if (minPriceStr != null && maxPriceStr != null) {
        double minPrice = Double.parseDouble(minPriceStr);
        double maxPrice = Double.parseDouble(maxPriceStr);
        products = productDAO.getProductsByPriceRange(minPrice, maxPrice);
    } else if (category != null && !category.isEmpty()) {
        products = productDAO.getProductsByCategory(category);
    } else {
        products = productDAO.getAllProducts();
    }
%>

                    <!DOCTYPE html>
                    <html lang="vi">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Sản phẩm - FastFood</title>

                        <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
                        <link rel="stylesheet" href="<%= contextPath %>/css/header.css">
                        <link rel="stylesheet" href="<%= contextPath %>/css/footer.css">
                        <link rel="stylesheet" href="<%= contextPath %>/css/menu.css">
                        <link rel="stylesheet" href="<%= contextPath %>/css/product.css">

                        <style>
                            .products-page {
                                display: flex;
                                gap: 30px;
                                margin-top: 30px;
                            }

                            .products-main {
                                flex: 1;
                            }

                            .products-header {
                                background: white;
                                padding: 20px;
                                border-radius: 8px;
                                margin-bottom: 20px;
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                            }

                            .products-count {
                                color: #7f8c8d;
                            }

                            .products-sort {
                                display: flex;
                                align-items: center;
                                gap: 10px;
                            }

                            .products-sort select {
                                padding: 8px 15px;
                                border: 1px solid #ddd;
                                border-radius: 5px;
                                cursor: pointer;
                            }

                            .no-products {
                                text-align: center;
                                padding: 60px 20px;
                                background: white;
                                border-radius: 8px;
                            }

                            .no-products i {
                                font-size: 64px;
                                color: #e74c3c;
                                margin-bottom: 20px;
                            }

                            @media (max-width: 992px) {
                                .products-page {
                                    flex-direction: column;
                                }
                            }
                        </style>
                    </head>

                    <body>
                        <div class="wrapper">
                            <%@ include file="includes/header.jsp" %>

                                <main class="content">
                                    <div class="container">
                                        <!-- Breadcrumb -->
                                        <nav style="margin: 20px 0;">
                                            <a href="<%= contextPath %>/index.jsp">Trang chủ</a> /
                                            <% if (category !=null) { %>
                                                <span>
                                                    <%= category %>
                                                </span>
                                                <% } else if (keyword !=null) { %>
                                                    <span>Tìm kiếm: "<%= keyword %>"</span>
                                                    <% } else { %>
                                                        <span>Tất cả sản phẩm</span>
                                                        <% } %>
                                        </nav>

                                        <div class="products-page">
                                            <!-- Sidebar Menu -->
                                            <div style="flex: 0 0 280px;">
                                                <%@ include file="includes/menu.jsp" %>
                                            </div>

                                            <!-- Products Main -->
                                            <div class="products-main">
                                                <!-- Products Header -->
                                                <div class="products-header">
                                                    <div>
                                                        <h2 style="margin: 0; color: #2c3e50;">
                                                            <% if (category !=null) { %>
                                                                <%= category %>
                                                                    <% } else if (keyword !=null) { %>
                                                                        Kết quả tìm kiếm
                                                                        <% } else { %>
                                                                            Tất cả sản phẩm
                                                                            <% } %>
                                                        </h2>
                                                        <p class="products-count">Tìm thấy <%= products.size() %> sản
                                                                phẩm</p>
                                                    </div>

                                                    <div class="products-sort">
                                                        <label for="sortBy">Sắp xếp:</label>
                                                        <select id="sortBy" onchange="sortProducts(this.value)">
                                                            <option value="default">Mặc định</option>
                                                            <option value="name-asc">Tên: A-Z</option>
                                                            <option value="name-desc">Tên: Z-A</option>
                                                            <option value="price-asc">Giá: Thấp đến cao</option>
                                                            <option value="price-desc">Giá: Cao đến thấp</option>
                                                            <option value="newest">Mới nhất</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <!-- Products Grid -->
                                                <% if (products.isEmpty()) { %>
                                                    <div class="no-products">
                                                        <i class="fas fa-shopping-bag"></i>
                                                        <h3>Không tìm thấy sản phẩm</h3>
                                                        <p>Vui lòng thử lại với từ khóa khác hoặc xem tất cả sản phẩm
                                                        </p>
                                                        <a href="<%= contextPath %>/products.jsp"
                                                            class="btn btn-primary mt-2">
                                                            Xem tất cả sản phẩm
                                                        </a>
                                                    </div>
                                                    <% } else { %>
                                                        <div class="products-grid" id="productsGrid">
                                                            <% for (Product product : products) { %>
                                                                <div class="product-card"
                                                                    data-name="<%= product.getName() %>"
                                                                    data-price="<%= product.getPrice() %>"
                                                                    data-date="<%= product.getCreatedAt() != null ? product.getCreatedAt().getTime() : 0 %>">
                                                                    <div class="product-image">
                                                                        <img src="<%= contextPath %>/image?id=<%= product.getProductId() %>" alt="<%= product.getName() %>" onerror="this.src='<%= contextPath %>/images/no-image.png'">
                                                                        <a href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>"
                                                                            class="quick-view">Xem chi tiết</a>
                                                                    </div>
                                                                    <div class="product-info">
                                                                        <div class="product-category">
                                                                            <%= product.getCategory() %>
                                                                        </div>
                                                                        <h3 class="product-name">
                                                                            <a
                                                                                href="<%= contextPath %>/product-detail?id=<%= product.getProductId() %>">
                                                                                <%= product.getName() %>
                                                                            </a>
                                                                        </h3>
                                                                        <% if (product.getDescription() !=null &&
                                                                            !product.getDescription().isEmpty()) { %>
                                                                            <p class="product-description">
                                                                                <%= product.getDescription() %>
                                                                            </p>
                                                                            <% } %>
                                                                                <div class="product-price">
                                                                                    <span class="price">
                                                                                        <%= String.format("%,.0f",
                                                                                            product.getPrice()) %>đ
                                                                                    </span>
                                                                                </div>
                                                                                <button class="add-to-cart-btn"
                                                                                    data-product-id="<%= product.getProductId() %>">
                                                                                    <i class="fas fa-shopping-cart"></i>
                                                                                    Thêm vào giỏ
                                                                                </button>
                                                                    </div>
                                                                </div>
                                                                <% } %>
                                                        </div>
                                                        <% } %>
                                            </div>
                                        </div>
                                    </div>
                                </main>

                                <%@ include file="includes/footer.jsp" %>
                        </div>

                        <script src="<%= contextPath %>/js/main.js"></script>
                        <script src="<%= contextPath %>/js/cart.js"></script>
                        <script>
                            function sortProducts(sortBy) {
                                const grid = document.getElementById('productsGrid');
                                const products = Array.from(grid.children);

                                products.sort((a, b) => {
                                    switch (sortBy) {
                                        case 'name-asc':
                                            return a.dataset.name.localeCompare(b.dataset.name);
                                        case 'name-desc':
                                            return b.dataset.name.localeCompare(a.dataset.name);
                                        case 'price-asc':
                                            return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
                                        case 'price-desc':
                                            return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
                                        case 'newest':
                                            return parseInt(b.dataset.date) - parseInt(a.dataset.date);
                                        default:
                                            return 0;
                                    }
                                });

                                products.forEach(product => grid.appendChild(product));
                            }
                        </script>
                    </body>

                    </html>