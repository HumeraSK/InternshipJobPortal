package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.ApplicationDAO;
import model.User;

public class UpdateStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");
        if(user == null || !user.getRole().equals("admin")){
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int appId = Integer.parseInt(request.getParameter("appId"));
        String status = request.getParameter("status");

        ApplicationDAO dao = new ApplicationDAO();
        boolean f = dao.updateStatus(appId, status);

        if(f) session.setAttribute("succMsg", "Status updated successfully.");
        else session.setAttribute("errorMsg", "Something went wrong!");

        // Corrected redirect with context path
        response.sendRedirect(request.getContextPath() + "/admin/view_applications.jsp");
    }
}

