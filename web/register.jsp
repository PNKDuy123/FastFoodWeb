<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% String contextPath=request.getContextPath(); String error=(String) request.getAttribute("error"); String
        success=(String) request.getAttribute("success"); %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng ký - FastFood</title>

            <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
            <link rel="stylesheet" href="<%= contextPath %>/css/header.css">
            <link rel="stylesheet" href="<%= contextPath %>/css/footer.css">

            <style>
                .register-container {
                    max-width: 600px;
                    margin: 50px auto;
                    background: white;
                    padding: 40px;
                    border-radius: 10px;
                    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
                }

                .register-header {
                    text-align: center;
                    margin-bottom: 30px;
                }

                .register-header h2 {
                    color: #2c3e50;
                    font-size: 32px;
                    margin-bottom: 10px;
                }

                .register-header p {
                    color: #7f8c8d;
                }

                .form-row {
                    display: flex;
                    gap: 15px;
                }

                .form-row .form-group {
                    flex: 1;
                }

                .required {
                    color: #e74c3c;
                }

                .password-strength {
                    margin-top: 5px;
                    font-size: 12px;
                }

                .strength-weak {
                    color: #e74c3c;
                }

                .strength-medium {
                    color: #f39c12;
                }

                .strength-strong {
                    color: #27ae60;
                }

                .login-link {
                    text-align: center;
                    margin-top: 20px;
                    padding-top: 20px;
                    border-top: 1px solid #ecf0f1;
                }
            </style>
        </head>

        <body>
            <div class="wrapper">
                <%@ include file="includes/header.jsp" %>

                    <main class="content">
                        <div class="container">
                            <div class="register-container">
                                <div class="register-header">
                                    <h2><i class="fas fa-user-plus"></i> Đăng ký tài khoản</h2>
                                    <p>Tạo tài khoản để trải nghiệm dịch vụ tốt nhất</p>
                                </div>

                                <% if (error !=null) { %>
                                    <div class="alert alert-error">
                                        <i class="fas fa-exclamation-circle"></i>
                                        <%= error %>
                                    </div>
                                    <% } %>

                                        <% if (success !=null) { %>
                                            <div class="alert alert-success">
                                                <i class="fas fa-check-circle"></i>
                                                <%= success %>
                                            </div>
                                            <% } %>

                                                <form action="register" method="POST" id="registerForm">
                                                    <div class="form-group">
                                                        <label for="username">Tên đăng nhập <span
                                                                class="required">*</span></label>
                                                        <input type="text" class="form-control" id="username"
                                                            name="username"
                                                            placeholder="Chỉ chứa chữ, số và dấu gạch dưới" required>
                                                        <small style="color: #7f8c8d;">Từ 4-20 ký tự</small>
                                                    </div>

                                                    <div class="form-row">
                                                        <div class="form-group">
                                                            <label for="password">Mật khẩu <span
                                                                    class="required">*</span></label>
                                                            <input type="password" class="form-control" id="password"
                                                                name="password" placeholder="Tối thiểu 6 ký tự"
                                                                required>
                                                            <div class="password-strength" id="passwordStrength"></div>
                                                        </div>

                                                        <div class="form-group">
                                                            <label for="confirmPassword">Xác nhận mật khẩu <span
                                                                    class="required">*</span></label>
                                                            <input type="password" class="form-control"
                                                                id="confirmPassword" name="confirmPassword"
                                                                placeholder="Nhập lại mật khẩu" required>
                                                        </div>
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="fullName">Họ và tên <span
                                                                class="required">*</span></label>
                                                        <input type="text" class="form-control" id="fullName"
                                                            name="fullName" placeholder="Nhập họ tên đầy đủ" required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="email">Email <span class="required">*</span></label>
                                                        <input type="email" class="form-control" id="email" name="email"
                                                            placeholder="example@email.com" required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="phone">Số điện thoại</label>
                                                        <input type="tel" class="form-control" id="phone" name="phone"
                                                            placeholder="0xxxxxxxxx">
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="address">Địa chỉ</label>
                                                        <textarea class="form-control" id="address" name="address"
                                                            rows="3" placeholder="Nhập địa chỉ giao hàng"></textarea>
                                                    </div>

                                                    <button type="submit" class="btn btn-primary"
                                                        style="width: 100%; padding: 15px; font-size: 18px;">
                                                        <i class="fas fa-user-plus"></i> Đăng ký ngay
                                                    </button>
                                                </form>

                                                <div class="login-link">
                                                    <p>Đã có tài khoản? <a href="<%= contextPath %>/login.jsp">Đăng nhập
                                                            ngay</a></p>
                                                </div>
                            </div>
                        </div>
                    </main>

                    <%@ include file="includes/footer.jsp" %>
            </div>

            <script src="<%= contextPath %>/js/main.js"></script>
            <script src="<%= contextPath %>/js/validation.js"></script>
            <script>
                // Password strength indicator
                document.getElementById('password').addEventListener('input', function () {
                    const password = this.value;
                    const strengthDiv = document.getElementById('passwordStrength');

                    if (password.length === 0) {
                        strengthDiv.textContent = '';
                        return;
                    }

                    let strength = 0;
                    if (password.length >= 6) strength++;
                    if (password.length >= 10) strength++;
                    if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
                    if (/\d/.test(password)) strength++;
                    if (/[^a-zA-Z\d]/.test(password)) strength++;

                    if (strength <= 2) {
                        strengthDiv.textContent = 'Mật khẩu yếu';
                        strengthDiv.className = 'password-strength strength-weak';
                    } else if (strength <= 3) {
                        strengthDiv.textContent = 'Mật khẩu trung bình';
                        strengthDiv.className = 'password-strength strength-medium';
                    } else {
                        strengthDiv.textContent = 'Mật khẩu mạnh';
                        strengthDiv.className = 'password-strength strength-strong';
                    }
                });
            </script>
        </body>

        </html>