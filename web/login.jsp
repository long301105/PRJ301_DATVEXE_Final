<%--
    Document   : login
    Created on : May 31, 2025, 7:53:07 PM
    Author     : Tung Tung
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập | Tùng Long Bus Lines</title>
        <link rel="stylesheet" href="assets/css/styleLogin.css"/>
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
        </header>

        <main class="main-content">
            <div class="login-pannel" id="loginPanel">
                <div class="login-pannel-left"> 
                </div>
                <div class="login-pannel-right">
                    <form action="MainController" method="post" class="login-form">
                        <input type="hidden" name="action" value="login">
                        <h2>Đăng nhập vào tài khoản </h2>
                        <div class="user-input">
                            <input type="text" name="uPN" placeholder="Nhập số điện thoại" pattern="[0-9]*" inputmode="numeric" required>
                            <input type="password" name="uPW" placeholder="Nhập mật khẩu" required>
                        </div>
                        <div class="form-button">
                            <div class="form-button-first">
                                <div class="remember-me-group">
                                    <input type="checkbox" name="uRemember" id="rememberMe">
                                    <label for="rememberMe">Ghi nhớ tôi</label>
                                </div>
                                <input type="submit" name="login-btn" value="Đăng nhập" class="submit-button">
                            </div>
                            <div class="form-button-second">
                                <span class="divider-line">______________________</span>
                                <p>Bạn chưa có tài khoản ?</p>
                                <span class="divider-line"></span>
                                <a href="register.jsp" class="register-link">Đăng kí ngay</a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </main>

    </body>
</html>
