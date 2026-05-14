package controller;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ConfirmOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("customerName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");
        String bikeName = request.getParameter("bikeName");
        String price = request.getParameter("price");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            String sql = "INSERT INTO bike_orders (customer_name, email, phone, address, city, pincode, bike_name, bike_price, visit_date, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, SYSDATE + 2, 'Scheduled')";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, city);
            ps.setString(6, pincode);
            ps.setString(7, bikeName);
            ps.setInt(8, Integer.parseInt(price));

            ps.executeUpdate();

            request.setAttribute("bikeName", bikeName);
            request.setAttribute("price", price);
            request.setAttribute("name", name);

            RequestDispatcher rd = request.getRequestDispatcher("orderSuccess.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); if (conn != null) conn.close(); } catch (Exception ex) { }
        }
    }
}
