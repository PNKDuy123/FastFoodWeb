<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%@ page import="dao.ProductDAO" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    // Lấy từ khóa tìm kiếm
    String keyword = request.getParameter("keyword");
    if (keyword == null) keyword = "";
    keyword = keyword.trim();
    
    List<Product> searchResults = null;
    int resultCount = 0;
    ProductDAO productDAO = new ProductDAO();
    if (!keyword.isEmpty()) {
       
        searchResults = productDAO.searchProducts(keyword);
        resultCount = searchResults != null ? searchResults.size() : 0;
    }
    
    request.setAttribute("keyword", keyword);
    request.setAttribute("searchResults", searchResults);
    request.setAttribute("resultCount", resultCount);
    
    List<String> categories = productDAO.getAllCategories();

    // Lấy category hiện tại từ request
    String currentCategory = request.getParameter("category");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tìm kiếm: <%= keyword %> - FastFood</title>
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/product.css">
    <link rel="stylesheet" href="css/search.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="wrapper">
        <!-- Header -->
        <jsp:include page="includes/header.jsp" />
        
        <!-- Main Content -->
        <main class="content">
            <div class="container">
                <div class="search-page">
                    <!-- Search Header -->
                    <div class="search-header">
                        <h1><i class="fas fa-search"></i> Kết Quả Tìm Kiếm</h1>
                        
                        <!-- Search Box -->
                        <div class="search-box-main">
                            <form action="search.jsp" method="GET" class="search-form-main" accept-charset="UTF-8">
                                <input type="text" 
                                       name="keyword" 
                                       value="<%= keyword %>" 
                                       placeholder="Tìm kiếm sản phẩm..."
                                       class="search-input-main"
                                       autofocus>
                                <button type="submit" class="search-btn-main">
                                    <i class="fas fa-search"></i> Tìm kiếm
                                </button>
                            </form>
                        </div>
                        
                        <!-- Search Info -->
                        <c:choose>
                            <c:when test="${not empty keyword}">
                                <div class="search-info">
                                    <p>
                                        Tìm thấy <strong>${resultCount}</strong> kết quả cho 
                                        "<strong>${keyword}</strong>"
                                    </p>
                                    <c:if test="${resultCount > 0}">
                                        <div class="search-actions">
                                            <select id="sortSelect" class="sort-select" onchange="sortProducts(this.value)">
                                                <option value="default">Sắp xếp mặc định</option>
                                                <option value="name-asc">Tên: A-Z</option>
                                                <option value="name-desc">Tên: Z-A</option>
                                                <option value="price-asc">Giá: Thấp đến cao</option>
                                                <option value="price-desc">Giá: Cao đến thấp</option>
                                            </select>
                                        </div>
                                    </c:if>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="search-info">
                                    <p class="text-muted">Nhập từ khóa để tìm kiếm sản phẩm</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- Search Results -->
                    <c:choose>
                        <c:when test="${empty keyword}">
                            <!-- Empty Search State -->
                            <div class="empty-search">
                                <div class="empty-search-icon">
                                    <i class="fas fa-search"></i>
                                </div>
                                <h2>Bắt đầu tìm kiếm</h2>
                                <p>Nhập tên món ăn hoặc từ khóa để tìm kiếm sản phẩm yêu thích</p>
                                
                                <!-- Popular Searches -->
                                <div class="popular-searches">
                                    <h3>Tìm kiếm phổ biến:</h3>
                                    <div class="search-tags">
                                        <a href="search.jsp?keyword=burger" class="search-tag">
                                            <i class="fas fa-hamburger"></i> Burger
                                        </a>
                                        <a href="search.jsp?keyword=pizza" class="search-tag">
                                            <i class="fas fa-pizza-slice"></i> Pizza
                                        </a>
                                        <a href="search.jsp?keyword=gà rán" class="search-tag">
                                            <i class="fas fa-drumstick-bite"></i> Gà rán
                                        </a>
                                        <a href="search.jsp?keyword=khoai tây" class="search-tag">
                                            <i class="fas fa-french-fries"></i> Khoai tây
                                        </a>
                                        <a href="search.jsp?keyword=combo" class="search-tag">
                                            <i class="fas fa-box"></i> Combo
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:when>
                        
                        <c:when test="${resultCount == 0}">
                            <!-- No Results Found -->
                            <div class="no-results">
                                <div class="no-results-icon">
                                    <i class="fas fa-box-open"></i>
                                </div>
                                <h2>Không tìm thấy kết quả</h2>
                                <p>Rất tiếc, chúng tôi không tìm thấy sản phẩm nào phù hợp với "<strong>${keyword}</strong>"</p>
                                
                                <div class="search-suggestions">
                                    <h3>Gợi ý:</h3>
                                    <ul>
                                        <li><i class="fas fa-check"></i> Kiểm tra chính tả từ khóa</li>
                                        <li><i class="fas fa-check"></i> Thử sử dụng từ khóa khác</li>
                                        <li><i class="fas fa-check"></i> Sử dụng từ khóa tổng quát hơn</li>
                                        <li><i class="fas fa-check"></i> Xem tất cả sản phẩm</li>
                                    </ul>
                                </div>
                                
                                <a href="index.jsp" class="btn btn-primary">
                                    <i class="fas fa-home"></i> Về Trang Chủ
                                </a>
                            </div>
                        </c:when>
                        
                        <c:otherwise>
                            <!-- Products Grid -->
                            <div class="products-grid" id="productsGrid">
                                <c:forEach var="product" items="${searchResults}">
                                    
                                    <div class="product-card" 
                                         data-name="${product.name}"
                                         data-price="${product.price}">
                                        <div class="product-image">
                                            <img src="${pageContext.request.contextPath}/image?id=${product.getProductId()}" 
                     alt="${product.getName()}" 
                     onerror="this.src='${pageContext.request.contextPath}/images/no-image.png'">
                                            
                                            <c:if test="${not empty product.category}">
                                                <span class="product-badge">${product.category}</span>
                                            </c:if>
                                            
                                            <a href="product-detail.jsp?id=${product.productId}" 
                                               class="quick-view">
                                                Xem chi tiết
                                            </a>
                                        </div>
                                        
                                        <div class="product-info">
                                            <p class="product-category">${product.category}</p>
                                            <h3 class="product-name">
                                                <a href="product-detail.jsp?id=${product.productId}">
                                                    ${product.name}
                                                </a>
                                            </h3>
                                            <p class="product-description">${product.description}</p>
                                            
                                            <div class="product-price">
                                                <span class="price">
                                                    <fmt:formatNumber value="${product.price}" 
                                                                    type="currency" 
                                                                    currencySymbol="₫" 
                                                                    maxFractionDigits="0"/>
                                                </span>
                                            </div>
                                            
                                            <button class="add-to-cart-btn" 
                                                    data-product-id="${product.productId}"
                                                    onclick="addToCartQuick(${product.productId})">
                                                <i class="fas fa-shopping-cart"></i>
                                                Thêm vào giỏ
                                            </button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <!-- Related Categories -->
                    <c:if test="${resultCount > 0}">
                        <div class="related-categories">
                            <h3><i class="fas fa-list"></i> Danh Mục Sản Phẩm </h3>
                            <div class="category-links">
                               <% 
                if (categories != null && !categories.isEmpty()) {
                    for (String cat : categories) { 
            %>
                <a href="<%= request.getContextPath() %>/products.jsp?category=<%= cat %>" class="category-link">
                    <i class="fas fa-utensils category-icon"></i> <%= cat %>
                </a>
            <% 
                    }
                } 
            %>
                                <a href="index.jsp" class="category-link">
                                    <i class="fas fa-th"></i> Tất cả
                                </a>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </main>
        
        <!-- Footer -->
        <jsp:include page="includes/footer.jsp" />
    </div>
    
    <!-- JavaScript Files -->
    <script src="js/main.js"></script>
    <script src="js/cart.js"></script>
    <script src="js/search.js"></script>
</body>
</html>