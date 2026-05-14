<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Bikes under ₹${range} | BikeBazaar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f7f9fb; font-family: 'Poppins', sans-serif; }

        .bike-card {
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            margin-bottom: 30px;
            display: flex;
            flex-direction: column;
        }

        .bike-card:hover {
            transform: translateY(-6px) scale(1.02);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .bike-card img {
            height: 200px;
            width: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .bike-card:hover img {
            transform: scale(1.05);
        }

        .bike-card .card-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            flex: 1;
        }

        .bike-card h5 {
            font-weight: 700;
            margin-bottom: 8px;
            color: #333;
        }

        .bike-card .text-muted {
            font-size: 0.9rem;
            color: #666 !important;
            margin-bottom: 12px;
        }

        .bike-card p {
            font-size: 0.9rem;
            color: #555;
            flex-grow: 1;
        }

        .bike-card .btn {
            background: linear-gradient(45deg, #ff416c, #ff4b2b);
            color: white;
            border-radius: 50px;
            font-weight: 600;
            padding: 10px 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: none;
        }

        .bike-card .btn:hover {
            background: linear-gradient(45deg, #ff4b2b, #ff416c);
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(255,65,108,0.4);
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-5">Bikes in ₹${range} Range</h2>
    <div class="row">
        <c:forEach var="b" items="${bikes}">
            <div class="col-md-4">
                <div class="card bike-card">
                    <img src="${b.image}" alt="${b.brand} ${b.modelName}">
                    <div class="card-body">
                        <h5>${b.brand} ${b.modelName}</h5>
                        <p class="text-muted">💰 ${b.price} | ⛽ ${b.mileage}</p>
                        <p>Engine: ${b.engineCC} cc | Power: ${b.power} bhp | Torque: ${b.torque} Nm</p>
                        <p>Kerb Weight: ${b.kerbWeight} kg | Brakes: ${b.brakes}</p>
                        <p>${b.description}</p>
                        <a href="BookOrderServlet?bikeId=${b.id}&bikeName=${b.brand} ${b.modelName}&price=${b.price}" class="btn btn-block">Buy Now</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>
