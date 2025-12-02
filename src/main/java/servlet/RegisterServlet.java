package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = "user";  // default role

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        UserDAO dao = new UserDAO();
        boolean f = dao.register(user);

        HttpSession session = request.getSession();
        if(f) {
            session.setAttribute("succMsg", "Registration Successful. Please login.");
            response.sendRedirect("login.jsp");
        } else {
            session.setAttribute("errorMsg", "Something went wrong! Try again.");
            response.sendRedirect("register.jsp");
        }
    }
}
