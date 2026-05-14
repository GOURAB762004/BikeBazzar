<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results - BikeBazzar</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
            color: #fff;
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            padding-bottom: 60px;
        }
        .navbar {
            backdrop-filter: blur(10px);
            background: rgba(0, 0, 0, 0.75);
        }
        .container {
            margin-top: 100px;
        }
        .search-title {
            text-align: center;
            margin-bottom: 40px;
            font-size: 2rem;
            font-weight: 600;
            color: #f9f9f9;
        }
        .bike-card {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 16px;
            overflow: hidden;
            backdrop-filter: blur(12px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
            height: 100%;
        }
        .bike-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
        }
        .bike-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .bike-info {
            padding: 20px;
            flex-grow: 1;
        }
        .bike-info h5 {
            font-weight: 600;
            color: #fff;
        }
        .bike-info p {
            font-size: 0.9rem;
            color: #dcdcdc;
        }
        .price {
            color: #00e676;
            font-weight: 600;
            font-size: 1.1rem;
        }
        .book-btn {
            display: block;
            width: 90%;
            margin: 0 auto 15px;
            background: linear-gradient(135deg, #00bcd4, #009688);
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 10px 0;
            font-weight: 600;
            text-align: center;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        .book-btn:hover {
            background: linear-gradient(135deg, #0097a7, #00796b);
            transform: scale(1.03);
        }
        .no-results {
            text-align: center;
            margin-top: 100px;
            font-size: 1.3rem;
            color: #ccc;
        }
        footer {
            text-align: center;
            color: #aaa;
            font-size: 0.9rem;
            padding: 20px;
            background: rgba(0, 0, 0, 0.5);
            position: fixed;
            bottom: 0;
            width: 100%;
        }
        .btn-back {
            background: #00bcd4;
            color: #fff;
            border: none;
            border-radius: 6px;
            padding: 8px 20px;
            text-decoration: none;
            transition: background 0.3s;
        }
        .btn-back:hover {
            background: #0097a7;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-dark fixed-top px-4">
    <a class="navbar-brand fw-bold" href="Home.jsp">🏍️ BikeBazzar</a>
</nav>

<div class="container">
    <h2 class="search-title">Search Results for "<c:out value='${query}' />"</h2>

    <c:choose>
        <c:when test="${not empty searchResults}">
            <div class="row g-4">
                <c:forEach var="b" items="${searchResults}">
                    <div class="col-md-4 col-lg-3 d-flex">
                        <div class="bike-card">
                            <img src="${b.image}" alt="${b.modelName}" class="bike-img">
                            <div class="bike-info">
                                <h5>${b.brand} ${b.modelName}</h5>
                                <p>${b.description}</p>
                                <p class="price">₹ ${b.price}</p>
                                <p><strong>Mileage:</strong> ${b.mileage} km/l</p>
                                <p><strong>Engine:</strong> ${b.engineCC} cc</p>
                                <p><strong>Power:</strong> ${b.power} PS</p>
                            </div>
                            <a href="BookOrderServlet?bikeId=${b.id}&bikeName=${b.brand} ${b.modelName}&price=${b.price} "class="book-btn">🚀 Book Your Order</a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <p class="no-results">No bikes found for "<c:out value='${query}' />". Try searching with a different keyword.</p>
            <div class="text-center mt-3">
                <a href="Home.jsp" class="btn-back">🔙 Back to Home</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<footer>
    © 2025 BikeBazzar | Designed with ❤️ by Team BikeBazzar
</footer>

</body>
</html>
