<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="newpackage.Bike" %>
<%
    Bike bike = (Bike) request.getAttribute("bike");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Bike | Admin | BikeBazzar</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body { font-family: 'Poppins', sans-serif; background: #1f1c2c; color: #fff; padding:40px; }
.container { background: rgba(255,255,255,0.1); padding:30px; border-radius:20px; max-width:700px; margin:auto; }
input, textarea { margin-bottom:15px; }
.btn-custom { border-radius:30px; padding:10px 25px; font-weight:600; }
</style>
</head>
<body>

<div class="container">
    <h2 class="mb-4">Edit Bike</h2>
    <form action="UpdateBikeServlet" method="post">
        <input type="hidden" name="bikeId" value="<%=bike.getId()%>">
        <div class="mb-3">
            <label class="form-label">Brand</label>
            <input type="text" name="brand" class="form-control" value="<%=bike.getBrand()%>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Model Name</label>
            <input type="text" name="modelName" class="form-control" value="<%=bike.getModelName()%>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Image URL</label>
            <input type="text" name="image" class="form-control" value="<%=bike.getImage()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Price</label>
            <input type="text" name="price" class="form-control" value="<%=bike.getPrice()%>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Mileage (kmpl)</label>
            <input type="text" name="mileage" class="form-control" value="<%=bike.getMileage()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Engine CC</label>
            <input type="number" name="engineCC" class="form-control" value="<%=bike.getEngineCC()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Power (PS)</label>
            <input type="number" name="power" class="form-control" value="<%=bike.getPower()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Torque (Nm)</label>
            <input type="number" name="torque" class="form-control" value="<%=bike.getTorque()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Kerb Weight (kg)</label>
            <input type="number" name="kerbWeight" class="form-control" value="<%=bike.getKerbWeight()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Brakes</label>
            <input type="text" name="brakes" class="form-control" value="<%=bike.getBrakes()%>">
        </div>
        <div class="mb-3">
            <label class="form-label">Description</label>
            <textarea name="description" class="form-control" rows="3"><%=bike.getDescription()%></textarea>
        </div>
        <div class="mb-3">
            <label class="form-label">Category</label>
            <input type="text" name="category" class="form-control" value="<%=bike.getCategory()%>">
        </div>
        <button type="submit" class="btn btn-primary btn-custom">Update Bike</button>
    </form>
</div>

</body>
</html>
