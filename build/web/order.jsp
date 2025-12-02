<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Order" %>
<%@ page import="model.OrderDetail" %>
<%@ page import="model.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    Order selectedOrder = (Order) request.getAttribute("selectedOrder");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn Hàng Của Tôi - FastFood</title>
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/order.css">
    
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
                <div class="order-page">
                    <div class="order-header">
                        <h1><i class="fas fa-clipboard-list"></i> Lịch Sử Đơn Hàng</h1>
                        <p>Quản lý và theo dõi các đơn hàng của bạn</p>
                    </div>
                    
                    <!-- Messages -->
                    <c:if test="${not empty param.success}">
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i>
                            ${param.success}
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty param.error}">
                        <div class="alert alert-error">
                            <i class="fas fa-exclamation-circle"></i>
                            ${param.error}
                        </div>
                    </c:if>
                    
                    <c:choose>
                        <c:when test="${empty orders}">
                            <!-- Empty Orders -->
                            <div class="empty-orders">
                                <div class="empty-orders-icon">
                                    <i class="fas fa-shopping-bag"></i>
                                </div>
                                <h2>Bạn chưa có đơn hàng nào</h2>
                                <p>Hãy khám phá menu và đặt món ngon yêu thích của bạn!</p>
                                <a href="index.jsp" class="btn btn-primary">
                                    <i class="fas fa-utensils"></i> Xem Menu
                                </a>
                            </div>
                        </c:when>
                        
                        <c:otherwise>
                            <!-- Order Filters -->
                            <div class="order-filters">
                                <button class="filter-btn active" data-status="all">
                                    <i class="fas fa-list"></i> Tất cả
                                </button>
                                <button class="filter-btn" data-status="Pending">
                                    <i class="fas fa-clock"></i> Chờ xử lý
                                </button>
                                <button class="filter-btn" data-status="Processing">
                                    <i class="fas fa-sync"></i> Đang xử lý
                                </button>
                                <button class="filter-btn" data-status="Shipping">
                                    <i class="fas fa-shipping-fast"></i> Đang giao
                                </button>
                                <button class="filter-btn" data-status="Completed">
                                    <i class="fas fa-check-circle"></i> Hoàn thành
                                </button>
                                <button class="filter-btn" data-status="Cancelled">
                                    <i class="fas fa-times-circle"></i> Đã hủy
                                </button>
                            </div>
                            
                            <!-- Orders List -->
                            <div class="orders-list">
                                <c:forEach var="order" items="${orders}">
                                    <div class="order-card" data-status="${order.status}">
                                        <div class="order-card-header">
                                            <div class="order-info">
                                                <h3>
                                                    <i class="fas fa-receipt"></i>
                                                    Đơn hàng #${order.orderId}
                                                </h3>
                                                <span class="order-date">
                                                    <i class="fas fa-calendar"></i>
                                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                </span>
                                            </div>
                                            <div class="order-status-badge status-${order.status}">
                                                <c:choose>
                                                    <c:when test="${order.status == 'Pending'}">
                                                        <i class="fas fa-clock"></i> Chờ xử lý
                                                    </c:when>
                                                    <c:when test="${order.status == 'Processing'}">
                                                        <i class="fas fa-sync fa-spin"></i> Đang xử lý
                                                    </c:when>
                                                    <c:when test="${order.status == 'Shipping'}">
                                                        <i class="fas fa-shipping-fast"></i> Đang giao
                                                    </c:when>
                                                    <c:when test="${order.status == 'Completed'}">
                                                        <i class="fas fa-check-circle"></i> Hoàn thành
                                                    </c:when>
                                                    <c:when test="${order.status == 'Cancelled'}">
                                                        <i class="fas fa-times-circle"></i> Đã hủy
                                                    </c:when>
                                                </c:choose>
                                            </div>
                                        </div>
                                        
                                        <div class="order-card-body">
                                            <div class="order-summary">
                                                <div class="summary-item">
                                                    <i class="fas fa-user"></i>
                                                    <span>Người nhận: <strong>${order.userName}</strong></span>
                                                </div>
                                                <div class="summary-item">
                                                    <i class="fas fa-map-marker-alt"></i>
                                                    <span>Địa chỉ: ${order.userAddress}</span>
                                                </div>
                                                <div class="summary-item">
                                                    <i class="fas fa-phone"></i>
                                                    <span>SĐT: ${order.userPhone}</span>
                                                </div>
                                            </div>
                                            
                                            <div class="order-total">
                                                <span>Tổng tiền:</span>
                                                <span class="total-amount">
                                                    <fmt:formatNumber value="${order.totalAmount}" 
                                                                    type="currency" 
                                                                    currencySymbol="₫" 
                                                                    maxFractionDigits="0"/>
                                                </span>
                                            </div>
                                        </div>
                                        
                                        <div class="order-card-footer">
                                            <button class="btn-detail" onclick="viewOrderDetail(${order.orderId})">
                                                <i class="fas fa-eye"></i> Chi tiết
                                            </button>
                                            
                                            <c:if test="${order.status == 'Pending'}">
                                                <button class="btn-cancel" onclick="cancelOrder(${order.orderId})">
                                                    <i class="fas fa-times"></i> Hủy đơn
                                                </button>
                                            </c:if>
                                            
                                            <c:if test="${order.status == 'Completed'}">
                                                <button class="btn-reorder" onclick="reorder(${order.orderId})">
                                                    <i class="fas fa-redo"></i> Đặt lại
                                                </button>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </main>
        
        <!-- Footer -->
        <jsp:include page="includes/footer.jsp" />
    </div>
    
    <!-- Order Detail Modal -->
    <div id="orderDetailModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2><i class="fas fa-receipt"></i> Chi Tiết Đơn Hàng</h2>
                <button class="modal-close" onclick="closeModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body" id="orderDetailContent">
                <!-- Content will be loaded dynamically -->
                <div class="loading">
                    <i class="fas fa-spinner fa-spin"></i> Đang tải...
                </div>
            </div>
        </div>
    </div>
    
    <!-- JavaScript Files -->
    <script src="js/main.js"></script>
    <script src="js/order.js"></script>
    
    <script>
        // Filter orders by status
        document.addEventListener('DOMContentLoaded', function() {
            const filterButtons = document.querySelectorAll('.filter-btn');
            const orderCards = document.querySelectorAll('.order-card');
            
            filterButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const status = this.getAttribute('data-status');
                    
                    // Update active button
                    filterButtons.forEach(btn => btn.classList.remove('active'));
                    this.classList.add('active');
                    
                    // Filter orders
                    orderCards.forEach(card => {
                        if (status === 'all' || card.getAttribute('data-status') === status) {
                            card.style.display = 'block';
                            setTimeout(() => card.style.opacity = '1', 10);
                        } else {
                            card.style.opacity = '0';
                            setTimeout(() => card.style.display = 'none', 300);
                        }
                    });
                });
            });
        });
        
        // View order detail
        function viewOrderDetail(orderId) {
            const modal = document.getElementById('orderDetailModal');
            const content = document.getElementById('orderDetailContent');
            
            modal.style.display = 'flex';
            content.innerHTML = '<div class="loading"><i class="fas fa-spinner fa-spin"></i> Đang tải...</div>';
            
            // Fetch order details via AJAX
            fetch('order?action=detail&orderId=' + orderId)
                .then(response => response.text())
                .then(html => {
                    content.innerHTML = html;
                })
                .catch(error => {
                    content.innerHTML = '<div class="error-message"><i class="fas fa-exclamation-triangle"></i> Không thể tải chi tiết đơn hàng</div>';
                });
        }
        
        // Close modal
        function closeModal() {
            document.getElementById('orderDetailModal').style.display = 'none';
        }
        
        // Close modal when clicking outside
        window.onclick = function(event) {
            const modal = document.getElementById('orderDetailModal');
            if (event.target === modal) {
                modal.style.display = 'none';
            }
        }
        
        // Cancel order
        function cancelOrder(orderId) {
            if (confirm('Bạn có chắc chắn muốn hủy đơn hàng này?')) {
                window.location.href = 'order?action=cancel&orderId=' + orderId;
            }
        }
        
        // Reorder
        function reorder(orderId) {
            if (confirm('Bạn muốn đặt lại đơn hàng này?')) {
                window.location.href = 'order?action=reorder&orderId=' + orderId;
            }
        }
    </script>
</body>
</html>