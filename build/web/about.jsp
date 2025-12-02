<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giới Thiệu - FastFood</title>
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/about.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="wrapper">
        <!-- Header -->
        <jsp:include page="includes/header.jsp" />
        
        <!-- Main Content -->
        <main class="content">
            <div class="about-page">
                <!-- Hero Section -->
                <section class="about-hero">
                    <div class="container">
                        <h1>Về Chúng Tôi</h1>
                        <p>Mang đến những trải nghiệm ẩm thực tuyệt vời với đồ ăn nhanh chất lượng cao</p>
                    </div>
                </section>
                
                <!-- Story Section -->
                <section class="about-story">
                    <div class="container">
                        <div class="story-content">
                            <div class="story-image">
                                <img src="images/about/cauchuyen.jpg" alt="Câu chuyện của chúng tôi">
                            </div>
                            <div class="story-text">
                                <h2>Câu Chuyện Của Chúng Tôi</h2>
                                <p>FastFood được thành lập với mong muốn mang đến những món ăn nhanh chất lượng cao, ngon miệng và an toàn cho sức khỏe. Chúng tôi tin rằng đồ ăn nhanh không chỉ là sự tiện lợi mà còn là trải nghiệm ẩm thực đáng nhớ.</p>
                                
                                <p>Từ những ngày đầu khiêm tốn, chúng tôi đã không ngừng phát triển và hoàn thiện để trở thành một trong những thương hiệu đồ ăn nhanh được yêu thích nhất. Với đội ngũ đầu bếp tài năng và tâm huyết, mỗi món ăn đều được chế biến kỹ lưỡng từ nguyên liệu tươi ngon nhất.</p>
                                
                                <div class="story-highlight">
                                    <p><strong>"Chất lượng là ưu tiên hàng đầu, sự hài lòng của khách hàng là động lực của chúng tôi"</strong></p>
                                </div>
                                
                                <p>Ngày nay, FastFood tự hào phục vụ hàng ngàn khách hàng mỗi ngày với tiêu chuẩn cao nhất về chất lượng, vệ sinh an toàn thực phẩm và dịch vụ khách hàng.</p>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Values Section -->
                <section class="about-values">
                    <div class="container">
                        <h2>Giá Trị Cốt Lõi</h2>
                        <div class="values-grid">
                            <div class="value-card">
                                <div class="value-icon">
                                    <i class="fas fa-heart"></i>
                                </div>
                                <h3>Chất Lượng</h3>
                                <p>Cam kết sử dụng nguyên liệu tươi ngon, đảm bảo vệ sinh an toàn thực phẩm tuyệt đối.</p>
                            </div>
                            
                            <div class="value-card">
                                <div class="value-icon">
                                    <i class="fas fa-shipping-fast"></i>
                                </div>
                                <h3>Nhanh Chóng</h3>
                                <p>Giao hàng trong 30-45 phút, đảm bảo món ăn luôn nóng và tươi ngon khi đến tay bạn.</p>
                            </div>
                            
                            <div class="value-card">
                                <div class="value-icon">
                                    <i class="fas fa-smile"></i>
                                </div>
                                <h3>Tận Tâm</h3>
                                <p>Đội ngũ nhân viên nhiệt tình, chu đáo, luôn sẵn sàng phục vụ với nụ cười thân thiện.</p>
                            </div>
                            
                            <div class="value-card">
                                <div class="value-icon">
                                    <i class="fas fa-leaf"></i>
                                </div>
                                <h3>Bền Vững</h3>
                                <p>Cam kết bảo vệ môi trường với bao bì thân thiện và quy trình sản xuất bền vững.</p>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Stats Section -->
                <section class="about-stats">
                    <div class="container">
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">1000+</div>
                                <div class="stat-label">Khách Hàng Hài Lòng</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">50+</div>
                                <div class="stat-label">Món Ăn Đa Dạng</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">5</div>
                                <div class="stat-label">Năm Kinh Nghiệm</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">30'</div>
                                <div class="stat-label">Thời Gian Giao Hàng</div>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Team Section -->
                <section class="about-team">
                    <div class="container">
                        <h2>Đội Ngũ Của Chúng Tôi</h2>
                        <p class="section-subtitle">Những thành viên tài năng và tâm huyết</p>
                        
                        <div class="team-grid">
                            <!-- Team Member 1 - Thay thế bằng thông tin thật -->
                            <div class="team-member">
                                <div class="team-photo">
                                    <img src="images/about/member/Duy.jpg" alt="Phạm Ngọc Khương Duy">
                                </div>
                                <div class="team-info">
                                    <h3>Phạm Ngọc K Duy</h3>
                                    <div class="team-role">Team Leader</div>
                                    <div class="team-birth">20/01/2004</div>
                                    <div class="team-social">
                                        <a href="https://www.facebook.com/ph.kduyy"><i class="fab fa-facebook"></i></a>
                                        <a href="https://www.instagram.com/_yudie_khuwg/"><i class="fab fa-instagram"></i></a>
                                        <a href="#"><i class="fab fa-github"></i></a>
                                    </div>
                                </div>
                            </div>
                                                        <!-- Team Member 2 -->
                            <div class="team-member">
                                <div class="team-photo">
                                    <img src="images/about/member/CaoXuanLam.jpg" alt="Cao Xuân Lâm">
                                </div>
                                <div class="team-info">
                                    <h3>Cao Xuân Lâm</h3>
                                    <div class="team-role">Secreaty</div>
                                    <div class="team-birth">09/12/2004</div>
                                    <div class="team-social">
                                        <a href="https://www.facebook.com/xuanlam.cao.509"><i class="fab fa-facebook"></i></a>
                                        <a href="https://www.instagram.com/xuanlam_24/"><i class="fab fa-instagram"></i></a>
                                        <a href="#"><i class="fab fa-github"></i></a>
                                    </div>
                                </div>
                            </div>
                            <!-- Team Member 4 -->
                            <div class="team-member">
                                <div class="team-photo">
                                    <img src="images/about/member/ManhHung.jpg" alt="Từ Đức Mạnh Hùng">
                                </div>
                                <div class="team-info">
                                    <h3>Từ Đức Mạnh Hùng</h3>
                                    <div class="team-role">Developer</div>
                                    <div class="team-birth">01/06/2004</div>
                                    <div class="team-social">
                                        <a href="https://www.facebook.com/hung.tu.5473894"><i class="fab fa-facebook"></i></a>
                                        <a href="https://www.instagram.com/manhhungtuduc/"><i class="fab fa-instagram"></i></a>
                                        <a href="#"><i class="fab fa-github"></i></a>
                                    </div>
                                </div>
                            </div>
                             <div class="team-member">
                                <div class="team-photo">
                                    <img src="images/about/member/Tung.jpg" alt="Trương Quang Tùng">
                                </div>
                                <div class="team-info">
                                    <h3>Trương Quang Tùng</h3>
                                    <div class="team-role">Personal Assistant</div>
                                    <div class="team-birth">08/12/2004</div>
                                    <div class="team-social">
                                        <a href="https://www.facebook.com/2q.tung"><i class="fab fa-facebook"></i></a>
                                        <a href="https://www.instagram.com/_optical_spare_/"><i class="fab fa-instagram"></i></a>
                                        <a href="#"><i class="fab fa-github"></i></a>
                                    </div>
                                </div>
                            </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Mission Section -->
                <section class="about-mission">
                    <div class="container">
                        <div class="mission-content">
                            <h2>Sứ Mệnh Của Chúng Tôi</h2>
                            <p>FastFood cam kết mang đến trải nghiệm ẩm thực tốt nhất cho khách hàng thông qua việc cung cấp những món ăn nhanh chất lượng cao, phục vụ nhanh chóng và chu đáo.</p>
                            <p>Chúng tôi không ngừng đổi mới và sáng tạo để đáp ứng nhu cầu ngày càng cao của khách hàng, đồng thời giữ vững cam kết về chất lượng và an toàn thực phẩm.</p>
                            
                            <div class="mission-features">
                                <div class="mission-feature">
                                    <i class="fas fa-utensils"></i>
                                    <h3>Đa Dạng Menu</h3>
                                    <p>Hơn 50 món ăn phong phú từ burger, pizza đến các món ăn vặt</p>
                                </div>
                                
                                <div class="mission-feature">
                                    <i class="fas fa-certificate"></i>
                                    <h3>Chứng Nhận ATTP</h3>
                                    <p>Đạt chuẩn vệ sinh an toàn thực phẩm theo quy định</p>
                                </div>
                                
                                <div class="mission-feature">
                                    <i class="fas fa-headset"></i>
                                    <h3>Hỗ Trợ 24/7</h3>
                                    <p>Đội ngũ chăm sóc khách hàng luôn sẵn sàng hỗ trợ</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Timeline Section -->
                <section class="about-timeline">
                    <div class="container">
                        <h2>Hành Trình Phát Triển</h2>
                        
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="timeline-year">2019</div>
                                <div class="timeline-content">
                                    <h3>Khởi Đầu</h3>
                                    <p>FastFood được thành lập với cửa hàng đầu tiên tại Hà Nội. Bắt đầu với menu đơn giản nhưng chất lượng.</p>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <div class="timeline-year">2020</div>
                                <div class="timeline-content">
                                    <h3>Mở Rộng</h3>
                                    <p>Mở thêm 3 chi nhánh mới và ra mắt dịch vụ giao hàng tận nơi, phục vụ hàng trăm khách hàng mỗi ngày.</p>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <div class="timeline-year">2021</div>
                                <div class="timeline-content">
                                    <h3>Đổi Mới</h3>
                                    <p>Triển khai website đặt hàng trực tuyến và ứng dụng mobile, nâng cao trải nghiệm khách hàng.</p>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <div class="timeline-year">2023</div>
                                <div class="timeline-content">
                                    <h3>Phát Triển Bền Vững</h3>
                                    <p>Cam kết sử dụng bao bì thân thiện với môi trường và nguồn nguyên liệu bền vững.</p>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <div class="timeline-year">2024</div>
                                <div class="timeline-content">
                                    <h3>Hiện Tại</h3>
                                    <p>Với hơn 10 chi nhánh và đội ngũ 100+ nhân viên, FastFood tiếp tục phát triển và mở rộng.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- CTA Section -->
                <section class="about-cta" style="background: #555; padding: 60px 0; text-align: center; color: white;">
                    <div class="container">
                        <h2 style="color: white; margin-bottom: 20px;">Sẵn Sàng Đặt Hàng?</h2>
                        <p style="font-size: 18px; margin-bottom: 30px;">Trải nghiệm ngay những món ăn ngon tuyệt vời từ FastFood!</p>
                        <div style="display: flex; gap: 15px; justify-content: center; flex-wrap: wrap;">
                            <a href="index.jsp" class="btn btn-primary" style="background: white; color: #666666; padding: 15px 40px; border-radius: 8px; font-size: 18px;">
                                <i class="fas fa-shopping-cart"></i> Đặt Hàng Ngay
                            </a>
                            <a href="contact.jsp" class="btn btn-secondary" style="background: transparent; color: white; border: 2px solid white; padding: 15px 40px; border-radius: 8px; font-size: 18px;">
                                <i class="fas fa-phone"></i> Liên Hệ Chúng Tôi
                            </a>
                        </div>
                    </div>
                </section>
            </div>
        </main>
        
        <!-- Footer -->
        <jsp:include page="includes/footer.jsp" />
    </div>
    
    <!-- JavaScript Files -->
    <script src="js/main.js"></script>
    
    <script>
        // Animate stats on scroll
        const animateStats = () => {
            const stats = document.querySelectorAll('.stat-number');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        const target = entry.target;
                        const text = target.textContent;
                        const number = parseInt(text);
                        
                        if (!isNaN(number)) {
                            let current = 0;
                            const increment = number / 50;
                            const timer = setInterval(() => {
                                current += increment;
                                if (current >= number) {
                                    target.textContent = text;
                                    clearInterval(timer);
                                } else {
                                    target.textContent = Math.floor(current) + (text.includes('+') ? '+' : text.includes("'") ? "'" : '');
                                }
                            }, 30);
                        }
                        observer.unobserve(target);
                    }
                });
            }, { threshold: 0.5 });
            
            stats.forEach(stat => observer.observe(stat));
        };
        
        // Animate timeline on scroll
        const animateTimeline = () => {
            const timelineItems = document.querySelectorAll('.timeline-item');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.2 });
            
            timelineItems.forEach((item, index) => {
                item.style.opacity = '0';
                item.style.transform = 'translateY(30px)';
                item.style.transition = `all 0.6s ease ${index * 0.1}s`;
                observer.observe(item);
            });
        };
        
        // Initialize animations
        document.addEventListener('DOMContentLoaded', () => {
            animateStats();
            animateTimeline();
        });
    </script>
</body>
</html>
                          