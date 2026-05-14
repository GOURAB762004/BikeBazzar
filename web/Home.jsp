<%@page import="java.util.Map"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List, newpackage.Bike" %>

<%
    Map<String, List<Bike>> bikeMap = (Map<String, List<Bike>>) request.getAttribute("bikeMap");
    if (bikeMap == null) {
        bikeMap = new java.util.HashMap<>();
        bikeMap.put("features", new java.util.ArrayList<Bike>());
        bikeMap.put("Latest", new java.util.ArrayList<Bike>());
        bikeMap.put("ALL BIKES", new java.util.ArrayList<Bike>());
        bikeMap.put("E BIKES", new java.util.ArrayList<Bike>());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>BikeDekho | Home</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body { scroll-behavior: smooth; font-family: 'Poppins', sans-serif; background: #f9fafc; }

        /* 🌟 NAVBAR */
        .navbar {
            backdrop-filter: blur(10px);
            background: rgba(0, 0, 0, 0.75);
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.4s ease;
            padding: 0.7rem 1.2rem;
        }
        .navbar.scrolled { background: rgba(0, 0, 0, 0.9); box-shadow: 0 4px 15px rgba(0, 0, 0, 0.4); }
        .navbar-brand strong { color: #ff416c; font-size: 1.6rem; font-weight: 700; letter-spacing: 1px; }
        .form-inline { display: flex; align-items: center; justify-content: center; margin: 0 auto; gap: 8px; }
        .form-inline input[type="search"] { width: 250px; background: rgba(255, 255, 255, 0.9); border: none; border-radius: 30px; padding: 8px 20px; font-weight: 500; outline: none; transition: 0.3s; }
        .form-inline button { background: linear-gradient(45deg, #ff416c, #ff4b2b); color: white; border: none; border-radius: 30px; padding: 8px 20px; font-weight: 600; transition: 0.3s; }
        .form-inline button:hover { transform: scale(1.05); box-shadow: 0 0 10px rgba(255, 65, 108, 0.6); }
        .navbar-nav .nav-link { color: #ffffff !important; font-weight: 500; font-size: 1rem; transition: color 0.3s ease, transform 0.3s ease; }
        .navbar-nav .nav-link:hover { color: #ff416c !important; transform: translateY(-2px); }
        .navbar-nav .nav-link[href*="BikeCompare"] { font-weight: 700; color: #ff416c !important; }

        /* 🌟 OTHER SECTION STYLES REMAIN UNCHANGED */
        
        /* 🏁 HERO SECTION */  
        /* 🏁 HERO SECTION FIXED */
.hero {
    min-height: 80vh; /* Fill 80% of viewport height */
    display: flex;
    flex-direction: column;
    
    background: linear-gradient(135deg, rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
                url('./images/bike-banner.jpg') center center / cover no-repeat;
    text-align: center;
    color: white;
}

.hero h1 {
    font-size: 4.5rem;
    font-weight: 1000;
    text-transform: uppercase;
    color: #ff416c;
    letter-spacing: 1px;
    margin-bottom: 150px;
}
.quate{
    font-size: 1rem;
    color: #f8f8f8;
     font-family:cursive;
    
}
.hero p {
    font-size: 1.7rem;
    margin-bottom: 25px;
    color: #f8f8f8;
    font-style:oblique;
}

.hero a {
    background: linear-gradient(45deg, #ff416c, #ff4b2b);
    color: white;
    padding: 14px 32px;
    border-radius: 30px;
    font-weight: 600;
    text-decoration: none;
    transition: 0.3s;
}

.hero a:hover {
    background: linear-gradient(45deg, #ff4b2b, #ff416c);
    box-shadow: 0 0 20px rgba(255, 65, 108, 0.6);
    transform: translateY(-3px);
}

        /* 🏍️ BIKE SCROLL SECTION */ 
        .bike-scroll { display: flex; overflow-x: auto; padding: 15px; gap: 20px; scrollbar-width: none; -webkit-overflow-scrolling: touch; cursor: grab; } .bike-scroll:active { cursor: grabbing; } .bike-scroll::-webkit-scrollbar { display: none; } .bike-card { min-width: 280px; border-radius: 15px; background: white; transition: all 0.3s ease; border: none; } .bike-card:hover { transform: translateY(-5px); box-shadow: 0 8px 20px rgba(0,0,0,0.1); } 
        .bike-card img { height: 180px; object-fit: cover; border-top-left-radius: 15px; border-top-right-radius: 15px; } 
        /* Modern Bike Cards */
.bike-card {
    min-width: 280px;
    max-width: 300px;
    border-radius: 20px;
    background: #fff;
    border: none;
    overflow: hidden;
    transition: all 0.4s ease;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    cursor: pointer;
    display: flex;
    flex-direction: column;
}

.bike-card:hover {
    transform: translateY(-8px) scale(1.02);
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

.bike-card img {
    height: 180px;
    object-fit: cover;
    transition: transform 0.4s ease;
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

.bike-card .card-title {
    font-size: 1.1rem;
    font-weight: 700;
    margin-bottom: 8px;
    color: #333;
}

.bike-card .text-muted {
    font-size: 0.9rem;
    margin-bottom: 12px;
    color: #666 !important;
}

.bike-card p {
    font-size: 0.9rem;
    color: #555;
    flex-grow: 1;
}

/* Modern Book Now Button */
.bike-card .btn {
    background: linear-gradient(45deg, #ff416c, #ff4b2b);
    color: #fff;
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

        /* 🌈 SECTION TITLES */ 
        section h2 { font-weight: 700; color: #333; } 
        section h2 span { color: #ff416c; } 
        /* BROWSE, REVIEW, CONTACT, FOOTER (same as before) */ 
        <!-- 🌈 MODERN CSS -->

/* Section Title */
.browse-section h2 span {
    font-size: 1.5rem;
}

/* Brand Cards */
.brand-card {
    border-radius: 18px;
    overflow: hidden;
    background: #fff;
    transition: all 0.3s ease-in-out;
}
.brand-card img {
    height: 150px;
    object-fit: contain;
    padding: 15px;
    background: #f8f9fb;
}
.brand-card:hover {
    transform: translateY(-6px) scale(1.04);
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}

/* 🌈 Modern Budget Cards */
.budget-card {
    border-radius: 18px;
    background: linear-gradient(145deg, #ffffff, #f1f4f8);
    height: 120px;
    transition: all 0.35s ease;
    cursor: pointer;
}
.budget-card:hover {
    background: linear-gradient(135deg, #007bff, #00c6ff);
    color: #fff !important;
    transform: translateY(-6px) scale(1.04);
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
}
.budget-card:hover h6 {
    color: #fff !important;
}
.budget-icon {
    font-size: 1.6rem;
    color: #007bff;
    transition: color 0.3s ease;
}
.budget-card:hover .budget-icon {
    color: #fff;
}


/* Responsive Adjustments */
@media (max-width: 767px) {
    .brand-card img {
        height: 120px;
    }
    .budget-card {
        height: 90px;
    }
}


        /* 💬 REVIEW SECTION */
        #review { background: #fff; padding: 60px 0; } 
        .review-cards { display: flex; flex-wrap: wrap; gap: 20px; justify-content: center; } 
        .review-card { background: linear-gradient(135deg, #ff9a9e 0%, #fad0c4 100%); border-radius: 15px; padding: 20px; width: 250px; 
                      /* fixed width for uniformity */
                      box-sizing: border-box; display: flex; flex-direction: column; align-items: center; transition: transform 0.3s, box-shadow 0.3s; } 
        .review-card:hover { transform: translateY(-5px); box-shadow: 0 8px 20px rgba(0,0,0,0.2); }
        .review-card h5 { margin-bottom: 10px; font-weight: 700; text-align: center; } 
        .review-card p { margin: 5px 0; text-align: center; } 
        /* 📞 CONTACT SECTION */
        #contact { background: linear-gradient(135deg, #43cea2, #185a9d); color: white; padding: 70px 0; } 
        #contact h2 { font-size: 2.5rem; margin-bottom: 40px; font-weight: 700; text-align: center; } 
        .contact-container { max-width: 700px; margin: 0 auto; background: rgba(255, 255, 255, 0.1); padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.2); } 
        .contact-container input, .contact-container textarea { width: 100%; padding: 15px 20px; margin-bottom: 20px; border: none; border-radius: 10px; font-size: 1rem; outline: none; background: rgba(255, 255, 255, 0.9); color: #333; transition: 0.3s; } 
        .contact-container input:focus, 
        .contact-container textarea:focus { box-shadow: 0 0 8px rgba(255, 255, 255, 0.8); } 
        .contact-container button { background: linear-gradient(45deg, #ff416c, #ff4b2b); color: white; padding: 15px 20px; border: none; border-radius: 50px; width: 100%; font-size: 1.1rem; font-weight: 600; cursor: pointer; transition: 0.3s; } 
        .contact-container button:hover { background: linear-gradient(45deg, #ff4b2b, #ff416c); transform: translateY(-3px); } 
        /* ⚙️ MODERN FOOTER */
        footer { background: #111; color: #ddd; padding: 60px 0 30px; font-family: 'Poppins', sans-serif; } footer .footer-container { display: flex; flex-wrap: wrap; justify-content: space-between; max-width: 1200px; margin: 0 auto; } 
        footer .footer-column { flex: 1 1 250px; margin: 15px; } 
        footer h5 { color: #fff; font-size: 1.2rem; margin-bottom: 20px; font-weight: 700; } 
        footer p { color: #ccc; line-height: 1.6; } footer a { color: #bbb; text-decoration: none; display: block; margin-bottom: 10px; transition: 0.3s; } 
        footer a:hover { color: #ff416c; transform: translateX(5px); } 
        footer .social-icons a { display: inline-block; margin-right: 10px; font-size: 1.2rem; color: #bbb; transition: 0.3s; } 
        footer .social-icons a:hover { color: #ff416c; transform: scale(1.2); } 
        footer .footer-bottom { text-align: center; margin-top: 40px; color: #777; font-size: 0.9rem; }
    </style>
</head>

<body>
<!-- 🌟 CLEAN NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="Home.jsp">
            <img src="./images/logo.png" alt="Logo" style="height:45px; margin-right:8px;">
            <strong>BikeBazaar</strong>
        </a>

        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Search Bar -->
            <form class="form-inline mx-auto" action="SearchServlet1" method="get">
                <input type="search" placeholder="Search bikes..." name="query" required>
                <button type="submit">Search</button>
            </form>

            <!-- Nav Links -->
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="#browse">Browse</a></li>
                <li class="nav-item"><a class="nav-link" href="#review">Reviews</a></li>
                <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
                <li class="nav-item"><a class="nav-link" href="bikeComparison.jsp" style="font-weight:700; color:#ff416c !important;">Compare</a></li>
                 <li class="nav-item"><a class="nav-link" href="OrdersServlet">Orders</a></li>
                 <li class="nav-item"><a class="nav-link" href="LogoutServlet">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- 🏁 HERO / INTRO BANNER -->
<section class="hero" style="
    background: linear-gradient(135deg, rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
    url('./images/bike-banner.jpg') center/cover no-repeat;
    color: white; text-align: center; padding: 140px 20px; position: relative;">
    <div class="container">
        <h1 style="font-size:5.5rem; font-weight:800; text-transform:uppercase; color:#ff416c; letter-spacing:1px;">
            BikeBazaar
            
        </h1>
         <label class="quate">"Connecting Riders to Their Perfect Match"</label>
        
        <p style="font-size:1.3rem; margin-bottom:25px; color:#f8f8f8;">
            Discover, Compare & Book your dream bike — The Ultimate Bike Hub of India 🇮🇳
        </p>
        <a href="#featured" style="
            background:linear-gradient(45deg,#ff416c,#ff4b2b);
            color:white; padding:14px 32px; border-radius:30px;
            font-weight:600; text-decoration:none; transition:0.3s;">
            Explore Bikes 🚀
        </a>
    </div>
</section>

<!-- 🏆 FEATURED BIKES -->
<c:set var="featuredBikes" value="${bikeMap['features']}" />
<c:if test="${not empty featuredBikes}">
<section id="featured" class="container mt-5 mb-5">
    <h2 class="text-center mb-4"><span>🏆</span> Featured Bikes</h2>
    <div class="bike-scroll">
        <c:forEach var="b" items="${featuredBikes}">
            <div class="card bike-card shadow-sm">
                <img src="${b.image}" class="card-img-top" alt="${b.brand} ${b.modelName}">
                <div class="card-body">
                    <h5 class="card-title">${b.brand} ${b.modelName}</h5>
                    <p class="text-muted">💰 ${b.price} | ⛽ ${b.mileage}</p>
                    <p>${b.description}</p>
          <a href="BikeDetailsServlet?bikeId=${b.modelName}" class="btn btn-block">View Details</a>

                </div>
            </div>
        </c:forEach>
    </div>
</section>
</c:if>


<!-- ✨ LATEST BIKES -->
<c:set var="latestBikes" value="${bikeMap['Latest']}" />
<c:if test="${not empty latestBikes}">
<section id="latest" class="container mt-5 mb-5">
    <h2 class="text-center mb-4"><span>✨</span> Latest Bikes</h2>
    <div class="bike-scroll">
        <c:forEach var="b" items="${latestBikes}">
            <div class="card bike-card shadow-sm">
                <img src="${b.image}" class="card-img-top" alt="${b.brand} ${b.modelName}">
                <div class="card-body">
                    <h5 class="card-title">${b.brand} ${b.modelName}</h5>
                    <p class="text-muted">💰 ${b.price} | ⛽ ${b.mileage}</p>
                    <p>${b.description}</p>
                   <a href="BikeDetailsServlet?bikeId=${b.modelName}" class="btn btn-block">View Details</a>

                </div>
            </div>
        </c:forEach>
    </div>
</section>
</c:if>


<!-- 🏍️ ALL BIKES -->
<c:set var="allBikes" value="${bikeMap['ALL BIKES']}" />
<c:if test="${not empty allBikes}">
<section id="all" class="container mt-5 mb-5">
    <h2 class="text-center mb-4"><span>🏍️</span> All Bikes</h2>
    <div class="bike-scroll">
        <c:forEach var="b" items="${allBikes}">
            <div class="card bike-card shadow-sm">
                <img src="${b.image}" class="card-img-top" alt="${b.brand} ${b.modelName}">
                <div class="card-body">
                    <h5 class="card-title">${b.brand} ${b.modelName}</h5>
                    <p class="text-muted">💰 ${b.price} | ⛽ ${b.mileage}</p>
                    <p>${b.description}</p>
          <a href="BikeDetailsServlet?bikeId=${b.modelName}" class="btn btn-block">View Details</a>

                </div>
            </div>
        </c:forEach>
    </div>
</section>
</c:if>


<!-- ⚡ E-BIKES -->
<c:set var="eBikes" value="${bikeMap['E BIKES']}" />
<c:if test="${not empty eBikes}">
<section id="ebike" class="container mt-5 mb-5">
    <h2 class="text-center mb-4"><span>⚡</span> Electric Bikes</h2>
    <div class="bike-scroll">
        <c:forEach var="b" items="${eBikes}">
            <div class="card bike-card shadow-sm">
                <img src="${b.image}" class="card-img-top" alt="${b.brand} ${b.modelName}">
                <div class="card-body">
                    <h5 class="card-title">${b.brand} ${b.modelName}</h5>
                    <p class="text-muted">💰 ${b.price} | ⚡ ${b.mileage}</p>
                    <p>${b.description}</p>
<a href="BikeDetailsServlet?bikeId=${b.modelName}" class="btn btn-block">View Details</a>

                </div>
            </div>
        </c:forEach>
    </div>
</section>
</c:if>

<!-- 🔍 BROWSE SECTION -->
<section id="browse" class="browse-section py-5" style="background: linear-gradient(135deg, #e9f0ff, #f9fcff);">
    <div class="container text-center">
        <h2 class="mb-5 fw-bold" style="color:#1e2a38;">
            <span>🔍</span> Browse Bikes
        </h2>
        <div class="row justify-content-center">
            
            <!-- Browse by Brand -->
            <div class="col-lg-6 col-md-12 mb-5">
                <h4 class="mb-4 fw-semibold" style="color:#222;">Browse by Brand</h4>
                <div class="row g-4 justify-content-center">
                    <c:forEach var="brand" items="${['Honda','Yamaha','RoyalEnfield','TVS','Hero','Bajaj']}">
                        <div class="col-md-6 col-sm-6">
                            <a href="BrandServlet?brand=${brand}" class="text-decoration-none">
                                <div class="card brand-card border-0 shadow-sm h-100">
                                    <img src="./images/${brand}.png" class="card-img-top" alt="${brand}">
                                    <div class="card-body">
                                        <h6 class="mb-0 fw-semibold text-dark">${brand}</h6>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- Browse by Budget -->
           <!-- 🔍 BROWSE BY BUDGET SECTION -->
<div class="col-lg-6 col-md-12 mb-5">
    <h4 class="mb-4 fw-semibold" style="color:#222;">Browse by Budget</h4>
    <div class="row g-4 justify-content-center">

        <c:forEach var="range" items="${['70000-90000','90000-110000','110000-130000','130000-150000','150000-200000','200000-300000']}">
            <div class="col-md-6 col-sm-6">
                <a href="BudgetServlet?range=${range}" class="text-decoration-none">
                    <div class="budget-card border-0 shadow-sm text-center d-flex flex-column align-items-center justify-content-center">
                        <div class="budget-icon mb-2">
                            <c:choose>
                                <c:when test="${range=='70000-90000'}"></c:when>
                                <c:when test="${range=='90000-110000'}"></c:when>
                                <c:when test="${range=='110000-130000'}"></c:when>
                                <c:when test="${range=='130000-150000'}"></c:when>
                                <c:when test="${range=='150000-200000'}"></c:when>
                                <c:when test="${range=='200000-300000'}"></c:when>
                            </c:choose>
                        </div>
                        <h6 class="fw-semibold m-0 text-dark">
                            <c:choose>
                                <c:when test="${range=='70000-90000'}">₹70000 - ₹90000</c:when>
                                <c:when test="${range=='90000-110000'}">₹90000 - ₹110000</c:when>
                                <c:when test="${range=='110000-130000'}">₹110000 - ₹130000</c:when>
                                <c:when test="${range=='130000-150000'}">₹130000 - ₹150000</c:when>
                                <c:when test="${range=='150000-200000'}">₹150000 - ₹200000</c:when>
                                <c:when test="${range=='200000-300000'}">₹200000+</c:when>
                            </c:choose>
                        </h6>
                    </div>
                </a>
            </div>
        </c:forEach>

    </div>
</div>


        </div>
    </div>
</section>



<!-- 💬 REVIEW SECTION -->
<section id="review" class="py-5 bg-white">
  <div class="container text-center">
    <h2 class="mb-4">User Reviews</h2>

    <div class="review-cards">
    <c:choose>
        <c:when test="${empty reviews}">
            <p>No reviews yet. Be the first to add one!</p>
        </c:when>
        <c:otherwise>
            <c:forEach var="r" items="${reviews}">
                <div class="review-card">
                    <h5>${r.username}</h5>
                    <p>${r.comment}</p>
                    <p>Rating: ${r.rating} ⭐</p>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

    <div class="col-md-6 mx-auto review-form mt-5">
      <h4 class="text-dark mb-3">Add Your Review</h4>
      <form action="AddReviewServlet" method="post">
          <input type="text" name="username" class="form-control mb-3" placeholder="Your Name" required>
          <textarea name="comment" class="form-control mb-3" rows="3" placeholder="Your Review" required></textarea>
          <select name="rating" class="form-control mb-3" required>
              <option value="">Select Rating</option>
              <option value="1">1 ⭐</option>
              <option value="2">2 ⭐</option>
              <option value="3">3 ⭐</option>
              <option value="4">4 ⭐</option>
              <option value="5">5 ⭐</option>
          </select>
          <button type="submit" class="btn btn-gradient btn-block" style="background:linear-gradient(45deg,#ff416c,#ff4b2b);color:white;">Submit</button>
      </form>
    </div>
  </div>
</section>

<!-- 📞 CONTACT SECTION -->
<section id="contact">
    <div class="container">
        <h2>📞 Contact Us</h2>
        <div class="contact-container">
            <form class="contact-form" action="ContactServlet" method="post">
                <input type="text" name="name" placeholder="Your Name" required>
                <input type="email" name="email" placeholder="Your Email" required>
                <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
                <button type="submit">Send Message</button>
            </form>
        </div>
    </div>
</section>

<!-- ⚙️ FOOTER -->
<footer>
    <div class="footer-container">
        <div class="footer-column">
            <h5>BikeBazzar</h5>
            <p>Find, compare, and book your dream bike with confidence. Explore the latest bikes, read user reviews, and ride with style.</p>
        </div>

        <div class="footer-column">
            <h5>Quick Links</h5>
            <a href="#featured">Featured Bikes</a>
            <a href="#latest">Latest Bikes</a>
            <a href="#ebike">E-Bikes</a>
            <a href="#review">User Reviews</a>
            <a href="#contact">Contact Us</a>
        </div>

        <div class="footer-column">
            <h5>Contact & Follow</h5>
            <p>Email: support@bikebazzar.com</p>
            <p>Phone: +91 98765 43210</p>
            <div class="social-icons mt-2">
                <a href="#" target="_blank"><i class="fab fa-facebook-f"></i> Facebook</a>
                <a href="#" target="_blank"><i class="fab fa-instagram"></i> Instagram</a>
                <a href="#" target="_blank"><i class="fab fa-youtube"></i> YouTube</a>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <p>© 2025 BikeBazzar. All Rights Reserved.</p>
    </div>
</footer>

<script>
  // Bike scroll drag
  document.querySelectorAll('.bike-scroll').forEach(section => {
      let isDown = false, startX, scrollLeft;
      section.addEventListener('mousedown', e => { isDown = true; startX = e.pageX - section.offsetLeft; scrollLeft = section.scrollLeft; });
      section.addEventListener('mouseleave', () => isDown = false);
      section.addEventListener('mouseup', () => isDown = false);
      section.addEventListener('mousemove', e => {
          if(!isDown) return;
          e.preventDefault();
          const x = e.pageX - section.offsetLeft;
          const walk = (x - startX) * 2; 
          section.scrollLeft = scrollLeft - walk;
      });
  });

  // Navbar scroll effect
  $(window).scroll(function() {
      if ($(this).scrollTop() > 50) $('.navbar').addClass('scrolled');
      else $('.navbar').removeClass('scrolled');
  });
</script>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
