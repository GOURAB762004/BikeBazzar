package controller;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddReviewServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String comment = request.getParameter("comment");
        String ratingStr = request.getParameter("rating");

        if(username == null || comment == null || ratingStr == null) {
            response.sendRedirect("HomePageBikeServlet?reviewError=true");
            return;
        }

        int rating = Integer.parseInt(ratingStr);

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection conn = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:xe", "system", "gourab");
                 PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO reviews (id, username, review_comment, rating, created_at) " +
                    "VALUES (reviews_seq.NEXTVAL, ?, ?, ?, SYSTIMESTAMP)"
                 )) {

                ps.setString(1, username);
                ps.setString(2, comment);
                ps.setInt(3, rating);

                int inserted = ps.executeUpdate();
                System.out.println("Rows inserted: " + inserted);
            }

            response.sendRedirect("HomePageBikeServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("HomePageBikeServlet?reviewError=true");
        }
    }
}
