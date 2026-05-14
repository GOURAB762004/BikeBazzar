<%-- 
    Document   : HomePage
    Created on : 10 Oct, 2025, 8:06:18 PM
    Author     : Gourab
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>BikeBazzar | Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body, html {
            height: 100%;
            font-family: 'Poppins', sans-serif;
        }

        /* Background section */
        .background {
            background: url('./images/welcome.jpg') 
                        no-repeat center center/cover;
            height: 100vh;
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: #fff;
        }

        /* Overlay for contrast */
        .background::before {
            content: "";
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
            z-index: 1;
        }

        /* Main content */
        .content {
            position: relative;
            z-index: 2;
        }

        .content h1 {
            font-size: 3.5rem;
            font-weight: 700;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.7);
        }

        .content p {
            font-size: 1.3rem;
            margin: 15px 0 40px;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.7);
        }

        /* Buttons */
        .btn-custom {
            border-radius: 50px;
            margin-left: 2rem;
            padding: 12px 35px;
            font-size: 1.1rem;
            font-weight: 600;
            text-transform: uppercase;
            transition: all 0.3s ease;
        }

        .btn-login {
            background-color: #fff;
            color: #d90429;
            border: none;
        }

        .btn-login:hover {
            background-color: #d90429;
            color: #fff;
        }

        .btn-signup {
            background-color:  #fff;
            border:  none;
            color: #d90429;
        }

        .btn-signup:hover {
            background-color: #d90429;
            color: #fff;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .content h1 {
                font-size: 2.5rem;
            }
            .content p {
                font-size: 1.1rem;
            }
        }
    </style>
</head>

<body>
    <div class="background">
        <div class="content">
            <h1>Welcome to BikeBazzar</h1>
            <p>Explore bikes, compare models, and find your perfect ride!</p>
            <div>
                <a href="Login.jsp" class="btn btn-custom btn-login">Login</a>
                <a href="Signup.jsp" class="btn btn-custom btn-signup">Sign Up</a>
                <a href="adminLogin.jsp" class="btn btn-custom btn-signup">Admin Login</a>
            </div>
        </div>
    </div>
</body>
</html>
