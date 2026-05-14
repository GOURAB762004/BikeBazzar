package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class SearchServlet1 extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String query = request.getParameter("query");
        List<Bike> searchResults = new ArrayList<>();

        if (query != null && !query.trim().isEmpty()) {
            try {
                // Load Oracle Driver
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

                // 🟢 Search by brand, model name, or category (case-insensitive)
                String sql = "SELECT * FROM BikeDetails WHERE LOWER(brand) LIKE ? OR LOWER(model_name) LIKE ? OR LOWER(category) LIKE ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, "%" + query.toLowerCase() + "%");
                ps.setString(2, "%" + query.toLowerCase() + "%");
                ps.setString(3, "%" + query.toLowerCase() + "%");

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    int id = rs.getInt("bike_id");
                    String brand = rs.getString("brand");
                    String modelName = rs.getString("model_name");
                    String name = brand + " " + modelName; // ✅ Combine brand & model name
                    String image = rs.getString("bike_picture");
                    String price = String.valueOf(rs.getDouble("price"));
                    String mileage = String.valueOf(rs.getDouble("mileage"));
                    String description = rs.getString("description");
                    String category = rs.getString("category");
                    int engineCC = rs.getInt("engine_cc");
                    int torque = rs.getInt("torque_nm");
                    int kerbWeight = rs.getInt("kerb_weight_kg");
                    int power = rs.getInt("power_ps");
                    String brakes = rs.getString("brakes");

                    Bike bike = new Bike(id, brand, modelName, image, price, mileage, description, category,
                                     engineCC, torque, kerbWeight, power, brakes);
                    searchResults.add(bike);
                }

                rs.close();
                ps.close();
                conn.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // 🟢 Set attributes and forward to JSP
        request.setAttribute("searchResults", searchResults);
        request.setAttribute("query", query);
        RequestDispatcher rd = request.getRequestDispatcher("searchResults.jsp");
        rd.forward(request, response);
    }
}
