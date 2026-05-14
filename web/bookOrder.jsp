<%-- 
    Document   : BookOrder
    Created on : 16 Oct, 2025
    Author     : Gourab
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Your Order | BikeBazzar</title>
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
            height: 100vh;
            background: url('./images/orderBackImg.jpg') no-repeat center center/cover;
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
            background-color: rgba(0,0,0,0.5);
            z-index: 1;
        }

        /* Top-left Logo */
        .logo {
            position: absolute;
            top: 20px;
            left: 20px;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
            z-index: 2;
        }

        .logo img {
            width: 70%;
            height: 70%;
            object-fit: contain;
        }

        /* Form Container */
        .form-container {
            position: relative;
            z-index: 2;
            background: #fff;
            padding: 40px;
            border-radius: 20px;
            width: 100%;
            max-width: 500px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            text-align: center;
        }

        .form-container h1 {
            color: #b80000;
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 20px;
        }

        label {
            display: block;
            text-align: left;
            font-weight: 600;
            color: #333;
            margin-bottom: 4px;
        }

        input {
            width: 100%;
            padding: 12px;
            border: none;
            background: #f2f2f2;
            border-radius: 8px;
            font-size: 15px;
            margin-bottom: 10px;
            outline: none;
        }

        hr {
            border: none;
            border-top: 1px solid #ccc;
            margin: 15px 0;
        }

        button {
            width: 100%;
            padding: 14px;
            background-color: #b80000;
            color: white;
            font-size: 18px;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background-color: #990000;
        }

        @media (max-width: 480px) {
            .form-container {
                width: 90%;
                padding: 25px;
            }
        }
    </style>
</head>
<body>

    <!-- Logo -->
    <div class="logo">
        <img src="./images/logo.png" alt="BikeBazzar Logo">
    </div>

    <!-- Booking Form -->
    <div class="form-container">
        <h1>Book Your Order</h1>

        <form action="ConfirmOrderServlet" method="post">
            <label for="bikeName">Bike Name</label>
            <input type="text" name="bikeName" id="bikeName" value="${bikeName}" readonly>

            <label for="price">Price (₹)</label>
            <input type="text" name="price" id="price" value="${price}" readonly>
            <hr>

            <input type="text" name="customerName" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email Address" required>
            <input type="text" name="phone" placeholder="Phone Number" required>
            <input type="text" name="address" placeholder="Street Address" required>
            <input type="text" name="city" placeholder="City" required>
            <input type="text" name="pincode" placeholder="Pincode" required>

            <button type="submit">Confirm Order</button>
        </form>
    </div>

</body>
</html>
