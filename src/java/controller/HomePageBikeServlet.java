package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class HomePageBikeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Map<String, List<Bike>> bikeMap = new HashMap<>();
        bikeMap.put("features", new ArrayList<>());
        bikeMap.put("Latest", new ArrayList<>());
        bikeMap.put("E BIKES", new ArrayList<>());
        bikeMap.put("ALL BIKES", new ArrayList<>());

        List<Map<String, Object>> reviews = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
            );

            PreparedStatement psBike = conn.prepareStatement("SELECT * FROM BikeDetails");
            ResultSet rsBike = psBike.executeQuery();

            while (rsBike.next()) {
                int id = rsBike.getInt("bike_id");
                String brand = rsBike.getString("brand");
                String modelName = rsBike.getString("model_name");
                String image = rsBike.getString("bike_picture");
                String price = rsBike.getString("price");
                int engineCC = rsBike.getInt("engine_cc");
                int torque = rsBike.getInt("torque_nm");
                int kerbWeight = rsBike.getInt("kerb_weight_kg");
                String mileage = rsBike.getString("mileage");
                int power = rsBike.getInt("power_ps");
                String brakes = rsBike.getString("brakes");
                String description = rsBike.getString("description");
                String category = rsBike.getString("category");

                Bike bike = new Bike(id, brand, modelName, image, price, mileage, description, category,
                                     engineCC, torque, kerbWeight, power, brakes);

                // Correct category mapping
                if (category != null) {
                    switch (category.toLowerCase()) {
                        case "features":
                            bikeMap.get("features").add(bike);
                            break;
                        case "latest":
                            bikeMap.get("Latest").add(bike);
                            break;
                        case "e bikes":
                        case "ebikes":
                            bikeMap.get("E BIKES").add(bike);
                            break;
                        default:
                            break;
                    }
                }

                bikeMap.get("ALL BIKES").add(bike);
            }

            rsBike.close();
            psBike.close();

            // Reviews
            PreparedStatement psReview = conn.prepareStatement(
                "SELECT username, review_comment, rating, created_at FROM reviews ORDER BY created_at DESC"
            );
            ResultSet rsReview = psReview.executeQuery();
            while (rsReview.next()) {
                Map<String, Object> rev = new HashMap<>();
                rev.put("username", rsReview.getString("username"));
                rev.put("comment", rsReview.getString("review_comment"));
                rev.put("rating", rsReview.getInt("rating"));
                reviews.add(rev);
            }

            rsReview.close();
            psReview.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("bikeMap", bikeMap);
        request.setAttribute("reviews", reviews);
        RequestDispatcher rd = request.getRequestDispatcher("Home.jsp");
        rd.forward(request, response);
    }
}
