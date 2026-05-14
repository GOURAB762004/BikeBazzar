<%-- 
    Document   : Signup
    Created on : 10 Oct, 2025, 8:21:37 PM
    Author     : Gourab
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Sign Up | BikeBazzar</title>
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
            background: #000;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* --- Header with logo --- */
        header {
            width: 100%;
            background: rgba(0,0,0,0.85);
            color: #fff;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 15px 50px;
        }

        header img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
        }

        header h2 {
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        /* --- Main content --- */
        .main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .content {
            width: 90%;
            max-width: 1200px;
            height: 500px;
            display: flex;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 0 25px rgba(0,0,0,0.4);
        }

        /* --- Form box --- */
        .form-box {
            width: 40%;
            background: #fff;
            border-radius: 20px 0 0 20px;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-box h1 {
            color: #b80000;
            text-align: center;
            font-size: 28px;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            font-size: 14px;
            margin-bottom: 6px;
            display: block;
        }

        input {
            width: 100%;
            background: #f3f3f3;
            border: none;
            border-radius: 30px;
            padding: 12px 15px;
            margin-bottom: 20px;
            outline: none;
            font-size: 14px;
        }

        button {
            width: 100%;
            background: #b80000;
            border: none;
            color: #fff;
            border-radius: 30px;
            padding: 12px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #990000;
        }

        .login-text {
            text-align: center;
            font-size: 13px;
            margin-top: 15px;
        }

        .login-text a {
            color: #b80000;
            text-decoration: none;
            font-weight: 600;
        }

        .image-box {
            width: 60%;
            background: url('./images/signupImg.jpg') no-repeat center center/cover;
        }

        @media (max-width: 768px) {
            .content {
                flex-direction: column;
                height: auto;
            }
            .form-box, .image-box {
                width: 100%;
                border-radius: 20px;
            }
            .image-box {
                height: 250px;
            }
        }
    </style>
</head>
<body>

    <!-- Header with logo -->
    <header>
        <img src="./images/logo.png" alt="BikeBazzar Logo">
        <h2>BIKE BAAZAR</h2>
    </header>

    <!-- Main Section -->
    <div class="main">
        <div class="content">
            <!-- Form Box -->
            <div class="form-box">
                <h1>Create Account</h1>
                <form action="SignupServlet" method="post">
                    <label>Full Name</label>
                    <input type="text" name="name" placeholder="Enter your full name" required>

                    <label>Email</label>
                    <input type="email" name="email" placeholder="Enter your email" required>

                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter your password" required>

                    <button type="submit">Sign Up</button>
                    <p class="login-text">Already registered? <a href="Login.jsp">Login</a></p>
                </form>
            </div>

            <!-- Right Image Box -->
            <div class="image-box"></div>
        </div>
    </div>

</body>
</html>
