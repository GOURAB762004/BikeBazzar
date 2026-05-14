package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class BudgetServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String range = request.getParameter("range");
        if (range == null || !range.contains("-")) {
            response.sendRedirect("Home.jsp");
            return;
        }

        // 🟢 Extract minimum and maximum price range
        String[] parts = range.split("-");
        double min = Double.parseDouble(parts[0].trim());
        double max = Double.parseDouble(parts[1].trim());

        List<Bike> bikes = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            // 🟢 Select from the correct table and use price conversion safely
            String query = "SELECT * FROM BikeDetails WHERE TO_NUMBER(REGEXP_REPLACE(price, '[^0-9]', '')) BETWEEN ? AND ?";


            PreparedStatement ps = conn.prepareStatement(query);
            ps.setDouble(1, min);
            ps.setDouble(2, max);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("bike_id");
                String brand = rs.getString("brand");
                String modelName = rs.getString("model_name");
                String image = rs.getString("bike_picture");
                String price = rs.getString("price");
                String mileage = rs.getString("mileage");
                String description = rs.getString("description");
                String category = rs.getString("category");
                int engineCC = rs.getInt("engine_cc");
                int torque = rs.getInt("torque_nm");
                int kerbWeight = rs.getInt("kerb_weight_kg");
                int power = rs.getInt("power_ps");
                String brakes = rs.getString("brakes");

                Bike bike = new Bike(id, brand, modelName, image, price, mileage,
                        description, category, engineCC, torque, kerbWeight, power, brakes);

                bikes.add(bike);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("BudgetServlet - Range: " + range + " | Bikes found: " + bikes.size());

        // 🟢 Send data to JSP
        request.setAttribute("range", range);
        request.setAttribute("bikes", bikes);
        RequestDispatcher rd = request.getRequestDispatcher("budget.jsp");
        rd.forward(request, response);
    }
}
