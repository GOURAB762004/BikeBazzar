import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;   // Correct import

public class SignupServlet extends HttpServlet {
    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {
        
        res.setContentType("text/html");
        PrintWriter pw1 = res.getWriter();
        
        // Fetching form data
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:XE","system","gourab");
            
            Statement stmt = con.createStatement();

            // Corrected Insert Query
            String q1 = "INSERT INTO users VALUES (3, '" + name + "','" + email + "','" + password + "')";



            int x = stmt.executeUpdate(q1);
            
            if (x > 0) {
                pw1.println("<html><body bgcolor='lightgreen'>Registration Success <br>"
                        + "<a href='Login.jsp'>Goto Login page</a></body></html>");
            } else {
                pw1.println("<html><body><h3>Insert Unsuccessful</h3></body></html>");
            }
            con.close();
        } catch(Exception e) {
            pw1.println("<html><body><h3>Error: " + e + "</h3></body></html>");
        }
    }
}