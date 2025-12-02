<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Banner Section -->
<link rel="stylesheet" href="css/banner.css">

<div class="banner">
    <div class="banner-slider">
        <!-- Slide 1 -->
        <div class="banner-slide active">
            <img src="images/Banner/3.png" alt="Banner 1">
            <div class="banner-overlay">
                <div class="banner-content">
                    <span class="banner-label">Ưu đãi đặc biệt</span>
                    <h1>Đồ Ăn Nhanh<br>Ngon - Nhanh - Tiện Lợi</h1>
                    <p>Thưởng thức những món ăn nhanh chất lượng cao với giá cả hợp lý. Giao hàng tận nơi trong 30 phút!</p>
                    <div class="banner-buttons">
                        <a href="#products" class="banner-btn banner-btn-primary">
                            Đặt Hàng Ngay
                        </a>
                        <a href="about.jsp" class="banner-btn banner-btn-secondary">
                            Tìm Hiểu Thêm
                        </a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Slide 2 -->
        <div class="banner-slide">
            <img src="images/Banner/1.png" alt="Banner 2">
            <div class="banner-overlay">
                <div class="banner-content">
                    <span class="banner-label">Combo Hot</span>
                    <h1>Combo Gia Đình<br>Siêu Tiết Kiệm</h1>
                    <p>Giảm ngay 30% cho các combo gia đình. Nhiều món ngon, giá cả phải chăng!</p>
                    <div class="banner-buttons">
                        <a href="#products" class="banner-btn banner-btn-primary">
                            Xem Combo
                        </a>
                        <a href="contact.jsp" class="banner-btn banner-btn-secondary">
                            Liên Hệ
                        </a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Slide 3 -->
        <div class="banner-slide">
            <img src="images/Banner/2.png" alt="Banner 3">
            <div class="banner-overlay">
                <div class="banner-content">
                    <span class="banner-label">Mới ra mắt</span>
                    <h1>Burger Đặc Biệt<br>Tháng Này</h1>
                    <p>Hương vị độc đáo, thịt tươi ngon. Đặt ngay để thưởng thức món mới nhất!</p>
                    <div class="banner-buttons">
                        <a href="product-detail.jsp?id=1" class="banner-btn banner-btn-primary">
                            Thử Ngay
                        </a>
                        <a href="#" class="banner-btn banner-btn-secondary">
                            Xem Menu
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Banner Navigation Dots -->
    <div class="banner-nav">
        <span class="banner-dot active" onclick="currentSlide(0)"></span>
        <span class="banner-dot" onclick="currentSlide(1)"></span>
        <span class="banner-dot" onclick="currentSlide(2)"></span>
    </div>
    
    <!-- Banner Arrows -->
    <button class="banner-arrow prev" onclick="changeSlide(-1)">
        <i class="fas fa-chevron-left"></i>
    </button>
    <button class="banner-arrow next" onclick="changeSlide(1)">
        <i class="fas fa-chevron-right"></i>
    </button>
</div>

<!-- Promo Banner -->
<div class="container">
    <div class="promo-banner">
        <h3>🎉 Khuyến Mãi Đặc Biệt - Giảm 20% cho đơn hàng đầu tiên!</h3>
        <p>Sử dụng mã: <span class="promo-code">WELCOME20</span></p>
    </div>
    
    <!-- Mini Banners Grid -->
    <div class="mini-banners">
        <div class="mini-banner">
            <img src="images/Banner/Fast_Delivery.png" alt="Fast Delivery">
            <div class="mini-banner-content">
                <h3>Giao Hàng Nhanh</h3>
                <p>Trong vòng 30 phút</p>
                <button class="mini-banner-btn">Đặt Ngay</button>
            </div>
        </div>
        
        <div class="mini-banner">
            <img src="images/Banner/Fresh_Food.png" alt="Fresh Food">
            <div class="mini-banner-content">
                <h3>Thực Phẩm Tươi</h3>
                <p>100% nguyên liệu sạch</p>
                <button class="mini-banner-btn">Tìm Hiểu</button>
            </div>
        </div>
        
        <div class="mini-banner">
            <img src="images/Banner/Best_Price.png" alt="Best Price">
            <div class="mini-banner-content">
                <h3>Giá Tốt Nhất</h3>
                <p>Ưu đãi mỗi ngày</p>
                <button class="mini-banner-btn">Xem Ngay</button>
            </div>
        </div>
       <div class="mini-banner">
    <img src="images/Banner/Easy_Order.png" alt="Easy Order">
    <div class="mini-banner-content">
        <h3>Đặt Hàng Dễ Dàng</h3>
        <p>Chỉ vài cú chạm – món ngon tới liền tay!</p>
        <button class="mini-banner-btn">Bắt Đầu Ngay</button>
    </div>
</div>

    </div>
</div>

<!-- Banner JavaScript -->
<script>
    let currentSlideIndex = 0;
    let slideInterval;
    
    // Auto slide
    function autoSlide() {
        slideInterval = setInterval(() => {
            changeSlide(1);
        }, 5000); // Change slide every 5 seconds
    }
    
    // Change slide
    function changeSlide(n) {
        clearInterval(slideInterval);
        const slides = document.querySelectorAll('.banner-slide');
        const dots = document.querySelectorAll('.banner-dot');
        
        currentSlideIndex += n;
        
        if (currentSlideIndex >= slides.length) {
            currentSlideIndex = 0;
        }
        if (currentSlideIndex < 0) {
            currentSlideIndex = slides.length - 1;
        }
        
        // Remove active class from all
        slides.forEach(slide => slide.classList.remove('active'));
        dots.forEach(dot => dot.classList.remove('active'));
        
        // Add active class to current
        slides[currentSlideIndex].classList.add('active');
        dots[currentSlideIndex].classList.add('active');
        
        autoSlide();
    }
    
    // Go to specific slide
    function currentSlide(n) {
        clearInterval(slideInterval);
        const slides = document.querySelectorAll('.banner-slide');
        const dots = document.querySelectorAll('.banner-dot');
        
        currentSlideIndex = n;
        
        slides.forEach(slide => slide.classList.remove('active'));
        dots.forEach(dot => dot.classList.remove('active'));
        
        slides[currentSlideIndex].classList.add('active');
        dots[currentSlideIndex].classList.add('active');
        
        autoSlide();
    }
    
    // Initialize auto slide
    document.addEventListener('DOMContentLoaded', function() {
        autoSlide();
        
        // Pause on hover
        const banner = document.querySelector('.banner');
        banner.addEventListener('mouseenter', () => {
            clearInterval(slideInterval);
        });
        
        banner.addEventListener('mouseleave', () => {
            autoSlide();
        });
        
        // Smooth scroll for banner buttons
        document.querySelectorAll('.banner-btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                const href = this.getAttribute('href');
                if (href.startsWith('#')) {
                    e.preventDefault();
                    const target = document.querySelector(href);
                    if (target) {
                        target.scrollIntoView({ behavior: 'smooth' });
                    }
                }
            });
        });
    });
</script>