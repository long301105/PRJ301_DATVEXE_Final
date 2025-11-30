/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.BusDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import model.BusDTO;
import utils.AuthUtils;

/**
 *
 * @author Tung Nguyen
 */
@WebServlet(name = "BusController", urlPatterns = {"/BusController"})
public class BusController extends HttpServlet {

    private static final String BUS_FORM = "/admin/busForm.jsp";
    private static final String BUS_EDIT_FORM = "/admin/busEditForm.jsp";
    private static final String WELCOME_PAGE = "/Home.jsp";
    private static final String LOGIN_PAGE = "/login.jsp";
    BusDAO bdao = new BusDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String url = BUS_FORM;
        String getAction = request.getParameter("action");
        try {
            if (getAction == null || "showBus".equals(getAction) || "busManage".equals(getAction)) {
                url = handleBusShowing(request, response);
            } else if ("addBus".equals(getAction)) {
                url = handleBusAdding(request, response);
            } else if ("searchBus".equals(getAction)) {
                url = handleBusSearching(request, response);
            } else if ("updateStatus".equals(getAction)) {
                url = handleStatusUpdating(request, response);
            }
        } catch (Exception e) {
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

    private String handleBusShowing(HttpServletRequest request, HttpServletResponse response) {
        String url = BUS_FORM;
        if (!AuthUtils.isLoggedIn(request)) {
            url = LOGIN_PAGE;
        }
        if (!AuthUtils.isAdmin(request)) {
            url = WELCOME_PAGE;
        }
        List<BusDTO> busList = new ArrayList<>();
        try {
            busList = bdao.getAllBus();
            boolean isSuccess = busList != null;
            if (isSuccess) {
                request.setAttribute("showMessage", "Thông tin phương tiện tải lên hoàn tất!");
                request.setAttribute("bList", busList);
            } else {
                request.setAttribute("showMessage", "Thông tin phương tiện tải lên thất bại!");
            }
        } catch (Exception e) {
        }

        return url;
    }

    private String handleBusSearching(HttpServletRequest request, HttpServletResponse response) {
        String url = BUS_FORM;
        if (!AuthUtils.isLoggedIn(request)) {
            url = LOGIN_PAGE;
        }
        if (!AuthUtils.isAdmin(request)) {
            url = WELCOME_PAGE;
        }

        String bus_name = request.getParameter("bus_name");
        String bus_status = request.getParameter("bus_status");
        String name_err = null;
        String status_err = null;
        String message = null;

        String[] bus_name_list = {"Thaco Mobihome TB120SL 2025", "Thaco Mobihome TB120SL 2023", "Thaco Cruizer TB120S 2025", "Thaco Cruizer TB87S 2025",
            "Hyundai Universe EX12.5", "Kia GranBird Silkroad", "KimLong 99 G24"};
        String[] status_list = {"Sẵn sàng", "Bận", "Bảo trì"};

        boolean hasSelectName = bus_name != null && !bus_name.isEmpty();
        boolean hasSelectStatus = bus_status != null && !bus_status.isEmpty();

        if (hasSelectName) {
            boolean validName = false;
            for (String name : bus_name_list) {
                if (bus_name.equalsIgnoreCase(name)) {
                    validName = true;
                    break;
                }
            }
            if (!validName) {
                name_err = "Vui lòng chọn đúng tên xe trong danh sách!";
            }
        }

        if (!hasSelectStatus) {
            status_err = "Vui lòng chọn trạng thái xe!";
        } else {
            boolean validStatus = false;
            for (String status : status_list) {
                if (bus_status.equalsIgnoreCase(status)) {
                    validStatus = true;
                    break;
                }
            }
            if (!validStatus) {
                status_err = "Vui lòng chọn đúng trạng thái xe trong danh sách!";
            }
        }

        List<BusDTO> busList = new ArrayList<>();
        try {
            if (name_err != null || status_err != null) {
                message = "Tìm xe thất bại. Vui lòng kiểm tra lại tên và trạng thái xe!";
            } else if (hasSelectName && hasSelectStatus) {
                busList = bdao.getBusByNameNStatus(bus_name, bus_status);
            } else if (hasSelectStatus) {
                busList = bdao.getBusByStatus(bus_status);
            }

            if (busList != null) {
                request.setAttribute("bList", busList);
            } else {
                message = "Không tìm thấy xe phù hợp!";
            }
        } catch (Exception e) {

        }

        request.setAttribute("message", message);
        request.setAttribute("bus_name", bus_name);
        request.setAttribute("bus_status", bus_status);
        request.setAttribute("name_err", name_err);
        request.setAttribute("status_err", status_err);

        return url;
    }

    private String handleBusAdding(HttpServletRequest request, HttpServletResponse response) {
        String url = BUS_FORM;
        if (!AuthUtils.isLoggedIn(request)) {
            url = LOGIN_PAGE;
        }
        if (!AuthUtils.isAdmin(request)) {
            url = WELCOME_PAGE;
        }
        String add_bus_name = request.getParameter("add_bus_name");
        String license_plate = request.getParameter("license_plate");
        String bus_type = request.getParameter("bus_type");
        String total_seats = request.getParameter("total_seats");
        String add_status = request.getParameter("add_bus_status");

        String addName_err = null;
        String license_err = null;
        String type_err = null;
        String seat_err = null;
        String add_message = null;
        String addStatus_err = null;

        if (add_bus_name == null || add_bus_name.trim().isEmpty()) {
            addName_err = "Vui lòng chọn tên xe!";
        }

        if (license_plate == null || license_plate.trim().isEmpty()) {
            license_err = "Vui lòng nhập chính xác biển kiểm soát!";
        } else {
            try {
                if (bdao.getBusByPlate(license_plate) != null) {
                    license_err = "Biển kiểm soát này đã được sử dụng!";
                }
            } catch (Exception e) {
            }
        }

        if (bus_type == null || bus_type.trim().isEmpty()) {
            type_err = "Không có dữ liệu loại xe!";
        }

        int seat_value = 0;
        if (total_seats == null || total_seats.trim().isEmpty()) {
            seat_err = "Không có dữ liệu số lượng chỗ!";
        } else {
            try {
                seat_value = Integer.parseInt(total_seats);
            } catch (NumberFormatException e) {
                System.out.println("Error casting total_seats: " + e.getMessage());
            }
        }

        if (add_status == null || add_status.trim().isEmpty()) {
            addStatus_err = "Không có dữ liệu trạng thái xe!";
        }

        BusDTO bus = new BusDTO(license_plate, add_bus_name, bus_type, seat_value, add_status);
        if (addName_err != null || license_err != null || type_err != null || seat_err != null || addStatus_err != null) {
            add_message = "Thêm xe thất bại. Vui lòng kiêm tra lại!";
        } else {
            boolean isAdded = bdao.addBus(bus);

            if (isAdded) {
                add_message = "Thêm xe mới thành công!";
            } else {
                add_message = "Thêm xe mới thất bại, hãy kiểm tra lại!";
            }
        }
        request.setAttribute("add_bus_name", add_bus_name);
        request.setAttribute("add_status", add_status);
        request.setAttribute("addName_err", addName_err);
        request.setAttribute("addStatus_err", addStatus_err);
        request.setAttribute("license_err", license_err);
        request.setAttribute("type_err", type_err);
        request.setAttribute("seat_err", seat_err);
        request.setAttribute("add_message", add_message);

        return handleBusShowing(request, response);
    }

private String handleStatusUpdating(HttpServletRequest request, HttpServletResponse response) {
    String url = BUS_FORM;

    // Kiểm tra login và quyền admin
    if (!AuthUtils.isLoggedIn(request)) {
        return LOGIN_PAGE;
    }
    if (!AuthUtils.isAdmin(request)) {
        return WELCOME_PAGE;
    }

    // Lấy thông tin từ form
    String plate = request.getParameter("license_plate");
    String new_status = request.getParameter("new_status");

    // Validate input
    if (plate == null || plate.trim().isEmpty()) {
        request.setAttribute("license_err", "Thiếu biển kiểm soát!");
        return url;
    }
    if (new_status == null || new_status.trim().isEmpty()) {
        request.setAttribute("statusUpdate_err", "Vui lòng chọn trạng thái!");
        return url;
    }

    // Cập nhật trạng thái
    try {
        boolean result = bdao.updateStatusByPlate(plate, new_status);
        if (result) {
            request.setAttribute("update_message", "Cập nhật trạng thái thành công!");
        } else {
            request.setAttribute("update_message", "Cập nhật thất bại!");
        }
    } catch (Exception e) {
        request.setAttribute("update_message", "Lỗi khi cập nhật trạng thái!");
    }

    // Gửi lại dữ liệu để hiển thị trang busForm.jsp
    request.setAttribute("updatingBusLicense", plate);
    request.setAttribute("isUpdating", true);

    // Lấy danh sách xe mới nhất để hiển thị lại
    try {
        List<BusDTO> busList = bdao.getAllBus();
        if (busList != null) {
            request.setAttribute("bList", busList);
            request.setAttribute("showMessage", "Thông tin phương tiện tải lên hoàn tất!");
        } else {
            request.setAttribute("showMessage", "Không tìm thấy danh sách phương tiện!");
        }
    } catch (Exception e) {
        request.setAttribute("showMessage", "Lỗi khi tải danh sách xe!");
    }

    return url;  // Trả về BUS_FORM trực tiếp thay vì gọi handleBusShowing
}


}
