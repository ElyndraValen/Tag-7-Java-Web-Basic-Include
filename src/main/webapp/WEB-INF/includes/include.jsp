<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Ziel von Technik #5 (im Beitrag: /include.jsp) --%>
<p>customParam per request.getParameter(): <strong><%= request.getParameter("customParam") %></strong></p>
<p>customParam per EL \${param.customParam}: <strong>${param.customParam}</strong></p>
