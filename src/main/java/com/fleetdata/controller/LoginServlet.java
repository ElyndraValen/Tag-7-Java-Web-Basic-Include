package com.fleetdata.controller;

import com.fleetdata.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Set;

/**
 * Demo-Login ohne Passwort: legt currentUser (für die JSPs) und userRole
 * (für das WidgetServlet) in die Session. Nicht Teil des Blogbeitrags.
 */
@WebServlet(urlPatterns = {"/login", "/logout"})
public class LoginServlet extends HttpServlet {

    private static final Set<String> ROLES = Set.of("Admin", "Developer", "User");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();

        if ("/logout".equals(request.getServletPath())) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(ctx + "/");
            return;
        }

        String role = request.getParameter("role");
        if (role != null && ROLES.contains(role)) {
            HttpSession session = request.getSession();
            User user = new User(42, role.toLowerCase() + ".demo",
                    role.toLowerCase() + "@fleet-data.example", role,
                    ctx + "/avatar.svg");
            session.setAttribute("currentUser", user);
            session.setAttribute("userRole", role); // liest das WidgetServlet
            response.sendRedirect(ctx + "/");
            return;
        }

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html><html lang=\"de\"><head><meta charset=\"UTF-8\"><title>Login</title></head><body>");
        out.println("<h2>Demo-Login</h2><p>Als welche Rolle einloggen?</p><ul>");
        for (String r : new String[]{"Admin", "Developer", "User"}) {
            out.println("<li><a href=\"" + ctx + "/login?role=" + r + "\">" + r + "</a></li>");
        }
        out.println("</ul><p><a href=\"" + ctx + "/\">Zurück</a></p></body></html>");
    }
}
