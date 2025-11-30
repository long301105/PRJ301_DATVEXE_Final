<%-- 
    Document   : busForm
    Created on : Jun 28, 2025, 8:47:26 AM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="currentUser" value="${sessionScope.user}"/>
<c:set var="isLoggedIn" value="${not empty currentUser}"/>
<c:set var="isAdmin" value="${currentUser.role eq 'admin'}"/>
<c:set var="bList" value="${requestScope.bList}"/>
<c:set var="busTypeList" value="${requestScope.busTypeList}"/>
<c:set var="errors" value="${requestScope.errors}"/>
<c:set var="generalMessage" value="${requestScope.generalMessage}"/>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin - Quản lý phương tiện</title>
    </head>
    <body>
        <c:choose>
            <c:when test="${isLoggedIn and isAdmin}">

                <%@include file="sideBar.jsp" %>

                <div class="main-content">
                    <div class="content-header">
                        <h1><i class="fas fa-tachometer-alt"></i>Quản lí phương tiện</h1>
                        <div class="user-info">
                            <div class="user-avatar">A</div>
                            <div>
                                <div style="font-weight: bold;">${currentUser.fullname}</div>
                                <div style="font-size: 0.9rem; color: #666;">${currentUser.role}</div>
                            </div>
                            <div class="logout">
                                <a href="${pageContext.request.contextPath}/MainController?action=logout">Logout</a>
                            </div>
                        </div>
                    </div> 

                    <br>

                    <div class="content">
                        <div class="message">
                            <c:if test="${not empty search_message}">
                                ${search_message}<br/>
                            </c:if>
                        </div>

                        <div class="search">
                            <span class="message"></span>
                            <h3>Tìm phương tiện</h3>

                            <div class="form-container">
                                <form action="BusController" method="post">
                                    <input type="hidden" name="action" value="searchBus">

                                    Nhập tên phương tiện: 
                                    <select name="BusName">
                                        <option value="">-- Chọn tên xe --</option> <!-- Thêm option trống -->
                                        <option value="Thaco Mobihome 120SL 2025" ${BusName == 'Thaco Mobihome 120SL 2025' ? 'selected' : ''}>Thaco Mobihome 120SL 2025</option>
                                        <option value="KIA Granbird Silkroad" ${BusName == 'KIA Granbird Silkroad' ? 'selected' : ''}>KIA Granbird Silkroad</option>
                                        <option value="Hyundai Universe EX12.5" ${BusName == 'Hyundai Universe EX12.5' ? 'selected' : ''}>Hyundai Universe EX12.5</option>
                                        <option value="KimLong99 G24" ${BusName == 'KimLong99 G24' ? 'selected' : ''}>KimLong99 G24</option>
                                    </select>

                                    Nhập trạng thái xe:
                                    <select name="Status">
                                        <option value="">-- Tất cả trạng thái --</option> <!-- Thêm option trống -->
                                        <option value="Sẵn sàng" ${Status == 'Sẵn sàng' ? 'selected' : ''}>Sẵn sàng</option>
                                        <option value="Bận" ${Status == 'Bận' ? 'selected' : ''}>Bận</option>
                                        <option value="Bảo trì" ${Status == 'Bảo trì' ? 'selected' : ''}>Bảo trì</option>
                                    </select>

                                    <div class="form-button">
                                        <input type="submit" value="Tìm kiếm">
                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="add">
                            <h3>Mua thêm phương tiện</h3>

                            <div class="form-container">
                                <form action="BusController" method="post">
                                    <input type="hidden" name="action" value="addBus">

                                    <label for="busNumber">Nhập biển kiểm soát:</label>
                                    <input type="text" id="busNumber" name="BusNumber" required>
                                    <c:if test="${not empty errors.busNumberError}">
                                        <span class="error-message">${errors.busNumberError}</span>
                                    </c:if>
                                    <br><br>

                                    <label for="busName">Chọn tên phương tiện:</label>
                                    <select name="BusName" id="busName" required>
                                        <option value="Thaco Mobihome 120SL 2025">Thaco Mobihome 120SL 2025</option>
                                        <option value="KIA Granbird Silkroad">KIA Granbird Silkroad</option>
                                        <option value="Hyundai Universe EX12.5">Hyundai Universe EX12.5</option>
                                        <option value="KimLong99 G24">KimLong99 G24</option>
                                    </select>
                                    <c:if test="${not empty errors.busNameError}">
                                        <span class="error-message">${errors.busNameError}</span>
                                    </c:if>
                                    <br><br>

                                    <label for="busTypeId">Chọn loại xe (số chỗ | phòng):</label>
                                    <p>*Lưu ý: Vui lòng chọn đúng cấu hình ghế theo thiết kế của xe!</p>
                                    <select name="BusTypeID" id="busTypeId" required>                    
                                        <c:forEach var="bt" items="${requestScope.busTypeList}">
                                            <option value="${bt.busTypeID}">${bt.seatCount} ${bt.category}</option>
                                        </c:forEach>                    
                                    </select>
                                    <c:if test="${not empty errors.busTypeIDError}">
                                        <span class="error-message">${errors.busTypeIDError}</span>
                                    </c:if>
                                    <br><br>

                                    <label for="description">Mô tả:</label>
                                    <textarea id="description" name="Description" rows="3" cols="30"></textarea>
                                    <br><br>

                                    Nhập trạng thái xe: *Mặc định xe mới nhập về sẽ luôn sẵn sàng!
                                    <select name="StatusDisplay" disabled="disabled">
                                        <option value="Sẵn sàng" selected="selected">Sẵn sàng</option>
                                    </select>
                                    <input type="hidden" name="Status" value="Sẵn sàng">
                                    <br><br>

                                    <div class="form-button">
                                        <input type="submit" value="Đặt mua">
                                        <c:if test="${not empty generalMessage}">
                                            <div class="message">${generalMessage}</div>
                                        </c:if>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="show">
                            <h3>Bảng thông tin phương tiện</h3>
                            <c:choose>
                                <%-- Thay đổi điều kiện này --%>
                                <c:when test="${not empty busList}">
                                    <c:if test="${not empty showMessage}">
                                        <span class="message">Thông báo: ${showMessage}</span>
                                    </c:if>
                                    <c:if test="${not empty searchMsg}">
                                        <span class="message">${searchMsg}</span>
                                    </c:if>

                                    <div class="table-container">
                                        <table border="1" cellspacing="0"> 
                                            <thead>
                                                <tr>
                                                    <td>ID</td>
                                                    <td>Biển Số</td>
                                                    <td>Tên Xe</td>
                                                    <td>Loại Xe</td>
                                                    <td>Mô Tả</td>
                                                    <td>Trạng Thái</td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%-- Sử dụng busList thay vì bList --%>
                                                <c:forEach var="b" items="${busList}">
                                                    <tr>
                                                        <td>${b.busID}</td>
                                                        <td>${b.busNumber}</td>
                                                        <td>${b.busName}</td>
                                                        <td>${b.busTypeName}</td> 
                                                        <td>${b.description}</td>
                                                        <td>${b.status}</td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <p>Không tìm thấy phương tiện nào</p>
                                    <c:if test="${not empty searchMsg}">
                                        <span class="message">${searchMsg}</span>
                                    </c:if>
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
