<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Register</title>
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
        .register-container {
            width: 400px;
            margin: 80px auto;
            padding: 40px 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
        }

        /* ===== Heading ===== */
        .register-container h2 {
            color: #00796b;
            font-size: 28px;
            margin-bottom: 25px;
        }

        /* ===== Form Inputs ===== */
        .register-container form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .register-container input[type="text"],
        .register-container input[type="email"],
        .register-container input[type="password"] {
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
        }

        /* ===== Submit Button ===== */
        .register-container input[type="submit"] {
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

        .register-container input[type="submit"]:hover {
            background-color: #004d40;
        }

        /* ===== Messages ===== */
        p.success {
            color: green;
            font-weight: bold;
            margin-top: 10px;
        }

        p.error {
            color: red;
            font-weight: bold;
            margin-top: 10px;
        }

        /* ===== Login Link ===== */
        .login-link {
            margin-top: 20px;
        }

        .login-link a {
            color: #00796b;
            text-decoration: none;
            font-weight: bold;
        }

        .login-link a:hover {
            color: #004d40;
        }

        /* ===== Responsive ===== */
        @media (max-width: 768px) {
            .register-container {
                width: 90%;
                margin: 50px auto;
                padding: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>
        <form action="register" method="post">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Register">
        </form>

        <%
            String msg = (String) session.getAttribute("succMsg");
            if(msg != null) {
                out.print("<p class='success'>"+msg+"</p>");
                session.removeAttribute("succMsg");
            }
            String err = (String) session.getAttribute("errorMsg");
            if(err != null) {
                out.print("<p class='error'>"+err+"</p>");
                session.removeAttribute("errorMsg");
            }
        %>

        <p class="login-link">Already registered? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
