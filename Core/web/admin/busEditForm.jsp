<%-- 
    Document   : busEditForm
    Created on : Jun 29, 2025, 6:20:51 PM
    Author     : Tung Nguyen
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="editingBus" value="${requestScope.bus}"/>
<c:set var="message" value="${requestScope.message}"/>

<!DOCTYPE html>
<html>
    <head>
        <title>Admin - Chỉnh sửa trạng thái xe</title>
    </head>
    <body>
        <h2>Chỉnh sửa trạng thái phương tiện</h2>
        <form action="BusController" method="post">
            <input type="hidden" name="action" value="updateStatus" />
            <input type="hidden" name="license_plate" value="${editingBus.license_plate}" />

            Biển số: <strong>${editingBus.license_plate}</strong><br>
            Tên xe: ${editingBus.bus_name}<br>
            Loại xe: ${editingBus.bus_type}<br>
            Số chỗ: ${editingBus.total_seats}<br>
            Trạng thái hiện tại: <strong>${editingBus.status}</strong><br>

            <label for="status">Trạng thái mới:</label>
            <select name="status">
                <option value="Sẵn sàng" ${editingBus.status eq 'Sẵn sàng' ? 'selected' : ''}>Sẵn sàng</option>
                <option value="Bận" ${editingBus.status eq 'Bận' ? 'selected' : ''}>Bận</option>
                <option value="Bảo trì" ${editingBus.status eq 'Bảo trì' ? 'selected' : ''}>Bảo trì</option>
            </select><br/><br/>

            <input type="submit" value="Cập nhật trạng thái" />
            <div class="message">
                ${message}
            </div>
            <a href="BusController?action=showBus">Quay lại</a>
        </form>

        <p style="color:red;">${edit_message}</p>
    </body>
</html>

