<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.InternshipDAO"%>
<%@ page import="model.Internship"%>
<%@ page import="model.User"%>
<%@ page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }

    InternshipDAO dao = new InternshipDAO();
    List<Internship> list = dao.getAllInternships();
%>
<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<title>Available Internships</title></head>
<body>
    <h2>Available Internships</h2>

    <%
        String msg = (String) session.getAttribute("succMsg");
        if(msg != null){
            out.print("<p style='color:green'>"+msg+"</p>");
            session.removeAttribute("succMsg");
        }
        String err = (String) session.getAttribute("errorMsg");
        if(err != null){
            out.print("<p style='color:red'>"+err+"</p>");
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
            <th>Action</th>
        </tr>

        <%
            for(Internship i : list){
        %>
        <tr>
            <td><%=i.getTitle()%></td>
            <td><%=i.getCompany()%></td>
            <td><%=i.getLocation()%></td>
            <td><%=i.getStipend()%></td>
            <td><%=i.getDuration()%></td>
            <td>
                <%
                    if(user.getRole().equals("admin")) {
                %>
                    <a href="edit_internship.jsp?id=<%=i.getId()%>">Edit</a> | 
                    <a href="<%=request.getContextPath()%>/deleteInternship?id=<%=i.getId()%>" 
                       onclick="return confirm('Are you sure you want to delete this internship?');">
                       Delete
                    </a>
                <%
                    } else {
                %>
                    <form action="<%=request.getContextPath()%>/applyInternship" 
                          method="post" enctype="multipart/form-data">
                        <input type="hidden" name="internshipId" value="<%=i.getId()%>">
                        Resume: <input type="file" name="resume" required>
                        <input type="submit" value="Apply">
                    </form>
                <%
                    }
                %>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>

