package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class BikeDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String modelName = request.getParameter("bikeId"); // parameter from URL

        if (modelName == null || modelName.trim().isEmpty()) {
            response.sendRedirect("Home.jsp");
            return;
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM BikeDetails WHERE model_name = ?");
            ps.setString(1, modelName);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Bike bike = new Bike();
                bike.setId(rs.getInt("bike_id"));
                bike.setBrand(rs.getString("brand"));
                bike.setModelName(rs.getString("model_name"));
                bike.setImage(rs.getString("bike_picture"));
                bike.setPrice(rs.getString("price"));
                bike.setMileage(rs.getString("mileage"));
                bike.setDescription(rs.getString("description"));
                bike.setCategory(rs.getString("category"));
                bike.setEngineCC(rs.getInt("engine_cc"));
                bike.setTorque(rs.getInt("torque_nm"));
                bike.setKerbWeight(rs.getInt("kerb_weight_kg"));
                bike.setPower(rs.getInt("power_ps"));
                bike.setBrakes(rs.getString("brakes"));

                request.setAttribute("bike", bike);
                RequestDispatcher rd = request.getRequestDispatcher("bikeDetails.jsp");
                rd.forward(request, response);
            } else {
                // Bike not found → redirect to home
                response.sendRedirect("Home.jsp");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
