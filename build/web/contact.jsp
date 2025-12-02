<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liên Hệ - Fast Food</title>
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/contact.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <!-- Header -->
    <jsp:include page="includes/header.jsp" />
    
    <!-- Banner -->
    <jsp:include page="includes/banner.jsp" />
    
    <div class="contact-page">
        <div class="container">
            <h1 class="contact-page-title">Liên Hệ Với Chúng Tôi</h1>
            
            <!-- Success/Error Message -->
            <% if (request.getParameter("success") != null) { %>
            <div class="contact-message success">
                <i class="fas fa-check-circle"></i>
                <span>Cảm ơn bạn! Chúng tôi đã nhận được tin nhắn và sẽ phản hồi sớm nhất.</span>
            </div>
            <% } else if (request.getParameter("error") != null) { %>
            <div class="contact-message error">
                <i class="fas fa-exclamation-circle"></i>
                <span>Có lỗi xảy ra. Vui lòng thử lại sau.</span>
            </div>
            <% } %>
            
            <div class="contact-container">
                <!-- Contact Form -->
                <div class="contact-form-section">
                    <h2>Gửi Tin Nhắn</h2>
                    <p>Hãy cho chúng tôi biết ý kiến của bạn. Chúng tôi luôn sẵn sàng lắng nghe!</p>
                    
                    <form action="contact" method="post" class="contact-form" onsubmit="return validateContactForm(this)">
                        <input type="hidden" name="action" value="submit">
                        
                        <div class="form-group">
                            <label for="name">Họ và Tên <span class="required">*</span></label>
                            <input type="text" id="name" name="name" class="form-control" 
                                   placeholder="Nhập họ và tên của bạn" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Email <span class="required">*</span></label>
                            <input type="email" id="email" name="email" class="form-control" 
                                   placeholder="example@email.com" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="phone">Số Điện Thoại</label>
                            <input type="tel" id="phone" name="phone" class="form-control" 
                                   placeholder="0123456789">
                        </div>
                        
                        <div class="form-group">
                            <label for="subject">Chủ Đề</label>
                            <select id="subject" name="subject" class="form-control">
                                <option value="general">Thắc mắc chung</option>
                                <option value="order">Đơn hàng</option>
                                <option value="feedback">Góp ý</option>
                                <option value="complaint">Khiếu nại</option>
                                <option value="other">Khác</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="message">Nội Dung <span class="required">*</span></label>
                            <textarea id="message" name="message" class="form-control" 
                                      placeholder="Nhập nội dung tin nhắn của bạn..." 
                                      maxlength="1000" required></textarea>
                            <div class="char-counter">
                                <span id="charCount">0</span>/1000 ký tự
                            </div>
                        </div>
                        
                        <button type="submit" class="submit-btn">
                            <i class="fas fa-paper-plane"></i>
                            Gửi Tin Nhắn
                        </button>
                    </form>
                </div>
                
                <!-- Contact Info -->
                <div class="contact-info-section">
                    <!-- Contact Information -->
                    <div class="contact-info-box">
                        <h3>Thông Tin Liên Hệ</h3>
                        
                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div class="contact-info-content">
                                <h4>Địa Chỉ</h4>
                                <p>218 Đ. Lĩnh Nam, Vĩnh Hưng, Hoàng Mai, Hà Nội, Việt Nam</p>
                            </div>
                        </div>
                        
                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="fas fa-phone"></i>
                            </div>
                            <div class="contact-info-content">
                                <h4>Điện Thoại</h4>
                                <p>
                                    <a href="tel:+84372746451">Mr-Duy 0372746451</a><br>
                                    <a href="tel:+84936228188">Mr-Lam 0936228188</a>
                                </p>
                            </div>
                        </div>
                        
                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <div class="contact-info-content">
                                <h4>Email</h4>
                                <p>
                                    <a href="mailto:info@fastfood.vn">info@fastfood.vn</a><br>
                                    <a href="mailto:support@fastfood.vn">support@fastfood.vn</a>
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Business Hours -->
                    <div class="business-hours">
                        <h3>Giờ Làm Việc</h3>
                        <ul class="hours-list">
                            <li>
                                <span class="day">Thứ 2 - Thứ 6</span>
                                <span class="time">8:00 - 22:00</span>
                            </li>
                            <li>
                                <span class="day">Thứ 7 - Chủ Nhật</span>
                                <span class="time">9:00 - 23:00</span>
                            </li>
                            <li>
                                <span class="day">Ngày lễ</span>
                                <span class="time">10:00 - 22:00</span>
                            </li>
                        </ul>
                    </div>
                    
                    <!-- Social Connect -->
                    <div class="social-connect">
                        <h3>Kết Nối Với Chúng Tôi</h3>
                        <p>Theo dõi chúng tôi trên các mạng xã hội</p>
                        <div class="social-buttons">
                            <a href="#" class="social-btn facebook">
                                <i class="fab fa-facebook-f"></i>
                            </a>
                            <a href="#" class="social-btn twitter">
                                <i class="fab fa-twitter"></i>
                            </a>
                            <a href="#" class="social-btn instagram">
                                <i class="fab fa-instagram"></i>
                            </a>
                            <a href="#" class="social-btn youtube">
                                <i class="fab fa-youtube"></i>
                            </a>
                            <a href="#" class="social-btn zalo">
                                <i class="fas fa-comment"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Map Section -->
            <div class="contact-map">
                <h3>Vị Trí Của Chúng Tôi</h3>
                <div class="map-container">
                    <!-- Google Maps Embed -->
                    <iframe 
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d14396.531055072144!2d105.87867692584229!3d20.982696587913107!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135afd765487289%3A0x21bd5839ba683d5f!2zVHLGsOG7nW5nIMSQ4bqhaSBI4buNYyBLaW5oIFThur8gS-G7uSBUaHXhuq10IEPDtG5nIE5naGnhu4dw!5e1!3m2!1svi!2s!4v1763521427281!5m2!1svi!2s" 
                        allowfullscreen="" 
                        loading="lazy" 
                        referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                    
                </div>
            </div>
        </div>
    </div>
    
    <!-- Footer -->
    <jsp:include page="includes/footer.jsp" />
    
    <!-- JavaScript Files -->
    <script src="js/main.js"></script>
    <script src="js/validation.js"></script>
    
    <script>
        // Character counter for message textarea
        document.addEventListener('DOMContentLoaded', function() {
            const messageTextarea = document.getElementById('message');
            const charCount = document.getElementById('charCount');
            
            if (messageTextarea && charCount) {
                messageTextarea.addEventListener('input', function() {
                    charCount.textContent = this.value.length;
                });
            }
        });
    </script>
</body>
</html>