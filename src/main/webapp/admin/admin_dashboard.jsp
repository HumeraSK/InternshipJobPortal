<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="model.User"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null || !user.getRole().equals("admin")){
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <title>Admin Dashboard</title>
</head>
<body>
    <div class="dashboard-container">
        <h2>Welcome, <%=user.getName()%></h2>
        <div class="dashboard-buttons">
            <a href="<%=request.getContextPath()%>/admin/view_internships.jsp" class="btn">Manage Internships</a>
            <a href="<%=request.getContextPath()%>/admin/add_internship.jsp" class="btn btn-secondary">Add Internship</a>
            <a href="<%=request.getContextPath()%>/admin/view_applications.jsp" class="btn btn-secondary">View Applications</a>
            <a href="<%=request.getContextPath()%>/LogoutServlet" class="btn btn-danger">Logout</a>
        </div>
    </div>
</body>
</html>
