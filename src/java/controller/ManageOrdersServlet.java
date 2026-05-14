package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;

public class ManageOrdersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> orders = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM bike_orders ORDER BY order_id DESC");

            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("order_id", rs.getInt("order_id"));
                order.put("customer_name", rs.getString("customer_name"));
                order.put("email", rs.getString("email"));
                order.put("phone", rs.getString("phone"));
                order.put("address", rs.getString("address"));
                order.put("city", rs.getString("city"));
                order.put("pincode", rs.getString("pincode"));
                order.put("bike_name", rs.getString("bike_name"));
                order.put("bike_price", rs.getInt("bike_price"));
                order.put("visit_date", rs.getDate("visit_date"));
                order.put("status", rs.getString("status"));
                orders.add(order);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
            return;
        }

        request.setAttribute("ordersList", orders);
        RequestDispatcher rd = request.getRequestDispatcher("manageOrders.jsp");
        rd.forward(request, response);
    }
}
