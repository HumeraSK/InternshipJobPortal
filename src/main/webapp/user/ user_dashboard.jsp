<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="model.User"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <title>User Dashboard</title>
</head>
<body>
    <div class="dashboard-container">
        <h2>Welcome, <%=user.getName()%></h2>
        <div class="dashboard-buttons">
            <a href="<%=request.getContextPath()%>/user/view_internships.jsp" class="btn">View Internships</a>
            <a href="<%=request.getContextPath()%>/user/application_status.jsp" class="btn btn-secondary">My Applications</a>
            <a href="<%=request.getContextPath()%>/LogoutServlet" class="btn btn-danger">Logout</a>
        </div>
    </div>
</body>
</html>
