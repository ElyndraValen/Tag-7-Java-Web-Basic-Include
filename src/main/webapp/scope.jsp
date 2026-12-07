<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Scope Awareness</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px;">
        <h2>Best Practice #6: Scope Awareness</h2>

        <h3>1. Request-Scope wird geteilt</h3>
        <!-- main.jsp -->
        <%
            String message = "Hello from Main";
            request.setAttribute("message", message);
        %>

        <jsp:include page="/WEB-INF/includes/display.jsp" />

        <h3>2. Namenskonflikt mit &lt;c:set var="title"&gt;</h3>
        <c:set var="title" value="Main Page" />

        <jsp:include page="/WEB-INF/includes/sidebar.jsp" />
        <p id="after-action">title nach &lt;jsp:include&gt;: <strong>${title}</strong></p>

        <%@ include file="/WEB-INF/includes/sidebar.jsp" %>
        <p id="after-directive">title nach &lt;%@ include %&gt;: <strong>${title}</strong></p>

        <p>Erklärung: &lt;c:set&gt; schreibt ohne <code>scope</code> in den Page-Scope.
           Die per &lt;jsp:include&gt; eingebundene JSP hat einen eigenen Page-Scope – "Main Page" bleibt.
           Bei &lt;%@ include %&gt; ist es dieselbe Seite – jetzt steht "Sidebar" drin.
           Lösung in beiden Fällen: Namespacing, z.&nbsp;B. <code>sidebarTitle</code>.</p>
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
