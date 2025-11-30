
package controller;

import dao.UserDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.UserDTO;
import utils.AuthUtils;

/**
 *
 * @author Tung Tung
 */
@WebServlet(name = "UserController", urlPatterns = {"/UserController"})
public class UserController extends HttpServlet {

    private static final String LOGIN_URL = "login.jsp";
    private static final String WELCOME_URL = "welcome.jsp";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String url = LOGIN_URL;
        try {
            String getAction = request.getParameter("action");
            if ("login".equals(getAction)) {
                url = handleLogin(request, response);
            } else if ("logout".equals(getAction)) {
                url = handleLogout(request, response);
            } else if ("register".equals(getAction)) {
                url = handleRegister(request, response);
            } else if ("updateProfile".equals(getAction)) {
                url = handleUpdateProfile(request, response);
            } else if ("changePassword".equals(getAction)) {
                url = handleChangePassword(request, response);
            }
        } catch (Exception e) {
            System.out.println("Invalid action: " + e.getMessage());
            e.printStackTrace();
        } finally {
            if (url != null) {
                request.getRequestDispatcher(url).forward(request, response);
            }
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

    private String handleLogin(HttpServletRequest request, HttpServletResponse response) {
        String url = LOGIN_URL;
        HttpSession session = request.getSession();

        String phone = request.getParameter("uPN");
        String password = request.getParameter("uPW");

        UserDAO targetUser = new UserDAO();
        if (targetUser.login(phone, password)) {
            url = "Home.jsp";
            // lấy user ra để hiên thị trong welcome.jsp
            UserDTO user = targetUser.getUserByPhone(phone);
            session.setAttribute("user", user);
        } else {
            url = LOGIN_URL;
            request.setAttribute("cantLogin", "Số điện thoại hoặc Mật khẩu không hợp lệ !");
        }
        return url;
    }

    private String handleLogout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false); // false để không tạo mới nếu không có
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("Home.jsp"); // <-- chuyển về trang home.jsp
        return null; // Vì đã redirect rồi
    }

    private String handleRegister(HttpServletRequest request, HttpServletResponse response) {

        String name = request.getParameter("uNA");
        String phone = request.getParameter("uPN");
        String password = request.getParameter("uPW");
        String email = request.getParameter("uEM");
        
        String message = null;
        String name_err = null;
        String phone_err = null;
        String password_err = null;
        String email_err = null;
        String emailPattern = "^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$";
        String phonePattern = "^[0-9]{10}$";
        
        UserDAO udao = new UserDAO();
        
        if (name == null || name.trim().isEmpty()) {
            name_err = "Vui lòng nhập đủ họ tên !";
        }
        if(phone == null || !phone.matches(phonePattern) || phone.trim().isEmpty() || udao.isUserExist(phone)){
            phone_err = "Nhập lại số điện thoại khác có đủ 10 con số !";
        }
        if(password == null || password.trim().isEmpty()){
            password_err = "Vui lòn nhập mật khẩu !";
        }  
        if(email == null || !email.matches(emailPattern) || email.trim().isEmpty()){
            email_err = "Vui lòng nhập email có chứa \"@\"";
        }

        
        String id = udao.autoGenerateUserId();
        
        UserDTO newUser = new UserDTO(id, name, email, password, "user", phone);
        if(udao.create(newUser)){
            message = "Đăng ký thành công, hãy đăng nhập !";
        }else{
            message = "Đăng ký thất bại, vui lòng kiểm tra lại !";
        }
        
        request.setAttribute("user", newUser);
        request.setAttribute("phone_err", phone_err);
        request.setAttribute("name_err", name_err);
        request.setAttribute("password_err", password_err);
        request.setAttribute("email", email_err);
        request.setAttribute("message", message);
        
        return "register.jsp";
    }

    private String handleUpdateProfile(HttpServletRequest request, HttpServletResponse response) {
        String UserId= request.getParameter("");
        UserDAO udao = new UserDAO();
        if(AuthUtils.isUser(request)){
            UserDTO user= udao.getUserByID(UserId);
            if(user !=null){
                request.setAttribute("user", user);
                request.setAttribute("isUpdate", true);
                
            }
        }
        return "register.jsp";
    }

    private String handleChangePassword(HttpServletRequest request, HttpServletResponse response) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

}
