<%-- 
    Document   : routeForm
    Created on : Jun 30, 2025, 8:05:05 PM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="loggedInUser" value="${sessionScope.user}"/>
<c:set var="isLoggedIn" value="${not empty loggedInUser}"/>
<c:set var="isAdmin" value="${loggedInUser.role eq 'admin'}"/>
<c:set var="departure_keyword" value="${requestScope.departure_keyword}"/>
<c:set var="destination_keyword" value="${requestScope.destination_keyword}"/>
<c:set var="search_message" value="${requestScope.search_message}"/>
<c:set var="input_message" value="${requestScope.input_message}"/>
<c:set var="searchPerformed" value="${requestScope.searchPerformed}"/>
<c:set var="routeList" value="${requestScope.routes}"/>
<c:set var="departure_err" value="${requestScope.departure_err}"/>
<c:set var="destination_err" value="${requestScope.destination_err}"/>
<c:set var="distance_err" value="${requestScope.distance_err}"/>
<c:set var="checkError" value="${requestScope.checkError}"/>
<c:set var="add_message" value="${requestScope.add_message}"/>
<c:set var="locationList" value="${requestScope.locationList}"/>


<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin - Quản lí tuyến</title>
    </head>
    <body>
        <c:choose>
            <c:when test="${isLoggedIn and isAdmin}">
                <h1>Hello World!</h1>

                <%@include file="sideBar.jsp" %>

                <div class="main-content">
                    <!-- Header -->
                    <div class="content-header">
                        <h1><i class="fas fa-tachometer-alt"></i>Quản lí tuyến</h1>
                        <div class="user-info">
                            <div class="user-avatar">A</div>
                            <div>
                                <div style="font-weight: bold;">${loggedInUser.fullname}</div>
                                <div style="font-size: 0.9rem; color: #666;">${loggedInUser.role}</div>
                            </div>
                            <div class="logout">
                                <a href="${pageContext.request.contextPath}/MainController?action=logout">Logout</a>
                            </div>
                        </div>
                    </div> 

                    <div class="main">
                        <div class="message">
                            <c:if test="${not empty search_message}">
                                ${search_message}<br/>
                            </c:if>
                        </div>

                        <div class="search">
                            <h3>Tìm kiếm tuyến đường</h3>
                            <form action="RouteController" method="post">
                                <input type="hidden" name="action" value="searchRoute"/>
                                <input type="text" name="strDepartKeyword" placeholder="Nhập điểm xuất phát ..." 
                                       value="${departure_keyword}"/><br>

                                <input type="text" name="strDestinaKeyword" placeholder="Nhập đích đến ..." 
                                       value="${destination_keyword}"/>
                                <input type="submit" value="Tìm tuyến"/>

                                <div class="message">
                                    ${input_message}
                                </div>
                            </form>
                        </div>

                        <div class="add">
                            <h3>Thêm tuyến đường mới</h3>
                            <form action="RouteController" method="post">
                                <input type="hidden" name="action" value="addRoute">

                                Nhập điểm xuất phát:
                                <!-- Điểm xuất phát -->
                                <select name="departure_name">
                                    <option value="">-- Chọn điểm xuất phát --</option>
                                    <c:forEach var="l" items="${locationList}">
                                        <option value="${l.name}">${l.name}</option>
                                    </c:forEach>
                                </select>
                                <div class="message">
                                    ${departure_err}
                                </div>

                                Nhập đích đến:
                                <!-- Đích đến -->
                                <select name="destination_name">
                                    <option value="">-- Chọn đích đến --</option>
                                    <c:forEach var="l" items="${locationList}">
                                        <option value="${l.name}">${l.name}</option>
                                    </c:forEach>
                                </select>
                                <div class="message">
                                    ${destination_err}
                                </div>

                                Nhập khoảng cách: <input type="text" name="distance">
                                <div class="message">
                                    ${distance_err}
                                </div>

                                <input type="submit" value="Thêm tuyến mới">
                                <div class="message">
                                    ${add_message}
                                </div>
                            </form>
                        </div>

                                <br>
                        <div class="show">
                            <c:choose>
                                <c:when test="${not empty routeList}">
                                    <div class="table-container">
                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Điểm Xuất Phát</th>
                                                    <th>Đích Đến</th>
                                                    <th>KM</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="r" items="${routeList}">
                                                    <tr>
                                                        <td>${r.route_id}</td>
                                                        <td>${r.departure}</td>
                                                        <td>${r.destination}</td>
                                                        <td>${r.distance_km}</td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <p>Không có tuyến đường nào trong danh sách.</p>
                                </c:otherwise>
                            </c:choose>
                        </div>


                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <c:redirect url="/Home.jsp"/>
            </c:otherwise>
        </c:choose>


    </body>
</html>
