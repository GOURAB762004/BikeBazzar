package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteReviewServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reviewId = request.getParameter("review_id");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            PreparedStatement ps = conn.prepareStatement("DELETE FROM reviews WHERE id = ?");
            ps.setInt(1, Integer.parseInt(reviewId));
            ps.executeUpdate();

            ps.close();
            conn.close();

            response.sendRedirect("ManageReviewsServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
