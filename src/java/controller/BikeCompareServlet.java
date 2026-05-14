package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class BikeCompareServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String[] selectedBikes = request.getParameterValues("selectedBikes");
        String bike1Name = null;
        String bike2Name = null;

        // If selectedBikes from checkboxes exist, use them
        if(selectedBikes != null && selectedBikes.length == 2){
            bike1Name = selectedBikes[0];
            bike2Name = selectedBikes[1];
        } else {
            // fallback to URL parameters
            bike1Name = request.getParameter("bike1");
            bike2Name = request.getParameter("bike2");
        }

        if(bike1Name == null || bike2Name == null){
            // Default bikes if nothing selected
            bike1Name = "Royal Enfield Classic 350";
            bike2Name = "Jawa 42";
        }

        Map<String,Object> bike1 = new HashMap<>();
        Map<String,Object> bike2 = new HashMap<>();

        try{
            // Load Oracle driver
            Class.forName("oracle.jdbc.driver.OracleDriver");
            // Connect to database
            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
            );

            String sql = "SELECT * FROM BikeDetails WHERE model_name=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            // Fetch Bike 1
            ps.setString(1, bike1Name);
            ResultSet rs1 = ps.executeQuery();
            if(rs1.next()){
                bike1.put("brand", rs1.getString("brand"));
                bike1.put("model_name", rs1.getString("model_name"));
                bike1.put("bike_picture", rs1.getString("bike_picture"));
                bike1.put("price", rs1.getInt("price"));
                bike1.put("engine_cc", rs1.getInt("engine_cc"));
                bike1.put("torque_nm", rs1.getInt("torque_nm"));
                bike1.put("kerb_weight_kg", rs1.getInt("kerb_weight_kg"));
                bike1.put("mileage", rs1.getInt("mileage"));
                bike1.put("power_ps", rs1.getInt("power_ps"));
                bike1.put("brakes", rs1.getString("brakes"));
                bike1.put("description", rs1.getString("description"));
            }

            // Fetch Bike 2
            ps.setString(1, bike2Name);
            ResultSet rs2 = ps.executeQuery();
            if(rs2.next()){
                bike2.put("brand", rs2.getString("brand"));
                bike2.put("model_name", rs2.getString("model_name"));
                bike2.put("bike_picture", rs2.getString("bike_picture"));
                bike2.put("price", rs2.getInt("price"));
                bike2.put("engine_cc", rs2.getInt("engine_cc"));
                bike2.put("torque_nm", rs2.getInt("torque_nm"));
                bike2.put("kerb_weight_kg", rs2.getInt("kerb_weight_kg"));
                bike2.put("mileage", rs2.getInt("mileage"));
                bike2.put("power_ps", rs2.getInt("power_ps"));
                bike2.put("brakes", rs2.getString("brakes"));
                bike2.put("description", rs2.getString("description"));
            }

            rs1.close();
            rs2.close();
            ps.close();
            conn.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        // Set attributes and forward to comparison details page
        request.setAttribute("bike1", bike1);
        request.setAttribute("bike2", bike2);
        RequestDispatcher rd = request.getRequestDispatcher("bikeComparisonDetails.jsp");
        rd.forward(request, response);
    }
}
