<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.InternshipDAO"%>
<%@ page import="model.Internship"%>
<%@ page import="model.User"%>
<%@ page import="java.util.List"%>

<%
    User user = (User) session.getAttribute("userobj");
    if (user == null || !user.getRole().equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    InternshipDAO dao = new InternshipDAO();
    List<Internship> list = dao.getAllInternships();
%>

<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <title>Manage Internships</title>
</head>
<body>

<h2>All Internships</h2>

<%
    String msg = (String) session.getAttribute("succMsg");
    if (msg != null) {
        out.print("<p style='color:green'>" + msg + "</p>");
        session.removeAttribute("succMsg");
    }
    String err = (String) session.getAttribute("errorMsg");
    if (err != null) {
        out.print("<p style='color:red'>" + err + "</p>");
        session.removeAttribute("errorMsg");
    }
%>

<table border="1">
    <tr>
        <th>Title</th>
        <th>Company</th>
        <th>Location</th>
        <th>Stipend</th>
        <th>Duration</th>
        <th>Description</th>
        <th>Action</th>
    </tr>

    <% for (Internship i : list) { %>
        <tr>
            <td><%= i.getTitle() %></td>
            <td><%= i.getCompany() %></td>
            <td><%= i.getLocation() %></td>
            <td><%= i.getStipend() %></td>
            <td><%= i.getDuration() %></td>
            <td><%= i.getDescription() %></td>
            
            <td style="display:flex; gap:5px;">
    <form action="edit_internship.jsp" method="get">
        <input type="hidden" name="id" value="<%= i.getId() %>">
        <input type="submit" value="Edit" class="btn btn-primary">
    </form>
    <form action="<%= request.getContextPath() %>/deleteInternship" method="post" onsubmit="return confirm('Are you sure?')">
        <input type="hidden" name="id" value="<%= i.getId() %>">
        <input type="submit" value="Delete" class="btn btn-danger">
    </form>
</td>
            
        </tr>
    <% } %>
</table>


</body>
</html>
