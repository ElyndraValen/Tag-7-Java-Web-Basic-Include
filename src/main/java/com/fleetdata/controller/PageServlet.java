package com.fleetdata.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Set;

@WebServlet("/page")
public class PageServlet extends HttpServlet {

    /** Nur diese Layouts dürfen per ?layout= gewählt werden (kein Pfad aus User-Input!). */
    static final Set<String> LAYOUTS = Set.of("main", "sidebar", "fullwidth", "admin");

    static String resolveLayout(String layout) {
        return (layout != null && LAYOUTS.contains(layout)) ? layout : "main";
    }

    @Override
    protected void doGet(HttpServletRequest request, 
                        HttpServletResponse response) 
                        throws ServletException, IOException {
        
        String layout = resolveLayout(request.getParameter("layout"));
        
        request.setAttribute("contentPage", "/WEB-INF/content/myContent.jsp");
        
        request.getRequestDispatcher("/WEB-INF/layouts/" + layout + ".jsp")
               .forward(request, response);
    }
}
