import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        // Invalidate the current session
        HttpSession session = req.getSession(false); // false → don’t create if not exists
        if (session != null) {
            session.invalidate();
        }

        // Redirect to login page
        res.sendRedirect("HomePage.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        doGet(req, res); // Handle both GET and POST
    }
}
