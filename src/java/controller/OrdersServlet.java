package controller;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class OrdersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab"
            );

            // ✅ Fetch all orders (you can later filter by user/email)
            String sql = "SELECT * FROM bike_orders ORDER BY order_id DESC";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();

            List<Map<String, Object>> orders = new ArrayList<>();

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

            request.setAttribute("orders", orders);
            RequestDispatcher rd = request.getRequestDispatcher("orders.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (rs != null) rs.close(); if (ps != null) ps.close(); if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
