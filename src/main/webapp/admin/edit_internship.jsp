<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<meta charset="UTF-8">
<title>Edit Internship</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f2f2f2;
    padding: 40px;
}
.container {
    background: #fff;
    width: 500px;
    margin: auto;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 0 15px rgba(0,0,0,0.15);
}
h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #00796b;
}
label {
    font-weight: bold;
}
input[type="text"], textarea {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
    box-sizing: border-box;
}
button {
    width: 100%;
    background: #00796b;
    color: white;
    padding: 12px;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}
button:hover {
    background: #004d40;
}
p.success { color: green; text-align:center; font-weight:bold; }
p.error { color: red; text-align:center; font-weight:bold; }
</style>
</head>
<body>

<div class="container">
    <h2>Edit Internship</h2>

    <%-- Show messages --%>
    <%
        String succMsg = (String) session.getAttribute("succMsg");
        String errorMsg = (String) session.getAttribute("errorMsg");
        if(succMsg != null) { %>
            <p class="success"><%= succMsg %></p>
            <% session.removeAttribute("succMsg"); %>
    <% } %>
    <% if(errorMsg != null) { %>
        <p class="error"><%= errorMsg %></p>
        <% session.removeAttribute("errorMsg"); %>
    <% } %>

    <form action="${pageContext.request.contextPath}/admin/updateInternship" method="post">
        <input type="hidden" name="id" value="${editInternship.id}">

        <label>Internship Title:</label>
        <input type="text" name="title" value="${editInternship.title}" required>

        <label>Company:</label>
        <input type="text" name="company" value="${editInternship.company}" required>

        <label>Location:</label>
        <input type="text" name="location" value="${editInternship.location}" required>

        <label>Duration:</label>
        <input type="text" name="duration" value="${editInternship.duration}" required>

        <label>Stipend:</label>
        <input type="text" name="stipend" value="${editInternship.stipend}" required>

        <label>Description:</label>
        <textarea name="description" rows="4" required>${editInternship.description}</textarea>

        <button type="submit">Update Internship</button>
    </form>
</div>

</body>
</html>

