<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Order Confirmation - BikeDekho</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <style>
    body { background: #f7f9fb; font-family: 'Poppins', sans-serif; }
    .card { max-width: 600px; margin: 60px auto; border-radius: 15px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    h3 { color: green; }
  </style>
</head>
<body>

<div class="card p-4 text-center">
  <h3>✅ Order Placed Successfully!</h3>
  <p class="mt-3">Thank you, <strong>${name}</strong>!</p>
  <p>Your order for <strong>${bikeName}</strong> has been confirmed.</p>
  <p>💰 Price: ₹${price}</p>
  <p>🏡 Our company representative will visit your address within 2 days.</p>
  <hr>
  <a href="Home.jsp" class="btn btn-dark mt-3">Return to Home</a>
</div>

</body>
</html>
