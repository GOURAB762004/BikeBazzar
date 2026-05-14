package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class BrandServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String brand = request.getParameter("brand");
        List<Bike> bikes = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            // Updated to match BikeDetails table and separate brand/modelName
            String query = "SELECT * FROM BikeDetails WHERE LOWER(brand) = LOWER(?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, brand);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("bike_id");
                String modelName = rs.getString("model_name");
                String image = rs.getString("bike_picture");
                String price = rs.getString("price");
                int engineCC = rs.getInt("engine_cc");
                int torque = rs.getInt("torque_nm");
                int kerbWeight = rs.getInt("kerb_weight_kg");
                String mileage = rs.getString("mileage");
                int power = rs.getInt("power_ps");
                String brakes = rs.getString("brakes");
                String description = rs.getString("description");
                String category = rs.getString("category");

                Bike bike = new Bike(id, brand, modelName, image, price, mileage, description, category,
                                     engineCC, torque, kerbWeight, power, brakes);

                bikes.add(bike);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("BrandServlet - Brand: " + brand + " | Bikes found: " + bikes.size());

        request.setAttribute("brand", brand);
        request.setAttribute("bikes", bikes);
        RequestDispatcher rd = request.getRequestDispatcher("brand.jsp");
        rd.forward(request, response);
    }
}
