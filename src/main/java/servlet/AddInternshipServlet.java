package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.InternshipDAO;
import model.Internship;
import model.User;

@WebServlet("/addInternship")
public class AddInternshipServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");

        if (user == null || !user.getRole().equals("admin")) {
            session.setAttribute("errorMsg", "Admin not logged in!");
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            String title = request.getParameter("title");
            String company = request.getParameter("company");
            String location = request.getParameter("location");
            String stipend = request.getParameter("stipend");
            String duration = request.getParameter("duration");
            String description = request.getParameter("description");

            Internship internship = new Internship();
            internship.setTitle(title);
            internship.setCompany(company);
            internship.setLocation(location);
            internship.setStipend(stipend);
            internship.setDuration(duration);
            internship.setDescription(description);
            internship.setCreatedBy(user.getId());

            InternshipDAO dao = new InternshipDAO();
            boolean added = dao.addInternship(internship);

            if (added) {
                session.setAttribute("succMsg", "Internship added successfully.");
            } else {
                session.setAttribute("errorMsg", "Failed to add internship. Check DB connection and table.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Exception occurred: " + e.getMessage());
        }

        response.sendRedirect("admin/add_internship.jsp");
    }
}

