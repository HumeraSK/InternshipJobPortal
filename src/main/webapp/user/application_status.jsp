<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.ApplicationDAO"%>
<%@ page import="model.Application"%>
<%@ page import="model.User"%>
<%@ page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }

    ApplicationDAO dao = new ApplicationDAO();
    List<Application> apps = dao.getApplicationsByUser(user.getId());
%>
<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<title>My Applications</title></head>
<body>
    <h2>My Applications</h2>
    <table border="1">
        <tr>
            <th>Internship ID</th>
            <th>Resume</th>
            <th>Status</th>
            <th>Applied On</th>
        </tr>
        <%
            for(Application a : apps){
        %>
        <tr>
            <td><%=a.getInternshipId()%></td>
            <td>
                <a href="<%=request.getContextPath()%>/assets/uploads/<%=a.getResumePath()%>" target="_blank">
                    Download
                </a>
            </td>
            <td><%=a.getStatus()%></td>
            <td><%=a.getAppliedOn()%></td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>


