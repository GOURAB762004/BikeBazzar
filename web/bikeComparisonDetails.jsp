<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map, java.util.HashMap" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bike Comparison | BikeBazzar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f7f9fb; padding-top: 30px; }
        .comparison-table { background: #fff; border-radius: 12px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); padding: 20px; }
        .comparison-table th, .comparison-table td { text-align: center; vertical-align: middle; }
        .bike-image { height: 180px; object-fit: cover; border-radius: 12px; margin-bottom: 10px; }
        .bike-name { font-weight: 700; font-size: 1.2rem; }
        .btn-back { background: linear-gradient(45deg,#ff416c,#ff4b2b); color: white; border: none; border-radius: 30px; padding: 10px 25px; font-weight: 600; margin-bottom: 20px; transition: 0.3s; }
        .btn-back:hover { background: linear-gradient(45deg,#ff4b2b,#ff416c); box-shadow: 0 0 15px rgba(255,65,108,0.5); }
    </style>
</head>
<body>
<div class="container">
    <a href="bikeComparison.jsp" class="btn btn-back">← Back to Comparison Selection</a>

    <div class="comparison-table table-responsive">
        <table class="table table-bordered">
            <thead class="thead-dark">
                <tr>
                    <th>Feature</th>
                    <th><%= ((Map<String,Object>)request.getAttribute("bike1")).get("brand") %> <%= ((Map<String,Object>)request.getAttribute("bike1")).get("model_name") %></th>
                    <th><%= ((Map<String,Object>)request.getAttribute("bike2")).get("brand") %> <%= ((Map<String,Object>)request.getAttribute("bike2")).get("model_name") %></th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Image</td>
                    <td><img src="<%= ((Map<String,Object>)request.getAttribute("bike1")).get("bike_picture") %>" class="bike-image"></td>
                    <td><img src="<%= ((Map<String,Object>)request.getAttribute("bike2")).get("bike_picture") %>" class="bike-image"></td>
                </tr>
                <tr>
                    <td>Price</td>
                    <td>₹<%= ((Map<String,Object>)request.getAttribute("bike1")).get("price") %></td>
                    <td>₹<%= ((Map<String,Object>)request.getAttribute("bike2")).get("price") %></td>
                </tr>
                <tr>
                    <td>Engine (cc)</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("engine_cc") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("engine_cc") %></td>
                </tr>
                <tr>
                    <td>Torque (Nm)</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("torque_nm") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("torque_nm") %></td>
                </tr>
                <tr>
                    <td>Kerb Weight (kg)</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("kerb_weight_kg") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("kerb_weight_kg") %></td>
                </tr>
                <tr>
                    <td>Mileage (kmpl)</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("mileage") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("mileage") %></td>
                </tr>
                <tr>
                    <td>Power (PS)</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("power_ps") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("power_ps") %></td>
                </tr>
                <tr>
                    <td>Brakes</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("brakes") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("brakes") %></td>
                </tr>
                <tr>
                    <td>Description</td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike1")).get("description") %></td>
                    <td><%= ((Map<String,Object>)request.getAttribute("bike2")).get("description") %></td>
                </tr>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
