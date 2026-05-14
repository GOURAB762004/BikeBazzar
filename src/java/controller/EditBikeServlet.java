package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import newpackage.Bike;

public class EditBikeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bikeIdStr = request.getParameter("id");
        if (bikeIdStr == null) {
            response.sendRedirect("AdminDashboardServlet");
            return;
        }

        int bikeId = Integer.parseInt(bikeIdStr);

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
            );

            PreparedStatement ps = con.prepareStatement("SELECT * FROM BikeDetails WHERE bike_id = ?");
            ps.setInt(1, bikeId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Bike bike = new Bike();
                bike.setId(rs.getInt("bike_id"));
                bike.setBrand(rs.getString("brand"));
                bike.setModelName(rs.getString("model_name"));
                bike.setImage(rs.getString("bike_picture"));
                bike.setPrice(rs.getString("price"));
                bike.setMileage(rs.getString("mileage"));
                bike.setEngineCC(rs.getInt("engine_cc"));
                bike.setTorque(rs.getInt("torque_nm"));
                bike.setKerbWeight(rs.getInt("kerb_weight_kg"));
                bike.setPower(rs.getInt("power_ps"));
                bike.setBrakes(rs.getString("brakes"));
                bike.setDescription(rs.getString("description"));
                bike.setCategory(rs.getString("category"));

                request.setAttribute("bike", bike);
                RequestDispatcher rd = request.getRequestDispatcher("updateBike.jsp");
                rd.forward(request, response);
            } else {
                response.sendRedirect("AdminDashboardServlet");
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
