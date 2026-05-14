package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateBikeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bikeId = Integer.parseInt(request.getParameter("bikeId"));
        String brand = request.getParameter("brand");
        String modelName = request.getParameter("modelName");
        String image = request.getParameter("image");
        String price = request.getParameter("price");
        String mileage = request.getParameter("mileage");
        int engineCC = Integer.parseInt(request.getParameter("engineCC"));
        int power = Integer.parseInt(request.getParameter("power"));
        int torque = Integer.parseInt(request.getParameter("torque"));
        int kerbWeight = Integer.parseInt(request.getParameter("kerbWeight"));
        String brakes = request.getParameter("brakes");
        String description = request.getParameter("description");
        String category = request.getParameter("category");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
            );

            String sql = "UPDATE BikeDetails SET brand=?, model_name=?, bike_picture=?, price=?, mileage=?, " +
                         "engine_cc=?, power_ps=?, torque_nm=?, kerb_weight_kg=?, brakes=?, description=?, category=? " +
                         "WHERE bike_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, brand);
            ps.setString(2, modelName);
            ps.setString(3, image);
            ps.setString(4, price);
            ps.setString(5, mileage);
            ps.setInt(6, engineCC);
            ps.setInt(7, power);
            ps.setInt(8, torque);
            ps.setInt(9, kerbWeight);
            ps.setString(10, brakes);
            ps.setString(11, description);
            ps.setString(12, category);
            ps.setInt(13, bikeId);

            int updated = ps.executeUpdate();
            ps.close();
            con.close();

            if (updated > 0) {
                response.sendRedirect("ViewAllBikesServlet");
            } else {
                response.getWriter().println("<h3 style='color:red;'>Error: Could not update bike!</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
