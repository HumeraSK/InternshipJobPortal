<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="model.User"%>
<%
    User user = (User) session.getAttribute("userobj");
    if(user == null || !user.getRole().equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <title>Add Internship</title>
</head>
<body>
    <div class="container internship-container">
        <h2>Add Internship</h2>
        <form action="<%=request.getContextPath()%>/addInternship" method="post">
            <input type="text" name="title" placeholder="Title" required>
            <input type="text" name="company" placeholder="Company" required>
            <input type="text" name="location" placeholder="Location" required>
            <input type="text" name="stipend" placeholder="Stipend" required>
            <input type="text" name="duration" placeholder="Duration" required>
            <textarea name="description" placeholder="Description" required></textarea>
            <input type="submit" value="Add Internship" class="btn">
        </form>

        <%
            String msg = (String) session.getAttribute("succMsg");
            if(msg != null){
                out.print("<p class='success'>"+msg+"</p>");
                session.removeAttribute("succMsg");
            }
            String err = (String) session.getAttribute("errorMsg");
            if(err != null){
                out.print("<p class='error'>"+err+"</p>");
                session.removeAttribute("errorMsg");
            }
        %>
    </div>
</body>
</html>
