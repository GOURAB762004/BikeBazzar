<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Bikes to Compare | BikeBazzar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Modern background with gradient + abstract shapes */
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 50px 0 80px 0;
            background: linear-gradient(135deg, #e0f7fa, #fce4ec);
            background-attachment: fixed;
            position: relative;
        }

        body::before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle at center, rgba(255,255,255,0.1) 0%, transparent 70%), repeating-radial-gradient(circle, rgba(255,255,255,0.05) 0, rgba(255,255,255,0) 50px);
            z-index: 0;
        }

        .container {
            position: relative;
            z-index: 1;
        }

        h2 {
            font-weight: 700;
            color: #333;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.1);
        }

        .bike-card {
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 30px rgba(0,0,0,0.08);
            margin-bottom: 30px;
            background: #ffffffcc; /* Slight transparency to show background */
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .bike-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        .bike-card img {
            height: 200px;
            object-fit: cover;
            width: 100%;
        }

        .card-body {
            text-align: center;
            padding: 20px;
        }

        .bike-name {
            font-weight: 700;
            font-size: 1.2rem;
            margin-bottom: 8px;
            color: #222;
        }

        .bike-price {
            font-weight: 600;
            color: #ff4b2b;
            margin-bottom: 15px;
        }

        .form-check-label {
            font-weight: 500;
            user-select: none;
        }

        .btn-compare {
            background: linear-gradient(135deg,#ff416c,#ff4b2b);
            color: #fff;
            border: none;
            border-radius: 50px;
            padding: 12px 35px;
            font-weight: 600;
            font-size: 1rem;
            box-shadow: 0 5px 15px rgba(255,65,108,0.3);
            transition: 0.3s;
        }

        .btn-compare:hover {
            background: linear-gradient(135deg,#ff4b2b,#ff416c);
            box-shadow: 0 5px 20px rgba(255,65,108,0.4);
        }

        .form-check-input:checked + .form-check-label::before {
            background: linear-gradient(135deg,#ff416c,#ff4b2b);
            border-color: #ff4b2b;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 class="text-center mb-5">Select Two Bikes to Compare</h2>
    <form action="BikeCompareServlet" method="get" id="compareForm">
        <div class="row">
            <%
                List<Map<String,Object>> bikes = new ArrayList<>();
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    Connection conn = DriverManager.getConnection(
                        "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
                    );
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM BikeDetails ORDER BY brand, model_name");

                    while(rs.next()) {
                        Map<String,Object> bike = new HashMap<>();
                        bike.put("brand", rs.getString("brand"));
                        bike.put("model_name", rs.getString("model_name"));
                        bike.put("bike_picture", rs.getString("bike_picture"));
                        bike.put("price", rs.getInt("price"));
                        bikes.add(bike);
                    }

                    rs.close();
                    st.close();
                    conn.close();
                } catch(Exception e) {
                    out.println("<div class='col-12'><p class='text-center text-danger'>Error: " + e.getMessage() + "</p></div>");
                    e.printStackTrace();
                }

                if(bikes.isEmpty()) {
                    out.println("<div class='col-12'><p class='text-center text-danger'>No bikes found in database!</p></div>");
                } else {
                    for(Map<String,Object> bike : bikes) {
            %>
            <div class="col-md-4 col-sm-6">
                <div class="bike-card">
                    <img src="<%=bike.get("bike_picture")%>" alt="<%=bike.get("model_name")%>">
                    <div class="card-body">
                        <div class="bike-name"><%=bike.get("brand")%> <%=bike.get("model_name")%></div>
                        <div class="bike-price">₹<%=bike.get("price")%></div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="selectedBikes" value="<%=bike.get("model_name")%>" onchange="limitSelection(this)" id="bike_<%=bike.get("model_name")%>">
                            <label class="form-check-label" for="bike_<%=bike.get("model_name")%>">Select for Comparison</label>
                        </div>
                    </div>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>
        <div class="text-center mt-4">
            <button type="submit" class="btn btn-compare">Compare Selected Bikes</button>
        </div>
    </form>
</div>

<script>
    function limitSelection(checkbox) {
        const checked = document.querySelectorAll('input[name="selectedBikes"]:checked');
        if (checked.length > 2) {
            checkbox.checked = false;
            alert("You can only select 2 bikes to compare at a time.");
        }
    }

    document.getElementById('compareForm').addEventListener('submit', function(e){
        const selected = document.querySelectorAll('input[name="selectedBikes"]:checked');
        if(selected.length !== 2){
            e.preventDefault();
            alert("Please select exactly 2 bikes to compare.");
        } else {
            const form = e.target;
            const bike1 = document.createElement('input');
            bike1.type = 'hidden';
            bike1.name = 'bike1';
            bike1.value = selected[0].value;
            form.appendChild(bike1);

            const bike2 = document.createElement('input');
            bike2.type = 'hidden';
            bike2.name = 'bike2';
            bike2.value = selected[1].value;
            form.appendChild(bike2);

            selected.forEach(input => input.disabled = true);
        }
    });
</script>
</body>
</html>
