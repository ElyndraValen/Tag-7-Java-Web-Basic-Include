package com.fleetdata.controller;

import com.fleetdata.wrapper.ParameterRequestWrapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/** Technik #5: Include mit Request-Wrapping. */
@WebServlet("/wrapper")
public class WrapperDemoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html><html lang=\"de\"><head><meta charset=\"UTF-8\">"
                + "<title>Request-Wrapping</title></head><body>");
        out.println("<h2>Technik #5: Include mit Request-Wrapping</h2>");

        ParameterRequestWrapper wrapper = new ParameterRequestWrapper(request);
        wrapper.addParameter("customParam", "value");
        request.getRequestDispatcher("/WEB-INF/includes/include.jsp").include(wrapper, response);

        out.println("</body></html>");
    }
}
