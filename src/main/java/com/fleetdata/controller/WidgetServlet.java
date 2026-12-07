package com.fleetdata.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/widget")
public class WidgetServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, 
                        HttpServletResponse response) 
                        throws ServletException, IOException {
        
        // Entscheide basierend auf User-Role
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("userRole");
        
        String widgetPath;
        if ("Admin".equals(role)) {
            widgetPath = "/WEB-INF/widgets/adminWidget.jsp";
        } else if ("Developer".equals(role)) {
            widgetPath = "/WEB-INF/widgets/developerWidget.jsp";
        } else {
            widgetPath = "/WEB-INF/widgets/userWidget.jsp";
        }
        
        // Include (nicht forward!): Dieses Servlet wird selbst per <jsp:include> aufgerufen.
        // Ein forward() würde den bisher gepufferten Header der dashboard-servlet.jsp
        // verwerfen und die Response schließen – übrig bliebe nur das Widget.
        request.getRequestDispatcher(widgetPath).include(request, response);
    }
}
