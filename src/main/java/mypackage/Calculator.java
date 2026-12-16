package mypackage;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class Calculator extends HttpServlet
{
	public long addFucn(long first, long second){
		return first+second;
	}
	
	public long subFucn(long first, long second){
		return first-second;
	}
	
	public long mulFucn(long first, long second){
		return first*second;
	}
	
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String firstValue = request.getParameter("n1");
        String secondValue = request.getParameter("n2");
        long first;
        long second;

        try {
            if (firstValue == null || secondValue == null
                    || firstValue.trim().isEmpty() || secondValue.trim().isEmpty()) {
                throw new NumberFormatException();
            }
            first = Long.parseLong(firstValue.trim());
            second = Long.parseLong(secondValue.trim());
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("<h1>Invalid input</h1>");
            out.println("<p>Please enter two integers.</p>");
            includeIndex(request, response);
            return;
        }

        String operation = request.getParameter("operation");
        if ("add".equals(operation) || request.getParameter("r1") != null) {
            out.println("<h1>Addition</h1>" + addFucn(first, second));
        } else if ("sub".equals(operation) || request.getParameter("r2") != null) {
            out.println("<h1>Subtraction</h1>" + subFucn(first, second));
        } else if ("mul".equals(operation) || request.getParameter("r3") != null) {
            out.println("<h1>Multiplication</h1>" + mulFucn(first, second));
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("<h1>Operation required</h1>");
            out.println("<p>Please select an operation.</p>");
        }

        includeIndex(request, response);
    }

    private void includeIndex(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
        rd.include(request, response);
    }
}
