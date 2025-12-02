<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Order" %>
<%@ page import="model.OrderDetail" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    Order order = (Order) request.getAttribute("selectedOrder");
%>

<c:if test="${not empty selectedOrder}">
    <!-- Order Detail Information -->
    <div class="order-detail-info">
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-hashtag"></i> Mã đơn hàng:
            </span>
            <span class="detail-value">#${selectedOrder.orderId}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-calendar"></i> Ngày đặt:
            </span>
            <span class="detail-value">
                <fmt:formatDate value="${selectedOrder.orderDate}" pattern="dd/MM/yyyy HH:mm:ss"/>
            </span>
        </div>
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-info-circle"></i> Trạng thái:
            </span>
            <span class="detail-value">
                <span class="order-status-badge status-${selectedOrder.status}">
                    <c:choose>
                        <c:when test="${selectedOrder.status == 'Pending'}">
                            <i class="fas fa-clock"></i> Chờ xử lý
                        </c:when>
                        <c:when test="${selectedOrder.status == 'Processing'}">
                            <i class="fas fa-sync fa-spin"></i> Đang xử lý
                        </c:when>
                        <c:when test="${selectedOrder.status == 'Shipping'}">
                            <i class="fas fa-shipping-fast"></i> Đang giao
                        </c:when>
                        <c:when test="${selectedOrder.status == 'Completed'}">
                            <i class="fas fa-check-circle"></i> Hoàn thành
                        </c:when>
                        <c:when test="${selectedOrder.status == 'Cancelled'}">
                            <i class="fas fa-times-circle"></i> Đã hủy
                        </c:when>
                    </c:choose>
                </span>
            </span>
        </div>
    </div>
    
    <!-- Customer Information -->
    <div class="order-detail-info">
        <h3 style="margin-bottom: 15px; color: #2c3e50;">
            <i class="fas fa-user-circle"></i> Thông Tin Khách Hàng
        </h3>
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-user"></i> Người nhận:
            </span>
            <span class="detail-value">${selectedOrder.userName}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-phone"></i> Số điện thoại:
            </span>
            <span class="detail-value">${selectedOrder.userPhone}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">
                <i class="fas fa-map-marker-alt"></i> Địa chỉ:
            </span>
            <span class="detail-value">${selectedOrder.userAddress}</span>
        </div>
    </div>
    
    <!-- Order Items -->
    <h3 style="margin: 25px 0 15px 0; color: #2c3e50;">
        <i class="fas fa-shopping-bag"></i> Sản Phẩm Đã Đặt
    </h3>
    
    <table class="order-items-table">
        <thead>
            <tr>
                
                <th>Tên sản phẩm</th>
                <th style="text-align: center; width: 100px;">Số lượng</th>
                <th style="text-align: right; width: 120px;">Đơn giá</th>
                <th style="text-align: right; width: 120px;">Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="detail" items="${selectedOrder.orderDetails}">
                <tr>
                    <td data-label="Tên sản phẩm">
                        <div class="item-name">${detail.productName}</div>
                        <div style="font-size: 13px; color: #7f8c8d;">
                            Mã SP: #${detail.productId}
                        </div>
                    </td>
                    <td data-label="Số lượng" style="text-align: center;">
                        <span style="background: #f8f9fa; padding: 5px 15px; border-radius: 15px; font-weight: 600;">
                            ${detail.quantity}
                        </span>
                    </td>
                    <td data-label="Đơn giá" style="text-align: right;">
                        <span class="item-price">
                            <fmt:formatNumber value="${detail.price}" 
                                            type="currency" 
                                            currencySymbol="₫" 
                                            maxFractionDigits="0"/>
                        </span>
                    </td>
                    <td data-label="Thành tiền" style="text-align: right;">
                        <span class="item-price" style="font-size: 16px;">
                            <fmt:formatNumber value="${detail.price * detail.quantity}" 
                                            type="currency" 
                                            currencySymbol="₫" 
                                            maxFractionDigits="0"/>
                        </span>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
    <!-- Order Summary -->
    <div style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin-top: 20px;">
        <div style="display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #dee2e6;">
            <c:forEach var="detail" items="${selectedOrder.orderDetails}">
            <span style="color: #555;">Tạm tính:</span>
            <span style="font-weight: 600; color: #2c3e50;">
                <fmt:formatNumber value="${detail.price * detail.quantity}" 
                                type="currency" 
                                currencySymbol="₫" 
                                maxFractionDigits="0"/>
            </span>
             </c:forEach>
        </div>
        <div style="display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #dee2e6;">
            <span style="color: #555;">Phí vận chuyển:</span>
            <span style="font-weight: 600; color: #2c3e50;">
                <c:choose>
                    <c:when test="${selectedOrder.totalAmount >= 200000}">
                        Miễn phí
                    </c:when>
                    <c:otherwise>
                        20.000₫
                    </c:otherwise>
                </c:choose>
            </span>
        </div>
        <div style="display: flex; justify-content: space-between; padding: 15px 0; margin-top: 10px;">
            <span style="font-size: 18px; font-weight: 600; color: #2c3e50;">
                Tổng cộng:
            </span>
            <span style="font-size: 24px; font-weight: 700; color: #e74c3c;">
                <fmt:formatNumber value="${selectedOrder.totalAmount }" 
                                type="currency" 
                                currencySymbol="₫" 
                                maxFractionDigits="0"/>
            </span>
        </div>
    </div>
    
    <!-- Order Timeline -->
    <div class="order-timeline">
        <h3><i class="fas fa-route"></i> Tiến Trình Đơn Hàng</h3>
        
        <div class="timeline-step active">
            <div class="timeline-icon">
                <i class="fas fa-check"></i>
            </div>
            <div class="timeline-content">
                <div class="timeline-title">Đơn hàng đã được đặt</div>
                <div class="timeline-time">
                    <fmt:formatDate value="${selectedOrder.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                </div>
            </div>
        </div>
        
        <div class="timeline-step ${selectedOrder.status != 'Pending' && selectedOrder.status != 'Cancelled' ? 'active' : ''}">
            <div class="timeline-icon">
                <i class="fas fa-sync"></i>
            </div>
            <div class="timeline-content">
                <div class="timeline-title">Đang xử lý</div>
                <div class="timeline-time">
                    ${selectedOrder.status != 'Pending' && selectedOrder.status != 'Cancelled' ? 'Đã xác nhận' : 'Chờ xác nhận'}
                </div>
            </div>
        </div>
        
        <div class="timeline-step ${selectedOrder.status == 'Shipping' || selectedOrder.status == 'Completed' ? 'active' : ''}">
            <div class="timeline-icon">
                <i class="fas fa-shipping-fast"></i>
            </div>
            <div class="timeline-content">
                <div class="timeline-title">Đang giao hàng</div>
                <div class="timeline-time">
                    ${selectedOrder.status == 'Shipping' || selectedOrder.status == 'Completed' ? 'Đang trên đường giao' : 'Chưa giao'}
                </div>
            </div>
        </div>
        
        <div class="timeline-step ${selectedOrder.status == 'Completed' ? 'active' : ''}">
            <div class="timeline-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="timeline-content">
                <div class="timeline-title">Hoàn thành</div>
                <div class="timeline-time">
                    ${selectedOrder.status == 'Completed' ? 'Đã giao thành công' : 'Chưa hoàn thành'}
                </div>
            </div>
        </div>
        
        <c:if test="${selectedOrder.status == 'Cancelled'}">
            <div class="timeline-step active">
                <div class="timeline-icon" style="background: #e74c3c;">
                    <i class="fas fa-times"></i>
                </div>
                <div class="timeline-content">
                    <div class="timeline-title">Đã hủy</div>
                    <div class="timeline-time">Đơn hàng đã bị hủy</div>
                </div>
            </div>
        </c:if>
    </div>
    
    <!-- Action Buttons -->
    <div style="display: flex; gap: 10px; margin-top: 30px; justify-content: flex-end; flex-wrap: wrap;">
        <button onclick="window.print()" class="btn btn-secondary" style="padding: 12px 25px; border-radius: 8px;">
            <i class="fas fa-print"></i> In đơn hàng
        </button>
        
        <c:if test="${selectedOrder.status == 'Completed'}">
            <button onclick="reorder(${selectedOrder.orderId}); closeModal();" 
                    class="btn btn-success" 
                    style="padding: 12px 25px; border-radius: 8px;">
                <i class="fas fa-redo"></i> Đặt lại
            </button>
        </c:if>
        
        <c:if test="${selectedOrder.status == 'Pending'}">
            <button onclick="if(confirm('Bạn có chắc muốn hủy đơn hàng?')) { window.location.href='order?action=cancel&orderId=${selectedOrder.orderId}'; }" 
                    class="btn-cancel" 
                    style="padding: 12px 25px; border-radius: 8px;">
                <i class="fas fa-times"></i> Hủy đơn
            </button>
        </c:if>
    </div>
</c:if>

<c:if test="${empty selectedOrder}">
    <div class="error-message">
        <i class="fas fa-exclamation-triangle"></i>
        <p>Không tìm thấy thông tin đơn hàng!</p>
    </div>
</c:if>