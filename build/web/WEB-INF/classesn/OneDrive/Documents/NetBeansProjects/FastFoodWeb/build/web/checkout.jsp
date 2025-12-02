<%@page import="model.Order"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.User" %>
        <%@ page import="model.Cart" %>
            <%@ page import="dao.CartDAO" %>
                <%@ page import="java.util.List" %>
                <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
                    <% User user=(User) session.getAttribute("user"); if (user==null) {
                        response.sendRedirect("login.jsp"); return; } CartDAO cartDAO=new CartDAO(); List<Cart>
                        cartItems = cartDAO.getCartByUserId(user.getUserId());
                        double totalAmount = cartDAO.getCartTotal(user.getUserId());

                        if (cartItems == null || cartItems.isEmpty()) {
                        response.sendRedirect("cart.jsp");
                        return;
                        }
                        request.setAttribute("totalAmount", totalAmount);
                        
                        %>
                        <!DOCTYPE html>
                        <html lang="vi">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Thanh toán - Fast Food</title>
                            <link rel="stylesheet" href="css/style.css">
                            <link rel="stylesheet" href="css/header.css">
                            <link rel="stylesheet" href="css/footer.css">
                            <link rel="stylesheet" href="css/banner.css">
                            <style>
                                .checkout-container {
                                    display: grid;
                                    grid-template-columns: 1fr 400px;
                                    gap: 30px;
                                    margin: 20px 0;
                                }

                                .checkout-form {
                                    background: #fff;
                                    padding: 30px;
                                    border-radius: 10px;
                                    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                                }

                                .order-summary {
                                    background: #f8f9fa;
                                    padding: 25px;
                                    border-radius: 10px;
                                    height: fit-content;
                                    position: sticky;
                                    top: 20px;
                                }

                                .form-group {
                                    margin-bottom: 20px;
                                }

                                .form-group label {
                                    display: block;
                                    margin-bottom: 5px;
                                    font-weight: bold;
                                    color: #333;
                                }

                                .form-group input,
                                .form-group select,
                                .form-group textarea {
                                    width: 100%;
                                    padding: 12px;
                                    border: 1px solid #ddd;
                                    border-radius: 5px;
                                }

                                .form-group textarea {
                                    min-height: 80px;
                                    resize: vertical;
                                }

                                .payment-methods {
                                    display: grid;
                                    grid-template-columns: repeat(2, 1fr);
                                    gap: 15px;
                                }

                                .payment-method {
                                    border: 2px solid #ddd;
                                    padding: 15px;
                                    border-radius: 8px;
                                    cursor: pointer;
                                    transition: all 0.3s;
                                }

                                .payment-method:hover {
                                    border-color: #e74c3c;
                                }

                                .payment-method input[type="radio"] {
                                    margin-right: 10px;
                                }

                                .payment-method.selected {
                                    border-color: #e74c3c;
                                    background: #fff5f5;
                                }

                                .order-item {
                                    display: flex;
                                    justify-content: space-between;
                                    padding: 10px 0;
                                    border-bottom: 1px solid #ddd;
                                }

                                .order-item:last-child {
                                    border-bottom: none;
                                }

                                .summary-row {
                                    display: flex;
                                    justify-content: space-between;
                                    margin: 15px 0;
                                    padding: 10px 0;
                                }

                                .total-row {
                                    font-size: 1.3em;
                                    font-weight: bold;
                                    color: #e74c3c;
                                    border-top: 2px solid #ddd;
                                    margin-top: 15px;
                                }

                                .btn-order {
                                    background: #e74c3c;
                                    color: white;
                                    padding: 18px;
                                    border: none;
                                    border-radius: 5px;
                                    font-size: 18px;
                                    font-weight: bold;
                                    cursor: pointer;
                                    width: 100%;
                                    margin-top: 20px;
                                }

                                .btn-order:hover {
                                    background: #c0392b;
                                }

                                @media (max-width: 768px) {
                                    .checkout-container {
                                        grid-template-columns: 1fr;
                                    }
                                }
                            </style>
                        </head>

                        <body>
                            <%@ include file="includes/header.jsp" %>
                              <%@ include file="includes/banner.jsp" %>

                                    <div class="container">
                                        <div class="main-content">
                                        

                                                <div class="content">
                                                    <h1>Thanh toán đơn hàng</h1>

                                                    <form action="order" method="post" id="checkoutForm"
                                                        onsubmit="return validateCheckout()">
                                                        <input type="hidden" name="action" value="create">

                                                        <div class="checkout-container">
                                                            <div class="checkout-form">
                                                                <h2>Thông tin giao hàng</h2>

                                                                <div class="form-group">
                                                                    <label for="fullName">Họ và tên <span
                                                                            style="color: red;">*</span></label>
                                                                    <input type="text" id="fullName" name="fullName"
                                                                        value="<%= user.getFullName() %>" required>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="phone">Số điện thoại <span
                                                                            style="color: red;">*</span></label>
                                                                    <input type="tel" id="phone" name="phone"
                                                                        value="<%= user.getPhone() != null ? user.getPhone() : "" %>"
                                                                        required>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="email">Email</label>
                                                                    <input type="email" id="email" name="email"
                                                                        value="<%= user.getEmail() %>">
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="address">Địa chỉ giao hàng <span
                                                                            style="color: red;">*</span></label>
                                                                    <textarea id="address" name="address" required
                                                                        placeholder="Số nhà, tên đường, phường/xã, quận/huyện, thành phố"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="note">Ghi chú đơn hàng</label>
                                                                    <textarea id="note" name="note"
                                                                        placeholder="Ghi chú về đơn hàng, ví dụ: thời gian hay chỉ dẫn địa điểm giao hàng chi tiết hơn."></textarea>
                                                                </div>

                                                                <h2 style="margin-top: 30px;">Phương thức thanh toán
                                                                </h2>

                                                                <div class="payment-methods">
                                                                    <label class="payment-method selected"
                                                                        onclick="selectPayment(this)">
                                                                        <input type="radio" name="paymentMethod"
                                                                            value="COD" checked>
                                                                        <strong>💵 Thanh toán khi nhận hàng
                                                                            (COD)</strong>
                                                                        <p
                                                                            style="margin: 5px 0 0 0; font-size: 14px; color: #666;">
                                                                            Thanh toán bằng tiền mặt khi nhận hàng
                                                                        </p>
                                                                    </label>

                                                                    <label class="payment-method"
                                                                        onclick="selectPayment(this)">
                                                                        <input type="radio" name="paymentMethod"
                                                                            value="BANKING">
                                                                        <strong>🏦 Chuyển khoản ngân hàng</strong>
                                                                        <p
                                                                            style="margin: 5px 0 0 0; font-size: 14px; color: #666;">
                                                                            Chuyển khoản trực tiếp
                                                                        </p>
                                                                    </label>
                                                                </div>
                                                            </div>

                                                            <div class="order-summary">
                                                                <h2 style="margin-top: 0;">Đơn hàng của bạn</h2>

                                                                <div class="order-items">
                                                                    <% for (Cart item : cartItems) { %>
                                                                        <div class="order-item">
                                                                            <span>
                                                                                <%= item.getProductName() %> × <%=
                                                                                        item.getQuantity() %>
                                                                            </span>
                                                                            <span>
                                                                                <%= String.format("%,.0f",
                                                                                    item.getSubtotal()) %>đ
                                                                            </span>
                                                                        </div>
                                                                        <% } %>
                                                                </div>

                                                                <div class="summary-row">
                                                                    <span>Tạm tính:</span>
                                                                    <span>
                                                                        <%= String.format("%,.0f", totalAmount) %>đ
                                                                    </span>
                                                                </div>

                                                                <div class="summary-row">
                                                                    <span>Phí vận chuyển:</span>
                                                                    <span class="value">
                                                                        <c:choose>
                                                                            <c:when test="${totalAmount >= 200000}">
                                                                                Miễn phí
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                        <fmt:formatNumber value="20000" 
                                                                                          type="currency" 
                                                                                          currencySymbol="₫" 
                                                                                          maxFractionDigits="0"/>
                                                                                </c:otherwise>
                                                                        </c:choose>
                                                                    </span>
                                                                </div>

                                                                <div class="summary-row total-row">
                                                                    <span>Tổng cộng:</span>
                                                                    <span><%= String.format("%,.0f", totalAmount >= 200000 ? totalAmount : totalAmount + 20000) %>₫</span>
                                                                </div>

                                                                <button type="submit" class="btn-order">
                                                                    ĐẶT HÀNG
                                                                </button>
                                                            </div>
                                                        </div>
                                                    </form>
                                                </div>
                                        </div>
                                    </div>

                                    <%@ include file="includes/footer.jsp" %>

                                        <script>
                                            function selectPayment(element) {
                                                document.querySelectorAll('.payment-method').forEach(el => {
                                                    el.classList.remove('selected');
                                                });
                                                element.classList.add('selected');
                                                element.querySelector('input[type="radio"]').checked = true;
                                            }

                                            function validateCheckout() {
                                                const fullName = document.getElementById('fullName').value.trim();
                                                const phone = document.getElementById('phone').value.trim();
                                                const address = document.getElementById('address').value.trim();

                                                if (fullName === '') {
                                                    alert('Vui lòng nhập họ tên!');
                                                    return false;
                                                }

                                                if (phone === '' || phone.length < 10) {
                                                    alert('Vui lòng nhập số điện thoại hợp lệ!');
                                                    return false;
                                                }

                                                if (address === '') {
                                                    alert('Vui lòng nhập địa chỉ giao hàng!');
                                                    return false;
                                                }

                                                return confirm('Xác nhận đặt hàng?');
                                            }
                                        </script>
                        </body>

                        </html>