<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Bike | Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body { background: linear-gradient(135deg,#232526,#414345); color:white; font-family:'Poppins',sans-serif; }
.form-box { background:rgba(255,255,255,0.1); padding:30px; border-radius:15px; max-width:700px; margin:40px auto; backdrop-filter:blur(12px); }
.btn-submit { background:linear-gradient(45deg,#00c6ff,#0072ff); color:white; border-radius:30px; }
</style>
</head>
<body>
<div class="form-box">
<h2 class="text-center mb-4">Add New Bike</h2>
<form action="AddBikeServlet" method="post">
<div class="row">
  <div class="col-md-6 mb-3"><input type="text" name="brand" class="form-control" placeholder="Brand" required></div>
  <div class="col-md-6 mb-3"><input type="text" name="model_name" class="form-control" placeholder="Model Name" required></div>
  <div class="col-md-6 mb-3"><input type="text" name="bike_picture" class="form-control" placeholder="Image URL" required></div>
  <div class="col-md-6 mb-3"><input type="number" name="price" class="form-control" placeholder="Price" required></div>
  <div class="col-md-6 mb-3"><input type="text" name="mileage" class="form-control" placeholder="Mileage"></div>
  <div class="col-md-6 mb-3"><input type="text" name="engine_cc" class="form-control" placeholder="Engine CC"></div>
  <div class="col-md-6 mb-3"><input type="text" name="power" class="form-control" placeholder="Power"></div>
  <div class="col-md-6 mb-3"><input type="text" name="torque" class="form-control" placeholder="Torque"></div>
  <div class="col-md-6 mb-3"><input type="text" name="kerb_weight" class="form-control" placeholder="Kerb Weight"></div>
  <div class="col-md-6 mb-3"><input type="text" name="brakes" class="form-control" placeholder="Brakes"></div>
  <div class="col-md-6 mb-3"><input type="text" name="category" class="form-control" placeholder="Category"></div>
  <div class="col-12 mb-3"><textarea name="description" class="form-control" placeholder="Description" rows="3"></textarea></div>
</div>
<div class="text-center">
  <button type="submit" class="btn btn-submit">Add Bike</button>
  <a href="adminDashboard.jsp" class="btn btn-secondary">Back</a>
</div>
</form>
</div>
</body>
</html>
