package servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import dao.ApplicationDAO;
import model.Application;
import model.User;

@MultipartConfig
public class ApplyInternshipServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userobj");
        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }

        int internshipId = Integer.parseInt(request.getParameter("internshipId"));
        Part filePart = request.getPart("resume");
        String fileName = filePart.getSubmittedFileName();

        // Create uploads folder if it doesn't exist
        String uploadPath = getServletContext().getRealPath("") + File.separator + "assets" + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if(!uploadDir.exists()) uploadDir.mkdirs();

        // Save file
        File file = new File(uploadDir, fileName);
        try (InputStream is = filePart.getInputStream()) {
            Files.copy(is, file.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        }

        // Save application in DB
        Application app = new Application();
        app.setUserId(user.getId());
        app.setInternshipId(internshipId);
        app.setResumePath(fileName); // only filename
        ApplicationDAO dao = new ApplicationDAO();
        boolean f = dao.apply(app);

        if(f) session.setAttribute("succMsg", "Applied successfully!");
        else session.setAttribute("errorMsg", "Something went wrong!");

        response.sendRedirect(request.getContextPath() + "/user/view_internships.jsp");

    }
}

