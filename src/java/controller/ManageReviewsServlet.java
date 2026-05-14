package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;

public class ManageReviewsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> reviewsList = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");

            PreparedStatement ps = conn.prepareStatement(
                "SELECT id, username, review_comment, rating, created_at FROM reviews ORDER BY created_at DESC"
            );

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> rev = new HashMap<>();
                rev.put("review_id", rs.getInt("id")); // map id column to review_id
                rev.put("username", rs.getString("username"));
                rev.put("comment", rs.getString("review_comment"));
                rev.put("rating", rs.getInt("rating"));
                rev.put("created_at", rs.getTimestamp("created_at"));
                reviewsList.add(rev);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
            return;
        }

        request.setAttribute("reviewsList", reviewsList);
        RequestDispatcher rd = request.getRequestDispatcher("manageReviews.jsp");
        rd.forward(request, response);
    }
}
