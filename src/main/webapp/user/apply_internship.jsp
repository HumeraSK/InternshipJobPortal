<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User"%>
<%@ page import="dao.InternshipDAO"%>
<%@ page import="model.Internship"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }

    String sid = request.getParameter("internshipId");
    if(sid == null) {
        out.print("<p>Invalid internship.</p>");
        return;
    }
    int internshipId = Integer.parseInt(sid);
    InternshipDAO idao = new InternshipDAO();
    Internship internship = idao.getInternshipById(internshipId);
    if(internship == null) {
        out.print("<p>Internship not found.</p>");
        return;
    }
%>
<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<title>Apply - <%= internship.getTitle() %></title></head>
<body>
    <h2>Apply for: <%= internship.getTitle() %></h2>
    <p><strong>Company:</strong> <%= internship.getCompany() %></p>
    <p><strong>Location:</strong> <%= internship.getLocation() %></p>
    <p><strong>Stipend:</strong> <%= internship.getStipend() %></p>
    <p><strong>Duration:</strong> <%= internship.getDuration() %></p>
    <p><strong>Description:</strong><br/><%= internship.getDescription() %></p>

    <h3>Upload Resume</h3>
    <form action="<%=request.getContextPath()%>/applyInternship" method="post" enctype="multipart/form-data">
        <input type="hidden" name="internshipId" value="<%= internship.getId() %>">
        Resume (PDF only recommended): <input type="file" name="resume" accept=".pdf,.doc,.docx" required><br><br>
        <input type="submit" value="Apply">
    </form>

    <%
        String msg = (String) session.getAttribute("succMsg");
        if(msg != null){ out.print("<p style='color:green'>"+msg+"</p>"); session.removeAttribute("succMsg"); }
        String err = (String) session.getAttribute("errorMsg");
        if(err != null){ out.print("<p style='color:red'>"+err+"</p>"); session.removeAttribute("errorMsg"); }
    %>

    <p><a href="view_internships.jsp">Back to Internships</a></p>
</body>
</html>
