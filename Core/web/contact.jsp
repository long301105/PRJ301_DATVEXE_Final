<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tùng Long Bus Lines - Dịch Vụ Vận Chuyển Chất Lượng Cao</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Your existing CSS variables and styles */
        :root {
            /*background*/
            --bg-primary: #ffffff;
            --bg-secondary: #01011B;
            /*text, title*/
            --text-primary: #F8F8F8;
            --text-seconday: #CED4DA;
            /* accent (màu nhấn)*/
            --ac-primary: #00AE72;
            --ac-hover: #006241;
            --ac-secondary: #2ECC71;
            --btn-hover: #6C7B8B;
        }

        * {
            padding: 0;
            margin: 0;
            font-family: "Arial", sans-serif;
            font-size: 18px;
            box-sizing: border-box;
        }

        body {
            height: 100vh;
            position: relative;
            font-size: 18px;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
        }

        /* Header styles */
        /* Update the header styles to ensure consistent height */
header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 12px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.5);
    background-color: var(--bg-secondary);
    width: 100%;
    z-index: 1000;
    position: fixed;
    top: 0; /* Add this to ensure header stays at top */
    height: 94px; /* Set explicit height */
}
        .logo a {
            text-decoration: none;
            font-weight: bold;
            font-size: 1.5rem;
            flex-shrink: 0;
        }

        .nav-container {
            flex: 1;
            width: 100%;
        }

        .nav-container ul {
            display: flex;
            justify-content: flex-end;
        }

        .nav-container ul li {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .nav-container ul li a {
            display: block;
            padding: 10px 25px;
            margin: 0 5px;
            border-radius: 8px;
            text-decoration: none;
            color: var(--text-primary);
        }

        .nav-container ul li a:hover {
            background-color: var(--btn-hover);
        }

        span {
            color: var(--text-primary);
        }

        .nav-user {
            margin: 0 25px;
            display: flex;
            gap: 10px;
        }

        .nav-user a {
            padding: 10px 25px;
            text-decoration: none;
            border-radius: 8px;
            display: block;
            color: var(--text-primary);
        }

        .nav-user a:hover {
            background-color: var(--btn-hover);
        }

        .nav-user .nav-user-accent {
            background-color: var(--ac-primary);
            color: var(--text-primary);
        }

        .nav-user .nav-user-accent:hover {
            background-color: var(--ac-hover);
        }

/* Update main content to match header height */
.main-content {
    margin-top: 94px;
    min-height: calc(100vh - 94px);
    padding-top: 0; /* Remove any additional padding */
}

        /* Hero Banner with Diagonal Design */
        .hero-banner {
            position: relative;
            height: 600px;
            overflow: hidden;
            display: flex;
            align-items: center;
            background: linear-gradient(45deg, var(--bg-secondary) 0%, #1e3c72 50%, var(--ac-primary) 100%);
        }

        .hero-banner::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><polygon points="0,0 1000,0 800,1000 0,1000" fill="rgba(0,174,114,0.1)"/><polygon points="200,0 1000,200 1000,1000 600,1000" fill="rgba(255,255,255,0.05)"/></svg>');
            background-size: cover;
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 40px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .hero-text {
            color: white;
        }

        .hero-text h1 {
            font-size: 3.5rem;
            font-weight: bold;
            margin-bottom: 20px;
            line-height: 1.2;
            background: linear-gradient(45deg, #fff, var(--ac-primary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-text .tagline {
            font-size: 1.8rem;
            margin-bottom: 30px;
            color: #ffd700;
            font-weight: 600;
        }

        .hero-text p {
            font-size: 1.2rem;
            line-height: 1.6;
            margin-bottom: 40px;
            opacity: 0.9;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-primary {
            background: linear-gradient(45deg, var(--ac-primary), var(--ac-secondary));
            color: white;
        }

        .btn-outline {
            background: transparent;
            color: white;
            border: 2px solid white;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
        }

        .hero-visual {
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .floating-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 20px;
            padding: 30px;
            color: white;
            text-align: center;
            animation: floatAnimation 6s ease-in-out infinite;
        }

        @keyframes floatAnimation {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(2deg); }
        }

        .floating-card .icon {
            font-size: 4rem;
            margin-bottom: 20px;
            display: block;
        }

        .floating-card h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
        }

        /* Three Pillars Section */
        .pillars-section {
            padding: 100px 0;
            background: white;
            position: relative;
        }

        .pillars-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 100px;
            background: linear-gradient(135deg, transparent 0%, rgba(0,174,114,0.1) 100%);
            transform: skewY(-2deg);
            transform-origin: top left;
        }

        .section-header {
            text-align: center;
            margin-bottom: 80px;
            position: relative;
            z-index: 2;
        }

        .section-header h2 {
            font-size: 3rem;
            color: var(--bg-secondary);
            margin-bottom: 20px;
            position: relative;
        }

        .section-header h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: linear-gradient(45deg, var(--ac-primary), var(--ac-secondary));
            border-radius: 2px;
        }

        .section-header p {
            font-size: 1.3rem;
            color: #666;
            max-width: 600px;
            margin: 0 auto;
        }

        .pillars-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 40px;
        }

        .pillar {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 80px;
            align-items: center;
            margin-bottom: 120px;
            position: relative;
        }

        .pillar:nth-child(even) {
            direction: rtl;
        }

        .pillar:nth-child(even) > * {
            direction: ltr;
        }

        .pillar-content {
            position: relative;
        }

        .pillar-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(45deg, var(--ac-primary), var(--ac-secondary));
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: bold;
            margin-bottom: 20px;
            font-size: 1rem;
        }

        .pillar h3 {
            font-size: 2.5rem;
            color: var(--bg-secondary);
            margin-bottom: 25px;
            line-height: 1.2;
        }

        .pillar p {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #555;
            margin-bottom: 30px;
        }

        .pillar-features {
            list-style: none;
        }

        .pillar-features li {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 15px;
            font-size: 1rem;
            color: #666;
        }

        .pillar-features li::before {
            content: '✓';
            background: var(--ac-primary);
            color: white;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            flex-shrink: 0;
        }

        .pillar-visual {
            position: relative;
            height: 400px;
            border-radius: 20px;
            overflow: hidden;
            background: linear-gradient(135deg, var(--bg-secondary), var(--ac-primary));
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .pillar-visual .icon {
            font-size: 8rem;
            color: rgba(255,255,255,0.8);
            position: relative;
            z-index: 2;
        }

        .pillar-visual::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(45deg, transparent 0%, rgba(255,255,255,0.1) 100%);
            z-index: 1;
        }

        /* Stats Section */
        .stats-section {
            background: linear-gradient(135deg, var(--bg-secondary) 0%, #1e3c72 100%);
            padding: 80px 0;
            color: white;
        }

        .stats-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 40px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            text-align: center;
        }

        .stat-item {
            padding: 30px;
            border-radius: 15px;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
            transition: transform 0.3s ease;
        }

        .stat-item:hover {
            transform: translateY(-10px);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: var(--ac-primary);
            margin-bottom: 10px;
            display: block;
        }

        .stat-label {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Call to Action */
        .cta-section {
            padding: 80px 0;
            background: white;
            text-align: center;
        }

        .cta-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 40px;
        }

        .cta-section h2 {
            font-size: 2.5rem;
            color: var(--bg-secondary);
            margin-bottom: 20px;
        }

        .cta-section p {
            font-size: 1.2rem;
            color: #666;
            margin-bottom: 40px;
        }

        .cta-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Footer styles */
        footer {
            background-color: #01011B;
            color: #fff;
            padding: 30px 40px;
            text-align: center;
        }

        .footer-name {
            margin-bottom: 20px;
            color: orangered;
        }

        .footer-container {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto 30px auto;
            text-align: left;
        }

        .footer-left,
        .footer-right {
            flex: 1;
            min-width: 250px;
        }

        .footer-left strong {
            color: orangered;
        }

        .footer-left p,
        .footer-right ul {
            margin-bottom: 10px;
        }

        .footer-right ul {
            list-style: none;
            padding: 0;
            margin-top: 0;
        }

        .footer-right ul li a {
            color: #fff;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-right ul li a:hover {
            color: #007bff;
        }

        .footer-tem {
            margin-top: 20px;
            display: flex;
            gap: 15px;
            justify-content: flex-start;
        }

        .footer-tem img {
            height: 40px;
            width: auto;
            object-fit: contain;
        }

        #copyright {
            font-size: 0.85em;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.7);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-content {
                grid-template-columns: 1fr;
                text-align: center;
                padding: 0 20px;
            }

            .hero-text h1 {
                font-size: 2.5rem;
            }

            .pillar {
                grid-template-columns: 1fr;
                gap: 40px;
            }

            .pillar:nth-child(even) {
                direction: ltr;
            }

            .stats-container {
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
            }

            .nav-container ul {
                flex-direction: column;
                position: absolute;
                top: 100%;
                left: 0;
                right: 0;
                background: var(--bg-secondary);
                display: none;
            }
        }

        /* Animation classes */
        .fade-up {
            opacity: 0;
            transform: translateY(50px);
            transition: all 0.8s ease;
        }

        .fade-up.visible {
            opacity: 1;
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header style="background-color: #01011B">
        <div class="logo">
            <a href="Home.jsp" title="Tùng Long Bus Lines">
                <img src="assets/images/tunglong_logo.png" width="220px" height="70px"/>
            </a>
        </div>
        <nav class="nav-container">
            <ul class="nav-items">
                <li><a href="Home.jsp">Trang chủ</a></li>
                <li><a href="Trip.jsp">Đặt vé</a></li>
                <li><a href="TicketDetail.jsp">Tra cứu vé</a></li>
                <li><a href="Contact.jsp">Liên hệ</a></li>
            </ul>
        </nav>
        <span class="nav-span">|</span>
        <div class="nav-user">
            <!-- JSP logic would go here -->
            <a href="login.jsp">Đăng nhập</a>
            <a href="register.jsp" class="nav-user-accent">Đăng ký</a>
        </div>
    </header>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Hero Banner -->
        <section class="hero-banner">
            <div class="hero-content">
                <div class="hero-text fade-up">
                    <h1>Tùng Long Bus Lines</h1>
                    <p class="tagline">An Toàn • Tiện Lợi • Đúng Giờ</p>
                    <p>Hành trình của bạn, niềm tin của chúng tôi. Với hơn 6 năm kinh nghiệm, Tùng Long Bus Lines cam kết mang đến dịch vụ vận chuyển chất lượng cao nhất.</p>
                    <div class="hero-buttons">
                        <a href="Trip.jsp" class="btn btn-primary">
                            <i class="fas fa-ticket-alt"></i>
                            Đặt Vé Ngay
                        </a>
                        <a href="Contact.jsp" class="btn btn-outline">
                            <i class="fas fa-phone"></i>
                            Liên Hệ Tư Vấn
                        </a>
                    </div>
                </div>
                <div class="hero-visual fade-up">
                    <div class="floating-card">
                        <span class="icon">🚌</span>
                        <h3>Dịch Vụ Đẳng Cấp</h3>
                        <p>Trải nghiệm hành trình tuyệt vời</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Three Pillars Section -->
        <section class="pillars-section">
            <div class="section-header fade-up">
                <h2>Ba Trụ Cột Chất Lượng</h2>
                <p>Những cam kết vượt trội tạo nên thương hiệu Tùng Long Bus Lines</p>
            </div>

            <div class="pillars-container">
                <!-- Safety Pillar -->
                <div class="pillar fade-up">
                    <div class="pillar-content">
                        <div class="pillar-badge">
                            <i class="fas fa-shield-alt"></i>
                            Ưu tiên số 1
                        </div>
                        <h3>An Toàn Tuyệt Đối</h3>
                        <p>Sự an toàn của hành khách là ưu tiên hàng đầu. Chúng tôi đầu tư mạnh mẽ vào công nghệ hiện đại và đào tạo chuyên nghiệp để đảm bảo mỗi chuyến đi đều an toàn tuyệt đối.</p>
                        <ul class="pillar-features">
                            <li>Đội ngũ tài xế giàu kinh nghiệm, được đào tạo bài bản</li>
                            <li>Hệ thống giám sát GPS và camera an ninh 24/7</li>
                            <li>Xe được bảo dưỡng định kỳ theo tiêu chuẩn quốc tế</li>
                            <li>Công nghệ cảnh báo va chạm và kiểm soát tốc độ</li>
                            <li>Bảo hiểm toàn diện cho hành khách</li>
                        </ul>
                    </div>
                    <div class="pillar-visual">
                        <i class="fas fa-shield-alt icon"></i>
                    </div>
                </div>

                <!-- Convenience Pillar -->
                <div class="pillar fade-up">
                    <div class="pillar-content">
                        <div class="pillar-badge">
                            <i class="fas fa-star"></i>
                            Dịch vụ 5 sao
                        </div>
                        <h3>Tiện Lợi Tối Ưu</h3>
                        <p>Mỗi chi tiết được thiết kế để mang lại sự tiện lợi tối đa cho hành khách. Từ việc đặt vé đến trải nghiệm trên xe, tất cả đều được tối ưu hóa để phục vụ bạn.</p>
                        <ul class="pillar-features">
                            <li>Đặt vé online dễ dàng qua website và app mobile</li>
                            <li>Ghế ngồi cao cấp, điều hòa 2 chiều</li>
                            <li>WiFi miễn phí tốc độ cao</li>
                            <li>Hệ thống giải trí hiện đại với màn hình cá nhân</li>
                            <li>Dịch vụ đón trả tận nơi tại các điểm thuận tiện</li>
                        </ul>
                    </div>
                    <div class="pillar-visual">
                        <i class="fas fa-concierge-bell icon"></i>
                    </div>
                </div>

                <!-- Punctuality Pillar -->
                <div class="pillar fade-up">
                    <div class="pillar-content">
                        <div class="pillar-badge">
                            <i class="fas fa-clock"></i>
                            Cam kết 99%
                        </div>
                        <h3>Đúng Giờ Cam Kết</h3>
                        <p>Thời gian là vàng bạc. Chúng tôi hiểu rõ giá trị của từng phút giây trong cuộc sống bận rộn của bạn và cam kết đúng giờ với độ chính xác cao nhất.</p>
                        <ul class="pillar-features">
                            <li>Hệ thống định vị GPS theo dõi thời gian thực</li>
                            <li>Lịch trình được tối ưu hóa bằng AI</li>
                            <li>Đội ngũ điều hành chuyên nghiệp 24/7</li>
                            <li>Cam kết đền bù nếu chậm trễ không hợp lý</li>
                            <li>Thông báo tình trạng chuyến xe qua SMS/App</li>
                        </ul>
                    </div>
                    <div class="pillar-visual">
                        <i class="fas fa-stopwatch icon"></i>
                    </div>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
        <section class="stats-section">
            <div class="stats-container">
                <div class="stat-item fade-up">
                    <span class="stat-number">6+</span>
                    <div class="stat-label">Năm Kinh Nghiệm</div>
                </div>
                <div class="stat-item fade-up">
                    <span class="stat-number">195K+</span>
                    <div class="stat-label">Hành Khách Tin Tưởng</div>
                </div>
                <div class="stat-item fade-up">
                    <span class="stat-number">99.2%</span>
                    <div class="stat-label">Tỷ Lệ Đúng Giờ</div>
                </div>
                <div class="stat-item fade-up">
                    <span class="stat-number">15+</span>
                    <div class="stat-label">Tuyến Đường Phủ Sóng</div>
                </div>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="cta-section">
            <div class="cta-container fade-up">
                <h2>Bắt Đầu Hành Trình Của Bạn</h2>
                <p>Đặt vé ngay hôm nay để trải nghiệm dịch vụ vận chuyển đẳng cấp cùng Tùng Long Bus Lines</p>
                <div class="cta-buttons">
                    <a href="Trip.jsp" class="btn btn-primary">
                        <i class="fas fa-search"></i>
                        Tìm Chuyến Xe
                    </a>
                    <a href="TicketDetail.jsp" class="btn btn-outline" style="color: #01011B; border-color: #01011B;">
                        <i class="fas fa-ticket-alt"></i>
                        Tra Cứu Vé
                    </a>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer>
        <p class="footer-name"><strong>CÔNG TY DỊCH VỤ VẬN TẢI HÀNH KHÁCH TÙNG LONG - TÙNG LONG BUS LINES</strong></p>
        <div class="footer-container">
            <div class="footer-left">
                <p><strong>Địa chỉ:</strong> Lô E2a-7, Đường D1, Phường Long Thạnh Mỹ, Thành phố Thủ Đức, Thành phố Hồ Chí Minh.</p>
                <p><strong>Email:</strong> hotro@bustunglong.vn</p>
                <p><strong>Hotline:</strong> 1900 9999</p>
            </div>
            <div class="footer-right">
                <ul>
                    <li><a href="AboutUs.jsp">Về chúng tôi</a></li>
                    <li><a href="Question.jsp">Câu hỏi thường gặp và đánh giá của khách hàng</a></li>
                </ul>
                <div class="footer-tem">
                    <img src="assets/images/tem1.PNG"> 
                    <img src="assets/images/tem2.PNG">
                </div>
            </div>
        </div>
        <p id="copyright">Bản quyền &copy thuộc về Công Ty Dịch Vụ Vận Tải Hành Khách Tùng Long - Tùng Long Bus Lines</p>
    </footer>

<script>
    // Smooth scrolling for navigation links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });

    // Fade in animation on scroll
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
            }
        });
    }, observerOptions);

    document.querySelectorAll('.fade-up').forEach(el => {
        observer.observe(el);
    });

    // Counter animation for stats
    // Replace the animateCounter function with this updated version
function animateCounter(element, endValue, duration = 1500, suffix = '') {
    let startValue = 0;
    let startTime = null;
    
    const step = (timestamp) => {
        if (!startTime) startTime = timestamp;
        const progress = Math.min((timestamp - startTime) / duration, 1);
        
        if (suffix === '%') {
            // For percentages, show decimal
            const currentValue = (progress * endValue).toFixed(1);
            element.textContent = currentValue + suffix;
        } else if (endValue >= 1000000) {
            // For millions, show as M
            const currentValue = (progress * endValue / 1000000).toFixed(0);
            element.textContent = currentValue + 'M+';
        } else {
            // For regular numbers
            const currentValue = Math.floor(progress * endValue);
            element.textContent = currentValue.toLocaleString() + (suffix || '+');
        }
        
        if (progress < 1) {
            requestAnimationFrame(step);
        }
    };
    
    requestAnimationFrame(step);
}

// Update the stats observer
const statsObserver = new IntersectionObserver((entries, observer) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const numberElement = entry.target.querySelector('.stat-number');
            const originalText = numberElement.textContent.trim();
            let endValue = 0;
            let suffix = '';
            
            // Determine suffix and parse value
            if (originalText.includes('M')) {
                endValue = parseFloat(originalText.replace(/[^0-9.]/g, '')) * 1000000;
                suffix = 'M+';
            } else if (originalText.includes('%')) {
                endValue = parseFloat(originalText.replace(/[^0-9.]/g, ''));
                suffix = '%';
            } else if (originalText.includes('+')) {
                endValue = parseFloat(originalText.replace(/[^0-9.]/g, ''));
                suffix = '+';
            } else {
                endValue = parseFloat(originalText.replace(/[^0-9.]/g, ''));
            }
            
            if (!isNaN(endValue)) {
                // Store original text for final display
                numberElement.setAttribute('data-final', originalText);
                animateCounter(numberElement, endValue, 1500, suffix);
                
                // Ensure final value matches original after animation
                setTimeout(() => {
                    numberElement.textContent = originalText;
                }, 1600);
            }
            
            observer.unobserve(entry.target);
        }
    });
}, {
    threshold: 0.6
});
    statItems.forEach(item => statsObserver.observe(item));
</script>
