<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="newpackage.Bike" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bike Details | BikeBazzar</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body { font-family: 'Poppins', sans-serif; background: linear-gradient(135deg, #1f1c2c, #928dab); color: #fff; padding:40px 0; }
.container { background: rgba(255,255,255,0.1); backdrop-filter: blur(15px); border-radius:20px; padding:30px; max-width:1000px; }
.bike-img { width:100%; border-radius:15px; box-shadow:0 5px 20px rgba(0,0,0,0.4); }
.bike-title { font-size:2rem; font-weight:700; }
.price { font-size:1.5rem; font-weight:600; color:#ffcc70; }
.specs-table td, .specs-table th { padding:8px 12px; color:#6E6E6E; }
.btn-custom { border-radius:30px; padding:10px 25px; font-weight:600; margin-top:10px; }
.btn-compare { background: linear-gradient(45deg,#00c6ff,#0072ff); color:white; }
.btn-book { background: linear-gradient(45deg,#ff416c,#ff4b2b); color:white; }
.btn-back { background:#333; color:white; }
.btn-custom:hover { transform:scale(1.05); }
</style>
</head>
<body>

<%
    Bike bike = (Bike) request.getAttribute("bike");
    if (bike == null) {
%>
<div class="container text-center">
    <h2>No bike details found!</h2>
    <a href="Home.jsp" class="btn btn-back btn-custom mt-3">Back to Home</a>
</div>
<%
    } else {
        // Encode parameters to be URL-safe
        String bikeName = bike.getBrand() + " " + bike.getModelName();
        String price = bike.getPrice();
%>

<div class="container">
    <div class="row align-items-center">
        <div class="col-md-5">
            <img src="<%=bike.getImage()%>" alt="<%=bike.getModelName()%>" class="bike-img">
        </div>
        <div class="col-md-7">
            <h2 class="bike-title"><%=bike.getBrand()%> <%=bike.getModelName()%></h2>
            <p class="price">₹ <%=bike.getPrice()%></p>
            <table class="specs-table table table-borderless text-white">
                <tbody>
                    <tr><th>Mileage:</th><td><%=bike.getMileage()%> kmpl</td></tr>
                    <tr><th>Engine Capacity:</th><td><%=bike.getEngineCC()%> cc</td></tr>
                    <tr><th>Power:</th><td><%=bike.getPower()%> PS</td></tr>
                    <tr><th>Torque:</th><td><%=bike.getTorque()%> Nm</td></tr>
                    <tr><th>Kerb Weight:</th><td><%=bike.getKerbWeight()%> kg</td></tr>
                    <tr><th>Brakes:</th><td><%=bike.getBrakes()%></td></tr>
                    <tr><th>Description:</th><td><%=bike.getDescription()%></td></tr>
                </tbody>
            </table>

            <div class="mt-3">
                <a href="BookOrderServlet?bikeId=<%=bike.getId()%>&bikeName=<%=java.net.URLEncoder.encode(bikeName, "UTF-8")%>&price=<%=price%>" class="btn btn-book btn-custom">Book Now</a>
                <a href="HomePageBikeServlet" class="btn btn-back btn-custom">Back</a>
            </div>
        </div>
    </div>
</div>

<%
    }
%>

</body>
</html>
