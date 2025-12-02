
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import=" model.Product"%>
<%@ page import=" dao.ProductDAO"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Cart" %>
<%@ page import="model.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
    Double cartTotal = (Double) request.getAttribute("cartTotal");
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
    <title>Giỏ Hàng - FastFood</title>
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/cart.css">
    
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
                <div class="cart-page">
                    <h1 class="cart-page-title">Giỏ Hàng Của Bạn</h1>
                    
                    <c:if test="${not empty param.message}">
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i>
                            ${param.message}
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty param.error}">
                        <div class="alert alert-error">
                            <i class="fas fa-exclamation-circle"></i>
                            ${param.error}
                        </div>
                    </c:if>
                    
                    <c:choose>
                        <c:when test="${empty cartItems}">
                            <!-- Empty Cart -->
                            <div class="empty-cart">
                                <div class="empty-cart-icon">
                                    <i class="fas fa-shopping-cart"></i>
                                </div>
                                <h2>Giỏ hàng của bạn đang trống</h2>
                                <p>Hãy thêm sản phẩm vào giỏ hàng để tiếp tục mua sắm!</p>
                                <a href="index.jsp" class="btn btn-primary">
                                    <i class="fas fa-arrow-left"></i> Tiếp Tục Mua Sắm
                                </a>
                            </div>
                        </c:when>
                        
                        <c:otherwise>
                            <!-- Cart Content -->
                            <div class="cart-content">
                                <!-- Cart Items Section -->
                                <div class="cart-items-section">
                                    <div class="cart-items">
                                        <div class="cart-items-header">
                                            <div>Sản Phẩm</div>
                                            <div>Giá</div>
                                            <div>Số Lượng</div>
                                            <div>Tổng</div>
                                            <div></div>
                                        </div>
                                        
                                        <c:forEach var="item" items="${cartItems}">
                                            <div class="cart-item" data-price="${item.productPrice}">
                                                <div class="cart-product-info">
                                                    <div class="cart-product-image">
                                                        <img src="${pageContext.request.contextPath}/image?id=${item.productId}" alt="${item.productName}" onerror="this.src='${pageContext.request.contextPath}/images/no-image.png'">
                                                    </div>
                                                    <div class="cart-product-details">
                                                        <h3>${item.productName}</h3>
                                                        <p>Mã sản phẩm: #${item.productId}</p>
                                                    </div>
                                                </div>
                                                
                                                <div class="cart-item-price">
                                                    <fmt:formatNumber value="${item.productPrice}" 
                                                                    type="currency" 
                                                                    currencySymbol="₫" 
                                                                    maxFractionDigits="0"/>
                                                </div>
                                                
                                                <div class="cart-quantity">
                                                    <div class="cart-quantity-controls">
                                                        <button class="cart-quantity-btn minus" 
                                                                onclick="updateCartQuantity(${item.cartId}, ${item.quantity - 1})">
                                                            <i class="fas fa-minus"></i>
                                                        </button>
                                                        <input type="number" 
                                                               class="cart-quantity-input" 
                                                               value="${item.quantity}" 
                                                               min="1"
                                                               data-cart-id="${item.cartId}"
                                                               readonly>
                                                        <button class="cart-quantity-btn plus" 
                                                                onclick="updateCartQuantity(${item.cartId}, ${item.quantity + 1})">
                                                            <i class="fas fa-plus"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                                
                                                <div class="cart-item-subtotal">
                                                    <fmt:formatNumber value="${item.productPrice * item.quantity}" 
                                                                    type="currency" 
                                                                    currencySymbol="₫" 
                                                                    maxFractionDigits="0"/>
                                                </div>
                                                
                                                <button class="cart-remove-btn" 
                                                        onclick="removeFromCart(${item.cartId})">
                                                    <i class="fas fa-times"></i>
                                                </button>
                                            </div>
                                        </c:forEach>
                                    </div>
                                    
                                    <!-- Cart Actions -->
                                    <div class="cart-actions">
                                        <a href="index.jsp" class="continue-shopping-btn">
                                            <i class="fas fa-arrow-left"></i> Tiếp Tục Mua Sắm
                                        </a>
                                        <button class="clear-cart-btn" onclick="clearCart()">
                                            <i class="fas fa-trash"></i> Xóa Giỏ Hàng
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Cart Summary Section -->
                                <div class="cart-summary-section">
                                    <div class="cart-summary">
                                        <h3>Tóm Tắt Đơn Hàng</h3>
                                        
                                        <div class="shipping-info">
                                            <p><i class="fas fa-shipping-fast"></i> Miễn phí giao hàng cho đơn từ 200.000₫</p>
                                            <p><i class="fas fa-clock"></i> Giao hàng trong 30-45 phút</p>
                                        </div>
                                        
                                        <div class="summary-row">
                                            <span>Tạm tính:</span>
                                            <span class="value">
                                                <fmt:formatNumber value="${cartTotal}" 
                                                                type="currency" 
                                                                currencySymbol="₫" 
                                                                maxFractionDigits="0"/>
                                            </span>
                                        </div>
                                        
                                        <div class="summary-row">
                                            <span>Phí vận chuyển:</span>
                                            <span class="value">
                                                <c:choose>
                                                    <c:when test="${cartTotal >= 200000}">
                                                        Miễn phí
                                                    </c:when>
                                                    <c:otherwise>
                                                        20.000₫
                                                    </c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        
                                        <div class="coupon-section">
                                            <div class="coupon-input-group">
                                                <input type="text" 
                                                       class="coupon-input" 
                                                       placeholder="Nhập mã giảm giá">
                                                <button class="coupon-btn">
                                                    <i class="fas fa-tag"></i> Áp Dụng
                                                </button>
                                            </div>
                                        </div>
                                        
                                        <div class="summary-row total">
                                            <span>Tổng cộng:</span>
                                            <span class="value">
                                                <fmt:formatNumber value="${cartTotal >= 200000 ? cartTotal : cartTotal + 20000}" 
                                                                type="currency" 
                                                                currencySymbol="₫" 
                                                                maxFractionDigits="0"/>
                                            </span>
                                        </div>
                                        
                                        <a href="checkout.jsp" class="checkout-btn">
                                            <i class="fas fa-credit-card"></i>
                                            Tiến Hành Thanh Toán
                                        </a>
                                        
                                        <a href="index.jsp" class="continue-shopping-btn">
                                            <i class="fas fa-shopping-bag"></i>
                                            Tiếp Tục Mua Hàng
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </main>
        
        <!-- Footer -->
        <jsp:include page="includes/footer.jsp" />
    </div>
    
    <!-- JavaScript Files -->
    <script src="js/main.js"></script>
    <script src="js/cart.js"></script>
</body>
</html>