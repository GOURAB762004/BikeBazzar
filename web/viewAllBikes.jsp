<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, newpackage.Bike" %>
<%
    List<Bike> bikeList = (List<Bike>) request.getAttribute("bikeList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View All Bikes | Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body { background: linear-gradient(135deg,#141e30,#243b55); color:white; font-family:'Poppins',sans-serif; }
.table-container { margin:40px auto; width:90%; background:rgba(255,255,255,0.1); border-radius:15px; padding:30px; backdrop-filter:blur(12px); }
.btn-edit { background:#00c6ff; color:white; border-radius:20px; }
.btn-delete { background:#ff4b2b; color:white; border-radius:20px; }
</style>
</head>
<body>
<div class="table-container">
<h2 class="text-center mb-4">All Bikes</h2>
<table class="table table-striped text-white">
<thead>
<tr><th>ID</th><th>Brand</th><th>Model</th><th>Price</th><th>Mileage</th><th>Actions</th></tr>
</thead>
<tbody>
<% if (bikeList != null && !bikeList.isEmpty()) {
   for (Bike b : bikeList) { %>
<tr>
    <td><%=b.getId()%></td>
    <td><%=b.getBrand()%></td>
    <td><%=b.getModelName()%></td>
    <td>₹ <%=b.getPrice()%></td>
    <td><%=b.getMileage()%></td>
    <td>
       <a href="EditBikeServlet?id=<%=b.getId()%>" class="btn btn-edit btn-sm">Edit</a>

        <a href="DeleteBikeServlet?id=<%=b.getId()%>" class="btn btn-delete btn-sm">Delete</a>
    </td>
</tr>
<% } } else { %>
<tr><td colspan="6" class="text-center">No bikes found</td></tr>
<% } %>
</tbody>
</table>
<a href="addBike.jsp" class="btn btn-success mt-3">Add New Bike</a>
<a href="adminDashboard.jsp" class="btn btn-secondary mt-3">Back</a>
</div>
</body>
</html>
