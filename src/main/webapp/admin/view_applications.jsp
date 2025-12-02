<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.ApplicationDAO"%>
<%@ page import="model.Application"%>
<%@ page import="model.User"%>
<%@ page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null || !user.getRole().equals("admin")){
        response.sendRedirect("../login.jsp");
        return;
    }

    ApplicationDAO dao = new ApplicationDAO();
    List<Application> apps = dao.getAllApplications();
%>
<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<title>All Applications</title>
</head>
<body>
<div class="container internship-container">
    <h2>All Applications</h2>

    <table class="applications-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>User ID</th>
                <th>Internship ID</th>
                <th>Resume</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            for(Application a : apps){
        %>
            <tr>
                <td><%=a.getId()%></td>
                <td><%=a.getUserId()%></td>
                <td><%=a.getInternshipId()%></td>
                <td>
                    <a href="<%=request.getContextPath()%>/assets/uploads/<%=a.getResumePath()%>" target="_blank" class="btn btn-secondary">
                        Download
                    </a>
                </td>
                <td class="status <%=a.getStatus().toLowerCase()%>"><%=a.getStatus()%></td>
                <td>
                    <form action="<%=request.getContextPath()%>/updateStatus" method="post" class="status-form">
                        <input type="hidden" name="appId" value="<%=a.getId()%>">
                        <select name="status">
                            <option value="Pending" <%= a.getStatus().equals("Pending")?"selected":"" %>>Pending</option>
                            <option value="Approved" <%= a.getStatus().equals("Approved")?"selected":"" %>>Approved</option>
                            <option value="Rejected" <%= a.getStatus().equals("Rejected")?"selected":"" %>>Rejected</option>
                        </select>
                        <input type="submit" value="Update" class="btn btn">
                    </form>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
