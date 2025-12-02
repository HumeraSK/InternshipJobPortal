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

@WebServlet("/admin/updateInternship")
public class EditInternshipServlet extends HttpServlet {

    // Show edit page
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");
        if (user == null || !user.getRole().equals("admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            session.setAttribute("errorMsg", "Invalid internship ID.");
            response.sendRedirect("admin_dashboard.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            InternshipDAO dao = new InternshipDAO();
            Internship internship = dao.getInternshipById(id);

            if (internship == null) {
                session.setAttribute("errorMsg", "Internship not found.");
                response.sendRedirect("admin_dashboard.jsp");
                return;
            }

            // Forward to JSP with the internship object
            request.setAttribute("editInternship", internship);
            request.getRequestDispatcher("/admin/edit_internship.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            session.setAttribute("errorMsg", "Invalid internship ID format.");
            response.sendRedirect("admin_dashboard.jsp");
        }
    }

    // Handle update
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");
        if (user == null || !user.getRole().equals("admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }

        try {
            String idStr = request.getParameter("id");
            if (idStr == null || idStr.isEmpty()) {
                session.setAttribute("errorMsg", "Invalid internship ID.");
                response.sendRedirect("admin_dashboard.jsp");
                return;
            }

            int id = Integer.parseInt(idStr);
            String title = request.getParameter("title");
            String company = request.getParameter("company");
            String location = request.getParameter("location");
            String stipend = request.getParameter("stipend");
            String duration = request.getParameter("duration");
            String description = request.getParameter("description");

            Internship internship = new Internship();
            internship.setId(id);
            internship.setTitle(title);
            internship.setCompany(company);
            internship.setLocation(location);
            internship.setStipend(stipend);
            internship.setDuration(duration);
            internship.setDescription(description);

            InternshipDAO dao = new InternshipDAO();
            boolean updated = dao.updateInternship(internship);

            if (updated) session.setAttribute("succMsg", "Internship updated successfully.");
            else session.setAttribute("errorMsg", "Failed to update internship. Check DB connection.");

        } catch (NumberFormatException e) {
            session.setAttribute("errorMsg", "Invalid internship ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Exception occurred: " + e.getMessage());
        }

        response.sendRedirect("admin/admin_dashboard.jsp"); // Redirect to list page
    }
}
