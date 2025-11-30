<%-- 
    Document   : staffForm
    Created on : Jul 5, 2025, 10:59:46 AM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="eList" value="${requestScope.eList}"/>
<c:set var="message" value="${requestScope.message}"/>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin - Quản lý nhân viên</title>
    </head>
    <body>
        <c:choose>
            <c:when test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                <%@include file="sideBar.jsp" %>

                <div class="main-content">
                    <div class="content-header">
                        <h1><i class="fas fa-tachometer-alt"></i>Quản lí nhân sự</h1>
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


                    <div class="content">
                        <div class="message">

                        </div>

                        <!--================================= HIỂN THỊ NHÂN SỰ ====================================-->

                        <div class="show">

                            <c:if test="${not empty message}">
                                Thông báo: ${message}
                            </c:if>
                            <h3>Bảng thông tin nhân sự</h3>

                            <div class="container">
                                <c:choose>
                                    <c:when test="${not empty eList}">

                                        <div class="driver">
                                            <h4>Bảng Tài Xế</h4>
                                            <div class="table-container">
                                                <table border="1" cellspacing="0">
                                                    <thead>
                                                        <tr>
                                                            <td>ID Nhân Viên</td>
                                                            <td>Tên Nhân Viên</td>
                                                            <td>Trạng Thái</td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="e" items="${eList}">
                                                            <c:if test="${e.emp_role eq 'Tài xế'}">
                                                                <tr>
                                                                    <td>${e.emp_id}</td>
                                                                    <td>${e.emp_name}</td>
                                                                    <td>${e.status}</td>
                                                                </tr>
                                                            </c:if>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>   
                                        <div class="driver">
                                            <h4>Bảng Phụ Xe</h4>
                                            <div class="table-container">
                                                <table border="1" cellspacing="0">
                                                    <thead>
                                                        <tr>
                                                            <td>ID Nhân Viên</td>
                                                            <td>Tên Nhân Viên</td>
                                                            <td>Trạng Thái</td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="e" items="${eList}">
                                                            <c:if test="${e.emp_role eq 'Tiếp viên'}">
                                                                <tr>
                                                                    <td>${e.emp_id}</td>
                                                                    <td>${e.emp_name}</td>
                                                                    <td>${e.status}</td>
                                                                </tr>
                                                            </c:if>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>     
                                    </c:when>
                                    <c:otherwise>
                                        <p>Không có nhân sự nào trong danh sách!</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!--================================= TUYỂN DỤNG NHÂN SỰ ====================================-->

                        <div class="add">
                            <h3>Tuyển dụng nhân viên</h3>
                            <div class="form-container">
                                <form action="StaffController" method="post">
                                    <input type="hidden" name="action" value="addStaff">
                                    <input type="hidden" name="status" value="Nhàn rỗi">

                                    <div class="form-group">
                                        Vị trí cần tuyển dụng:
                                        <select name="emp_role" required>
                                            <option value="Tài xế">1. Tài Xế</option>
                                            <option value="Tiếp viên">2. Tiếp viên</option>
                                        </select>
                                    </div>

                                    <div class="form-group">
                                        Tên nhân viên:
                                        <input type="text" name="emp_name" required>
                                    </div>

                                    <div class="message">
                                        <c:if test="${not empty inputError}">
                                            ${inputError}
                                        </c:if>
                                    </div>

                                    <div class="form-group">
                                        <div class="message">
                                            <c:if test="${not empty addMsg}">
                                                ${addMsg}
                                            </c:if>
                                        </div>
                                        <input type="submit" value="Tuyển dụng">
                                    </div>
                                </form>
                            </div>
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
