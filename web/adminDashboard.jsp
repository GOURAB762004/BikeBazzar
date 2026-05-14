<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>



<%
    if (session == null || session.getAttribute("adminEmail") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    String adminEmail = (String) session.getAttribute("adminEmail");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | BikeBazzar</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #1f1c2c, #928dab);
    color: #fff;
    min-height: 100vh;
}
.dashboard-container {
    max-width: 1000px;
    margin: 50px auto;
    padding: 30px;
    background: rgba(255,255,255,0.1);
    border-radius: 20px;
    backdrop-filter: blur(15px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
}
h2 {
    margin-bottom: 30px;
    text-align: center;
}
.dashboard-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
    gap: 20px;
}
.card {
    background: rgba(255,255,255,0.15);
    padding: 20px;
    border-radius: 15px;
    text-align: center;
    transition: 0.3s;
}
.card:hover {
    transform: scale(1.05);
    background: rgba(255,255,255,0.25);
}
.card a {
    color: #fff;
    text-decoration: none;
    font-weight: 600;
    display: block;
    margin-top: 15px;
}
.card i {
    font-size: 2.5rem;
    margin-bottom: 10px;
    color: #ffcc70;
}
.logout-btn {
    display: block;
    width: max-content;
    margin: 30px auto 0;
    padding: 10px 30px;
    background: linear-gradient(45deg,#ff416c,#ff4b2b);
    color: #fff;
    border-radius: 30px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
}
.logout-btn:hover { transform: scale(1.05); }
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<div class="dashboard-container">
    <h2>Welcome, Admin</h2>
    <div class="dashboard-grid">
        <div class="card">
            <i class="fas fa-plus-circle"></i>
            <span>Add New Bike</span>
            <a href="addBike.jsp">Go</a>
        </div>
        <div class="card">
            <i class="fas fa-list"></i>
            <span>View All Bikes</span>
            <a href="ViewAllBikesServlet">Go</a>
        </div>
        <div class="card">
            <i class="fas fa-shopping-cart"></i>
            <span>Manage Orders</span>
            <a href="ManageOrdersServlet">Go</a>
        </div>
        <div class="card">
            <i class="fas fa-users"></i>
            <span>User Reviews</span>
            <a href="ManageReviewsServlet">Go</a>
        </div>
    </div>
    <a href="AdminLogoutServlet" class="logout-btn">Logout</a>
</div>
</body>
</html>
