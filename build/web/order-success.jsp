<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.User" %>
        <%@ page import="model.Order" %>
            <%@ page import="model.OrderDetail" %>
                <%@ page import="dao.OrderDAO" %>
                    <%
    // Kiểm tra user đã login
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Lấy orderId từ request
    String orderIdStr = request.getParameter("orderId");
    Order order = null;
    OrderDAO orderDAO = new OrderDAO();

    if (orderIdStr != null && !orderIdStr.isEmpty()) {
        try {
            int orderId = Integer.parseInt(orderIdStr);
            order = orderDAO.getOrderById(orderId);

            // Kiểm tra order có thuộc về user này không
            if (order == null || order.getUserId() != user.getUserId()) {
                response.sendRedirect("index.jsp");
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("index.jsp");
            return;
        }
    } else {
        response.sendRedirect("index.jsp");
        return;
    }
%>

                        <!DOCTYPE html>
                        <html lang="vi">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Đặt hàng thành công - Fast Food</title>
                            <link rel="stylesheet" href="css/style.css">
                            <link rel="stylesheet" href="css/header.css">
                            <link rel="stylesheet" href="css/footer.css">
                            <style>
                                .success-container {
                                    max-width: 900px;
                                    margin: 30px auto;
                                }

                                .success-header {
                                    text-align: center;
                                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                    color: white;
                                    padding: 40px 20px;
                                    border-radius: 10px 10px 0 0;
                                }

                                .success-icon {
                                    font-size: 80px;
                                    margin-bottom: 20px;
                                    animation: bounceIn 1s;
                                }

                                @keyframes bounceIn {
                                    0% {
                                        transform: scale(0);
                                        opacity: 0;
                                    }

                                    50% {
                                        transform: scale(1.1);
                                    }

                                    100% {
                                        transform: scale(1);
                                        opacity: 1;
                                    }
                                }

                                .success-header h1 {
                                    margin: 10px 0;
                                    font-size: 32px;
                                }

                                .success-header p {
                                    font-size: 16px;
                                    opacity: 0.9;
                                }

                                .order-info {
                                    background: #fff;
                                    padding: 30px;
                                    border-radius: 0 0 10px 10px;
                                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                                }

                                .order-number {
                                    background: #f8f9fa;
                                    padding: 20px;
                                    border-radius: 8px;
                                    margin-bottom: 25px;
                                    text-align: center;
                                }

                                .order-number h3 {
                                    margin: 0 0 10px 0;
                                    color: #333;
                                }

                                .order-number .number {
                                    font-size: 28px;
                                    font-weight: bold;
                                    color: #e74c3c;
                                }

                                .info-section {
                                    margin: 25px 0;
                                }

                                .info-section h3 {
                                    color: #333;
                                    margin-bottom: 15px;
                                    padding-bottom: 10px;
                                    border-bottom: 2px solid #e74c3c;
                                }

                                .info-row {
                                    display: flex;
                                    padding: 12px 0;
                                    border-bottom: 1px solid #f0f0f0;
                                }

                                .info-row:last-child {
                                    border-bottom: none;
                                }

                                .info-label {
                                    font-weight: bold;
                                    width: 200px;
                                    color: #666;
                                }

                                .info-value {
                                    flex: 1;
                                    color: #333;
                                }

                                .order-items-table {
                                    width: 100%;
                                    border-collapse: collapse;
                                    margin: 15px 0;
                                }

                                .order-items-table th {
                                    background: #f8f9fa;
                                    padding: 12px;
                                    text-align: left;
                                    font-weight: bold;
                                    border-bottom: 2px solid #ddd;
                                }

                                .order-items-table td {
                                    padding: 12px;
                                    border-bottom: 1px solid #f0f0f0;
                                }

                                .order-items-table tr:last-child td {
                                    border-bottom: none;
                                }

                                .total-amount {
                                    text-align: right;
                                    font-size: 24px;
                                    font-weight: bold;
                                    color: #e74c3c;
                                    margin-top: 20px;
                                    padding-top: 20px;
                                    border-top: 2px solid #ddd;
                                }

                                .action-buttons {
                                    display: flex;
                                    gap: 15px;
                                    margin-top: 30px;
                                    justify-content: center;
                                }

                                .btn {
                                    padding: 15px 30px;
                                    border-radius: 8px;
                                    text-decoration: none;
                                    font-weight: bold;
                                    transition: all 0.3s;
                                }

                                .btn-primary {
                                    background: #e74c3c;
                                    color: white;
                                }

                                .btn-primary:hover {
                                    background: #c0392b;
                                    transform: translateY(-2px);
                                }

                                .btn-secondary {
                                    background: #6c757d;
                                    color: white;
                                }

                                .btn-secondary:hover {
                                    background: #5a6268;
                                    transform: translateY(-2px);
                                }

                                .status-badge {
                                    display: inline-block;
                                    padding: 6px 15px;
                                    border-radius: 20px;
                                    font-size: 14px;
                                    font-weight: bold;
                                }

                                .status-pending {
                                    background: #fff3cd;
                                    color: #856404;
                                }

                                .status-processing {
                                    background: #cfe2ff;
                                    color: #084298;
                                }

                                .status-completed {
                                    background: #d1e7dd;
                                    color: #0f5132;
                                }
                            </style>
                        </head>

                        <body>
                            <%@ include file="includes/header.jsp" %>

                                    <div class="container">
                                        <div class="main-content">

                                                <div class="content">
                                                    <div class="success-container">
                                                        <div class="success-header">
                                                            <div class="success-icon">✅</div>
                                                            <h1>Đặt hàng thành công!</h1>
                                                            <p>Cảm ơn bạn đã đặt hàng. Đơn hàng của bạn đã được tiếp
                                                                nhận.</p>
                                                        </div>

                                                        <div class="order-info">
                                                            <div class="order-number">
                                                                <h3>Mã đơn hàng của bạn</h3>
                                                                <div class="number">#<%= String.format("%06d",
                                                                        order.getOrderId()) %>
                                                                </div>
                                                            </div>

                                                            <div class="info-section">
                                                                <h3>Thông tin đơn hàng</h3>
                                                                <div class="info-row">
                                                                    <span class="info-label">Ngày đặt:</span>
                                                                    <span class="info-value">
                                                                     <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(order.getOrderDate()) %>

                                                                    </span>
                                                                </div>
                                                                <div class="info-row">
                                                                    <span class="info-label">Trạng thái:</span>
                                                                    <span class="info-value">
                                                                        <span class="status-badge status-pending">
                                                                            <%= order.getStatus().equals("Pending")
                                                                                ? "Đang chờ xử lý" : order.getStatus()
                                                                                %>
                                                                        </span>
                                                                    </span>
                                                                </div>
                                                                <div class="info-row">
                                                                    <span class="info-label">Tổng tiền:</span>
                                                                    <span class="info-value"
                                                                        style="font-weight: bold; color: #e74c3c; font-size: 18px;">
                                                                        <%= String.format("%,.0f",
                                                                            order.getTotalAmount()) %>đ
                                                                    </span>
                                                                </div>
                                                            </div>

                                                            <div class="info-section">
                                                                <h3>Thông tin người nhận</h3>
                                                                <div class="info-row">
                                                                    <span class="info-label">Họ và tên:</span>
                                                                    <span class="info-value">
                                                                        <%= order.getUserName() %>
                                                                    </span>
                                                                </div>
                                                                <div class="info-row">
                                                                    <span class="info-label">Số điện thoại:</span>
                                                                    <span class="info-value">
                                                                        <%= order.getUserPhone() %>
                                                                    </span>
                                                                </div>
                                                                <div class="info-row">
                                                                    <span class="info-label">Địa chỉ:</span>
                                                                    <span class="info-value">
                                                                        <%= order.getUserAddress() %>
                                                                    </span>
                                                                </div>
                                                            </div>

                                                            <div class="info-section">
                                                                <h3>Chi tiết sản phẩm</h3>
                                                                <table class="order-items-table">
                                                                    <thead>
                                                                        <tr>
                                                                            <th>Sản phẩm</th>
                                                                            <th style="text-align: center;">Số lượng
                                                                            </th>
                                                                            <th style="text-align: right;">Đơn giá</th>
                                                                            <th style="text-align: right;">Thành tiền
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% if (order.getOrderDetails() !=null) { for
                                                                            (OrderDetail detail :
                                                                            order.getOrderDetails()) { %>
                                                                            <tr>
                                                                                <td><strong>
                                                                                        <%= detail.getProductName() %>
                                                                                    </strong></td>
                                                                                <td style="text-align: center;">
                                                                                    <%= detail.getQuantity() %>
                                                                                </td>
                                                                                <td style="text-align: right;">
                                                                                    <%= String.format("%,.0f",
                                                                                        detail.getPrice()) %>đ
                                                                                </td>
                                                                                <td style="text-align: right;"><strong>
                                                                                        <%= String.format("%,.0f",
                                                                                            detail.getSubtotal()) %>đ
                                                                                    </strong></td>
                                                                            </tr>
                                                                            <% } } %>
                                                                    </tbody>
                                                                </table>

                                                                <div class="total-amount">
                                                                    Tổng cộng: <%= String.format("%,.0f",
                                                                        order.getTotalAmount()) %>đ
                                                                </div>
                                                            </div>

                                                            <div class="action-buttons">
                                                                <a href="index.jsp" class="btn btn-primary">Tiếp tục mua
                                                                    sắm</a>
                                                                <a href="order?action=view&orderId=<%= order.getOrderId() %>"
                                                                    class="btn btn-secondary">Xem chi tiết đơn hàng</a>
                                                            </div>

                                                            <div
                                                                style="text-align: center; margin-top: 30px; padding: 20px; background: #fff3cd; border-radius: 8px;">
                                                                <p style="margin: 0; color: #856404;">
                                                                    📧 Chúng tôi đã gửi email xác nhận đến Email của bạn
<!--                                                                    <strong>
                                                                        <%= user.getEmail() %>
                                                                    </strong>-->
                                                                </p>
                                                                <p style="margin: 10px 0 0 0; color: #856404;">
                                                                    Bạn có thể theo dõi đơn hàng trong mục "Đơn hàng của
                                                                    tôi"
                                                                </p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                        </div>
                                    </div>

                                    <%@ include file="includes/footer.jsp" %>
                        </body>

                        </html>