<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Login</title>
    <style>
        /* ===== General Page Setup ===== */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f9;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* ===== Centered Container ===== */
        .login-container {
            width: 400px;
            margin: 100px auto;
            padding: 40px 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
        }

        /* ===== Heading ===== */
        .login-container h2 {
            color: #00796b;
            font-size: 28px;
            margin-bottom: 25px;
        }

        /* ===== Form Inputs ===== */
        .login-container form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .login-container input[type="email"],
        .login-container input[type="password"] {
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
        }

        /* ===== Submit Button ===== */
        .login-container input[type="submit"] {
            padding: 12px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            background-color: #00796b;
            color: white;
            transition: 0.3s;
        }

        .login-container input[type="submit"]:hover {
            background-color: #004d40;
        }

        /* ===== Error Messages ===== */
        p.error {
            color: red;
            font-weight: bold;
            margin-top: 10px;
        }

        /* ===== Register Link ===== */
        .register-link {
            margin-top: 20px;
        }

        .register-link a {
            color: #00796b;
            text-decoration: none;
            font-weight: bold;
        }

        .register-link a:hover {
            color: #004d40;
        }

        /* ===== Responsive ===== */
        @media (max-width: 768px) {
            .login-container {
                width: 90%;
                margin: 50px auto;
                padding: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>
        <form action="login" method="post">
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Login">
        </form>

        <%
            String err = (String) session.getAttribute("errorMsg");
            if(err != null) {
                out.print("<p class='error'>"+err+"</p>");
                session.removeAttribute("errorMsg");
            }
        %>

        <p class="register-link">Don't have an account? <a href="register.jsp">Register here</a></p>
    </div>
</body>
</html>

