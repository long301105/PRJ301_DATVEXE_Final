<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tùng Long Bus Lines</title>
        <link rel="stylesheet" href="assets/css/DatVeXe.css"/>
    </head>
    <body>
        <header style="background-color: #01011B">
            <div class="logo">
                <a href="Home.jsp" title="Tùng Long Bus Lines" >
                    <img src="assets/images/tunglong_logo.png" width="220px" height="70px"/>
                </a>
            </div>
            <nav class="nav-container">
                <ul class="nav-items">
                    <li>
                        <a href="Home.jsp">Trang chủ</a>
                    </li>
                    <li>
                        <a href="Trip.jsp">Đặt vé</a>
                    </li>
                    <li>
                        <a href="TicketDetail.jsp">Tra cứu vé</a>
                    </li>
                    <li>
                        <a href="Contact.jsp">Liên hệ</a>
                    </li>
                </ul>
            </nav>

            <span class="nav-span">|</span>

            <div class="nav-user">
                <a href="login.jsp">Đăng nhập</a>
                <a href="register.jsp" class="nav-user-accent">Đăng ký</a>
            </div>
        </header>
        <main>
            <div class="banner-video">
                <video autoplay loop muted poster="poster_video.jpg">
                    <source src="assets/videos/Tùng_Long_Bus_Lines_Video.mp4" type="video/mp4">
                    <source src="video_nen.webm" type="video/webm">
                </video>
            </div>
        </main>

    </section>
    <section class="popular-trip-section">
        <div class="container popular-controller"> <h1>Các tuyến đường được ưa chuộng nhất</h1>
            <div class="popular-trip-row">
                <div class="trip-item">
                    <div class="trip-image">
                        <img src="assets/images/dalat_huyndai.png" alt="Xe đi Đà Lạt">
                    </div>
                    <div class="trip-item-detail">
                        <h3>TP Hồ Chí Minh ➢ TP Đà Lạt</h3>
                        <p class="description">
                            Hãy chuẩn bị cho một chuyến đi đầy cảm hứng từ TP. Hồ Chí Minh đến thành phố ngàn hoa Đà Lạt! Tận hưởng khung cảnh thiên nhiên thay đổi dọc đường, từ sự nhộn nhịp của đô thị đến không khí trong lành, mát mẻ của cao nguyên. Chuyến đi này không chỉ đưa bạn đến điểm đến, mà còn là cơ hội để thư giãn và bắt đầu những trải nghiệm đáng nhớ.
                        </p>
                        <p><strong>Quãng đường: </strong>305 km</p>
                        <p><strong>Tổng thời gian: </strong>8 giờ</p>
                        <p class="price"><strong>Giá vé: </strong>290.000đ</p>
                        <a href="Trip.jsp" class="btn-trip-detail">Tìm hiểu thêm</a>
                    </div>
                </div>

                <div class="trip-item">
                    <div class="trip-image">
                        <img src="assets/images/hcm_nhatrang.png" alt="Xe đi Nha Trang">
                    </div>
                    <div class="trip-item-detail">
                        <h3>TP Hồ Chí Minh ➢ Nha Trang</h3>
                        <p class="description">
                            Khám phá vẻ đẹp bờ biển Nha Trang với chuyến đi thoải mái từ TP. Hồ Chí Minh. Tận hưởng nắng vàng, biển xanh và những bãi cát trắng trải dài. Chúng tôi mang đến hành trình tiện nghi để bạn sẵn sàng cho kỳ nghỉ dưỡng tuyệt vời tại thành phố biển này.
                        </p>
                        <p><strong>Quãng đường: </strong>440 km</p>
                        <p><strong>Tổng thời gian: </strong>9 giờ</p>
                        <p class="price"><strong>Giá vé: </strong>350.000đ</p>
                        <a href="Trip.jsp" class="btn-trip-detail">Tìm hiểu thêm</a>
                    </div>
                </div>

                <div class="trip-item">
                    <div class="trip-image">
                        <img src="assets/images/hcm_phanthiett.png" alt="Xe đi Phan Thiết">
                    </div>
                    <div class="trip-item-detail">
                        <h3>TP Hồ Chí Minh ➢ Phan Thiết</h3>
                        <p class="description">
                            Tận hưởng hành trình từ TP. Hồ Chí Minh đến Phan Thiết, thành phố biển đầy nắng và gió với những đồi cát mênh mông và hải sản tươi ngon. Chuyến đi này sẽ đưa bạn đến những trải nghiệm độc đáo, từ khám phá ẩm thực đến các hoạt động thể thao biển sôi động.
                        </p>
                        <p><strong>Quãng đường: </strong>200 km</p>
                        <p><strong>Tổng thời gian: </strong>5 giờ</p>
                        <p class="price"><strong>Giá vé: </strong>200.000đ</p>
                        <a href="Trip.jsp" class="btn-trip-detail">Tìm hiểu thêm</a>
                    </div>
                </div>
            </div>
        </div>
    </section>


    <section class="about-us-section">
        <div class="container">
            <h2>Tùng Long Bus Lines</h2>
            <p class="intro-text">Với gần 7 năm kinh nghiệm trong ngành vận tải hành khách, Tùng Long Bus Lines tự hào là đối tác tin cậy của hàng triệu khách hàng trên khắp Việt Nam. Chúng tôi cam kết mang đến những chuyến đi an toàn, tiện nghi và đúng giờ, kết nối bạn với mọi miền đất nước.</p>
            <div class="stats-grid">
                <div class="stat-item">
                    <h3>6+</h3>
                    <p>Năm kinh nghiệm</p>
                </div>
                <div class="stat-item">
                    <h3>15+</h3>
                    <p>Tuyến đường</p>
                </div>
                <div class="stat-item">
                    <h3>1M+</h3>
                    <p>Khách hàng hài lòng</p>
                </div>
                <div class="stat-item">
                    <h3>24/7</h3>
                    <p>Hỗ trợ</p>
                </div>
            </div>
            <a href="AboutUs.jsp" class="btn-primary">Tìm hiểu thêm về chúng tôi</a>
        </div>
    </section>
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


</body>
</html>