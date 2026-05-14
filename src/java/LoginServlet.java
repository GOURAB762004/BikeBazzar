import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:XE", "system", "gourab");

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name");

                // ✅ Create session and store user
                HttpSession session = req.getSession();
                session.setAttribute("user", name);

                // ✅ Redirect to home
               res.sendRedirect("HomePageBikeServlet");

            } else {
                out.println("<script>alert('Invalid Email or Password'); window.location='Login.jsp';</script>");
            }

            con.close();
        } catch (Exception e) {
            out.println("<html><body><h3>Error: " + e + "</h3></body></html>");
        }
    }
}
