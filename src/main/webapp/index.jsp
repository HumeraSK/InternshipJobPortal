<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<html>
<head>
    <title>Internship Job Portal</title>
    <style>
        /* ===== General Page Setup ===== */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f9;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* ===== Landing Page Center Box ===== */
        .center-container {
            width: 400px;
            margin: 120px auto;
            padding: 40px 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
        }

        .center-container h1 {
            color: #00796b;
            font-size: 32px;
            margin-bottom: 30px;
        }

        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            border-radius: 5px;
            background-color: #00796b;
            color: white;
            font-weight: bold;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #004d40;
        }

        .btn-secondary {
            background-color: #009688;
        }

        .btn-secondary:hover {
            background-color: #004d40;
        }

        /* ===== Responsive ===== */
        @media (max-width: 768px) {
            .center-container {
                width: 90%;
                margin: 50px auto;
                padding: 30px;
            }

            .center-container h1 {
                font-size: 26px;
            }
        }
    </style>
</head>
<body>
    <div class="center-container">
        <h1>Welcome to Internship Job Portal</h1>
        <div class="button-group">
            <a href="login.jsp" class="btn">Login</a>
            <a href="register.jsp" class="btn btn-secondary">Register</a>
        </div>
    </div>
</body>
</html>
