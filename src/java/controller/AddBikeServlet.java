package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddBikeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get parameters from form
        String brand = request.getParameter("brand");
        String model = request.getParameter("model_name");
        String image = request.getParameter("bike_picture");
        String price = request.getParameter("price");
        String mileage = request.getParameter("mileage");
        String engine = request.getParameter("engine_cc");
        String power = request.getParameter("power_ps");
        String torque = request.getParameter("torque_nm");
        String weight = request.getParameter("kerb_weight_kg");
        String brakes = request.getParameter("brakes");
        String desc = request.getParameter("description");
        String category = request.getParameter("category");

        try {
            // Load driver and connect
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            // Correct column names as per your table
            String sql = "INSERT INTO BikeDetails(brand, model_name, bike_picture, price, "
                       + "mileage, engine_cc, power_ps, torque_nm, kerb_weight_kg, brakes, "
                       + "description, category) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, brand);
            ps.setString(2, model);
            ps.setString(3, image);
            ps.setString(4, price);
            ps.setString(5, mileage);
            ps.setString(6, engine);
            ps.setString(7, power);
            ps.setString(8, torque);
            ps.setString(9, weight);
            ps.setString(10, brakes);
            ps.setString(11, desc);
            ps.setString(12, category);
            ps.executeUpdate();

            con.close();

            // Redirect to list page after adding
            response.sendRedirect("ViewAllBikesServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
