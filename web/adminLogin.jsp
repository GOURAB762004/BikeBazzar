<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login | BikeBazzar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #1f1c2c, #928dab);
            color: #fff;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-box {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(12px);
            border-radius: 15px;
            padding: 40px;
            width: 380px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.4);
        }
        input {
            background: rgba(255,255,255,0.15);
            color: white;
        }
        input::placeholder {
            color: rgba(255,255,255,0.6);
        }
        .btn-custom {
            background: linear-gradient(45deg, #00c6ff, #0072ff);
            color: white;
            border-radius: 30px;
            padding: 10px 25px;
            font-weight: 600;
            width: 100%;
        }
    </style>
</head>
<body>

<div class="login-box">
    <h3 class="text-center mb-4">Admin Login</h3>

    <form action="AdminLoginServlet" method="post">
        <div class="mb-3">
            <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
        </div>
        <div class="mb-3">
            <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
        </div>
        <button type="submit" class="btn btn-custom">Login</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
        <p class="text-danger text-center mt-3"><%= request.getAttribute("error") %></p>
    <% } %>
</div>

</body>
</html>
