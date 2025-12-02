package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.InternshipDAO;
import model.User;

public class DeleteInternshipServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");
        if(user == null || !user.getRole().equals("admin")){
            response.sendRedirect("../login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));

        InternshipDAO dao = new InternshipDAO();
        boolean f = dao.deleteInternship(id); // You need this method in DAO

        if(f) session.setAttribute("succMsg", "Internship deleted successfully.");
        else session.setAttribute("errorMsg", "Something went wrong!");

        response.sendRedirect("internship_details.jsp");
    }
}

