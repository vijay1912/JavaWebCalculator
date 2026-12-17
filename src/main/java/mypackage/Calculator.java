package mypackage;

import java.io.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.*;
import javax.servlet.http.*;

public class Calculator extends HttpServlet
{
    private static final Logger LOGGER = Logger.getLogger(Calculator.class.getName());

    @Override
    public void init() throws ServletException {
        super.init();
        LOGGER.info("Calculator servlet initialized.");
    }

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
        LOGGER.fine("Received standard calculator request.");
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
            LOGGER.warning("Rejected calculator request: invalid integer input.");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("<h1>Invalid input</h1>");
            out.println("<p>Please enter two integers.</p>");
            includeIndex(request, response);
            return;
        }

        String operation = request.getParameter("operation");
        if ("add".equals(operation) || request.getParameter("r1") != null) {
            LOGGER.info("Processed addition request.");
            out.println("<h1>Addition</h1>" + addFucn(first, second));
        } else if ("sub".equals(operation) || request.getParameter("r2") != null) {
            LOGGER.info("Processed subtraction request.");
            out.println("<h1>Subtraction</h1>" + subFucn(first, second));
        } else if ("mul".equals(operation) || request.getParameter("r3") != null) {
            LOGGER.info("Processed multiplication request.");
            out.println("<h1>Multiplication</h1>" + mulFucn(first, second));
        } else {
            LOGGER.warning("Rejected calculator request: missing or unsupported operation.");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("<h1>Operation required</h1>");
            out.println("<p>Please select an operation.</p>");
        }

        includeIndex(request, response);
    }

    private void includeIndex(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
            rd.include(request, response);
        } catch (ServletException | IOException e) {
            LOGGER.log(Level.SEVERE, "Failed to render calculator page.", e);
            throw e;
        }
    }
}
