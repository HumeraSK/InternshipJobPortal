package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        HttpSession session = request.getSession();
        if(user != null) {
            session.setAttribute("userobj", user);
            if(user.getRole().equals("admin")) {
                response.sendRedirect("admin/admin_dashboard.jsp");
            } else {
                response.sendRedirect("user/ user_dashboard.jsp");
            }
        } else {
            session.setAttribute("errorMsg", "Invalid email or password");
            response.sendRedirect("login.jsp");
        }
    }
}
