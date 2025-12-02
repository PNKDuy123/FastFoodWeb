<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% String contextPath=request.getContextPath(); String error=(String) request.getAttribute("error"); String
        redirect=request.getParameter("redirect"); String logoutMsg=request.getParameter("logout"); String
        successMsg=request.getParameter("success"); %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng nhập - FastFood</title>

            <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
            <link rel="stylesheet" href="<%= contextPath %>/css/header.css">
            <link rel="stylesheet" href="<%= contextPath %>/css/footer.css">

            <style>
                .login-container {
                    max-width: 450px;
                    margin: 80px auto;
                    background: white;
                    padding: 40px;
                    border-radius: 10px;
                    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
                }

                .login-header {
                    text-align: center;
                    margin-bottom: 30px;
                }

                .login-header h2 {
                    color: #2c3e50;
                    font-size: 32px;
                    margin-bottom: 10px;
                }

                .login-header p {
                    color: #7f8c8d;
                }

                .remember-forgot {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 20px;
                }

                .remember-me {
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .remember-me input[type="checkbox"] {
                    width: auto;
                    margin: 0;
                }

                .forgot-password {
                    color: #e74c3c;
                    font-size: 14px;
                }

                .register-link {
                    text-align: center;
                    margin-top: 20px;
                    padding-top: 20px;
                    border-top: 1px solid #ecf0f1;
                }

                .social-login {
                    margin-top: 30px;
                    text-align: center;
                }

                .social-login p {
                    color: #7f8c8d;
                    margin-bottom: 15px;
                }

                .social-buttons {
                    display: flex;
                    gap: 10px;
                }

                .social-btn {
                    flex: 1;
                    padding: 12px;
                    border: 1px solid #ddd;
                    border-radius: 5px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 8px;
                    cursor: pointer;
                    transition: all 0.3s ease;
                }

                .social-btn:hover {
                    background-color: #f8f9fa;
                }

                .social-btn.facebook {
                    color: #3b5998;
                }

                .social-btn.google {
                    color: #db4437;
                }
            </style>
        </head>

        <body>
            <div class="wrapper">
                <%@ include file="includes/header.jsp" %>

                    <main class="content">
                        <div class="container">
                            <div class="login-container">
                                <div class="login-header">
                                    <h2><i class="fas fa-sign-in-alt"></i> Đăng nhập</h2>
                                    <p>Chào mừng bạn quay trở lại!</p>
                                </div>

                                <% if (error !=null) { %>
                                    <div class="alert alert-error">
                                        <i class="fas fa-exclamation-circle"></i>
                                        <%= error %>
                                    </div>
                                    <% } %>

                                        <% if (logoutMsg !=null) { %>
                                            <div class="alert alert-success">
                                                <i class="fas fa-check-circle"></i> Đăng xuất thành công!
                                            </div>
                                            <% } %>

                                                <% if (successMsg !=null) { %>
                                                    <div class="alert alert-success">
                                                        <i class="fas fa-check-circle"></i> Đăng ký thành công! Vui lòng
                                                        đăng nhập.
                                                    </div>
                                                    <% } %>

                                                        <form action="<%= contextPath %>/login" method="POST"
                                                            id="loginForm">
                                                            <% if (redirect !=null && !redirect.isEmpty()) { %>
                                                                <input type="hidden" name="redirect"
                                                                    value="<%= redirect %>">
                                                                <% } %>

                                                                    <div class="form-group">
                                                                        <label for="username">Tên đăng nhập</label>
                                                                        <input type="text" class="form-control"
                                                                            id="username" name="username"
                                                                            placeholder="Nhập tên đăng nhập" required
                                                                            autofocus>
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label for="password">Mật khẩu</label>
                                                                        <input type="password" class="form-control"
                                                                            id="password" name="password"
                                                                            placeholder="Nhập mật khẩu" required>
                                                                    </div>

                                                                    <div class="remember-forgot">
                                                                        <label class="remember-me">
                                                                            <input type="checkbox" name="remember">
                                                                            <span>Ghi nhớ đăng nhập</span>
                                                                        </label>
                                                                        <a href="#" class="forgot-password">Quên mật
                                                                            khẩu?</a>
                                                                    </div>

                                                                    <button type="submit" class="btn btn-primary"
                                                                        style="width: 100%; padding: 15px; font-size: 18px;">
                                                                        <i class="fas fa-sign-in-alt"></i> Đăng nhập
                                                                    </button>
                                                        </form>

                                                        <div class="social-login">
                                                            <p>Hoặc đăng nhập bằng</p>
                                                            <div class="social-buttons">
                                                                <button class="social-btn facebook"
                                                                    onclick="alert('Chức năng đang phát triển')">
                                                                    <i class="fab fa-facebook-f"></i> Facebook
                                                                </button>
                                                                <button class="social-btn google"
                                                                    onclick="alert('Chức năng đang phát triển')">
                                                                    <i class="fab fa-google"></i> Google
                                                                </button>
                                                            </div>
                                                        </div>

                                                        <div class="register-link">
                                                            <p>Chưa có tài khoản? <a
                                                                    href="<%= contextPath %>/register.jsp">Đăng ký
                                                                    ngay</a></p>
                                                        </div>
                            </div>
                        </div>
                    </main>

                    <%@ include file="includes/footer.jsp" %>
            </div>

            <script src="<%= contextPath %>/js/main.js"></script>
            <script src="<%= contextPath %>/js/validation.js"></script>
        </body>

        </html>