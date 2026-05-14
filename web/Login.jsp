<%-- 
    Document   : Login
    Created on : 10 Oct, 2025, 8:21:06 PM
    Author     : Gourab
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | BikeBazzar</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: url('./images/loginImg.jpg') no-repeat center center/cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        /* Overlay for readability */
        body::before {
            content: "";
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(0, 0, 0, 0.55);
            z-index: 1;
        }

        .brand {
            position: absolute;
            top: 30px;
            left: 40px;
            display: flex;
            align-items: center;
            gap: 10px;
            z-index: 2;
        }

        .brand img {
            width: 55px;
            height: 55px;
            border-radius: 50%;
            background: #fff;
        }

        .brand h2 {
            color: #fff;
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .login-container {
            margin-left: 600px;
            position: relative;
            z-index: 2;
            background: rgba(255, 255, 255, 0.97);
            width: 100%;
            max-width: 400px;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            text-align: center;
        }

        .login-container h1 {
            color: #b80000;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 25px;
        }

        .form-group {
            text-align: left;
            margin-bottom: 20px;
        }

        .form-group label {
            font-size: 14px;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }

        .form-control {
            border-radius: 25px;
            border: none;
            background: #f0f0f0;
            padding: 12px;
            font-size: 14px;
            transition: 0.3s;
        }

        .form-control:focus {
            background: #e8e8e8;
            box-shadow: 0 0 5px rgba(184, 0, 0, 0.3);
        }

        .btn-login {
            width: 100%;
            background: #b80000;
            color: #fff;
            border: none;
            padding: 12px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-login:hover {
            background: #990000;
        }

        .signup-text {
            margin-top: 15px;
            font-size: 14px;
            color: #333;
        }

        .signup-text a {
            color: #b80000;
            text-decoration: none;
            font-weight: 600;
        }

        .signup-text a:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .login-container {
                width: 90%;
                padding: 30px 20px;
            }
            .brand {
                top: 20px;
                left: 20px;
            }
        }
    </style>
</head>

<body>
    <!-- Brand Section -->
    <div class="brand">
        <img src="./images/logo.png" alt="BikeBazzar Logo">
        <h2>BIKE BAAZAR</h2>
    </div>

    <!-- Login Form -->
    <div class="login-container">
        <h1>Login</h1>
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn-login">Login</button>
            <p class="signup-text mt-3">Don’t have an account? <a href="Signup.jsp">Sign up</a></p>
        </form>
    </div>
</body>
</html>
