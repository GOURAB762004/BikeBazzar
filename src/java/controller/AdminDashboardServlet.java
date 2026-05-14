package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check if admin is logged in
        if (session == null || session.getAttribute("adminEmail") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        // Optionally, you can fetch stats from DB and set as request attributes
        // e.g., total bikes, total users, total orders, etc.

        RequestDispatcher rd = request.getRequestDispatcher("adminDashboard.jsp");
        rd.forward(request, response);
    }
}
