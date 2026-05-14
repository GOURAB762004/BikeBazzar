package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;

import newpackage.Bike;

  // ✅ Add this annotation
public class ViewAllBikesServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Bike> bikes = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM BikeDetails ORDER BY bike_id DESC");

            while (rs.next()) {
                Bike b = new Bike();
                b.setId(rs.getInt("bike_id"));
                b.setBrand(rs.getString("brand"));
                b.setModelName(rs.getString("model_name"));
                b.setImage(rs.getString("bike_picture"));
                b.setPrice(rs.getString("price"));
                b.setMileage(rs.getString("mileage"));
                bikes.add(b);
            }

            rs.close();
            st.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
            return;
        }

        request.setAttribute("bikeList", bikes);
        RequestDispatcher rd = request.getRequestDispatcher("viewAllBikes.jsp");
        rd.forward(request, response);
    }
}
