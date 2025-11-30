<%-- 
    Document   : sideBar
    Created on : Jul 5, 2025, 11:00:25 AM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<div class="side-bar">
    <div class="logo">
        <img>
    </div>
    <div class="admin-actions">
        <form action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="locationManage">
            <input type="submit" value="Quản lí địa điểm">              
        </form>
        <form action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="routeManage">
            <input type="submit" value="Quản lí tuyến">
        </form>
        <form action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="scheduleManage"> <!--Thay thế cho table Trip cũ -->
            <input type="submit" value="Quản lí lịch trình">
        </form>
        <form action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="busManage"> <!-- CHỖ NÀY MỐT STYLE ĐẬM MÀU ĐỂ BIÊT LÀ ĐANG Ở TAB QUẢN LÍ BUS -->
            <input type="submit" value="Quản lí phương tiện">
        </form>
        <form action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="staffManage">
            <input type="submit" value="Quản lí nhân viên">
        </form>
        <a href="${pageContext.request.contextPath}/Home.jsp">Trở về trang chủ</a>
    </div>
</div>
