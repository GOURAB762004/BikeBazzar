package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import newpackage.Bike;

public class BookOrderServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String bikeName = request.getParameter("bikeName");
        String price = request.getParameter("price");

        request.setAttribute("bikeName", bikeName);
        request.setAttribute("price", price);

        RequestDispatcher rd = request.getRequestDispatcher("bookOrder.jsp");
        rd.forward(request, response);
    }
}
