<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Orders | BikeBazzar</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <style>
    body { background: #f7f9fb; font-family: 'Poppins', sans-serif; }
    .order-card { border-radius: 15px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); transition: 0.3s; }
    .order-card:hover { transform: translateY(-3px); }
  </style>
</head>
<body>

<div class="container py-5">
  <h2 class="text-center mb-4">📦 My Orders</h2>

  <c:if test="${empty orders}">
    <div class="alert alert-info text-center">No orders found.</div>
  </c:if>

  <div class="row">
    <c:forEach var="o" items="${orders}">
      <div class="col-md-6 mb-4">
        <div class="card order-card p-3">
          <h5 class="mb-2 text-primary">${o.bike_name}</h5>
          <p><strong>Price:</strong> ₹${o.bike_price}</p>
          <p><strong>Customer:</strong> ${o.customer_name}</p>
          <p><strong>Contact:</strong> ${o.phone}</p>
          <p><strong>Address:</strong> ${o.address}, ${o.city} - ${o.pincode}</p>
          <p><strong>Visit Date:</strong> ${o.visit_date}</p>
          <p>
            <strong>Status:</strong> 
            <c:choose>
              <c:when test="${o.status == 'Scheduled'}">
                <span class="badge bg-warning text-dark">${o.status}</span>
              </c:when>
              <c:when test="${o.status == 'Delivered'}">
                <span class="badge bg-success">${o.status}</span>
              </c:when>
              <c:otherwise>
                <span class="badge bg-secondary">${o.status}</span>
              </c:otherwise>
            </c:choose>
          </p>
        </div>
      </div>
    </c:forEach>
  </div>
</div>

</body>
</html>
