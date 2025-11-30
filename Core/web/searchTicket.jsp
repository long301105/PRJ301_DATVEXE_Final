<%-- 
    Document   : searchTicket
    Created on : Jul 13, 2025, 12:13:47 AM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="isLoggedIn" value="${not empty sessionScope.user}"/>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tra cứu vé - Tùng Long Bus Lines</title>
        <link rel="stylesheet" href="assets/css/styleSearchTicket.css">
    </head>
    <body>
        <%@include file="header.jsp" %>

        <div class="main-content">
            <div class="form-container">
                <h3>Tra cứu thông tin đặt vé</h3>
                <form action="TicketController" method="post">
                    <input type="hidden" name="action" value="searchTicket">
                    <input type="text" name="phoneNum" placeholder="Vui lòng nhập số điện thoại" value="${phoneNum}">
                    <input type="text" name="ticketCode" placeholder="Vui lòng nhập mã vé" value="${ticketCode}">
                    <div class="message">
                        <c:if test="${not empty inputErr}">
                            <span style="color: red">${inputErr}</span>
                        </c:if>
                    </div>
                    <input type="submit" value="Tra cứu">
                </form>
            </div>

            <div class="show">
                <c:choose>
                    <c:when test="${not empty schedule and not empty booking}">
                        <h3>Kết quả tra cứu vé:</h3>
                        <div class="result">         
                            <p><strong>Mã vé:</strong> ${ticketCode}</p>
                            <p><strong>Mã khách hàng:</strong> ${booking.getUserID()}</p>
                            <p><strong>Mã đặt vé:</strong> ${booking.getBookingID()}</p>
                            <p><strong>Mã chuyến:</strong> ${schedule.getScheduleID()}</p>
                            <p><strong>Tuyến:</strong> ${schedule.getDeparture()} - ${schedule.getDestination()}</p>
                            <p><strong>Thời gian đặt vé:</strong> <fmt:formatDate value="${booking.getBookingDate()}" pattern="HH:mm | dd/MM/yyyy"/></p>
                            <p><strong>Thành tiền:</strong> ${booking.getTotalAmount()}</p>
                            <p><strong>Trạng thái:</strong> ${booking.getStatus()}</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:if test="${not empty generalMsg}">
                            <span style="color: red">${generalMsg}</span>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <%@include file="footer.jsp" %>
    </body>
</html>
