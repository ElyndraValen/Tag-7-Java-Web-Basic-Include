<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Include Demo - Fleet Data</title>
</head>
<body>
    <!-- INCLUDE-DIREKTIVE: Statischer Header (Compile-Time) -->
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main style="padding: 20px; max-width: 1200px; margin: 0 auto;">
        <h2>Welcome to Fleet Data!</h2>
        <p>This page demonstrates the difference between Include-Directive and Include-Action.</p>
        
        <!-- INCLUDE-ACTION: Dynamische User-Info (Runtime) -->
        <jsp:include page="/WEB-INF/components/userInfo.jsp">
            <jsp:param name="context" value="Homepage" />
        </jsp:include>
        
        <div style="margin-top: 30px;">
            <h3>About This Demo</h3>
            <p><strong>Header & Footer:</strong> Using <code>&lt;%@ include file="..." %&gt;</code> (Compile-Time)</p>
            <p><strong>User Info:</strong> Using <code>&lt;jsp:include page="..." /&gt;</code> (Runtime)</p>
        </div>

        <%-- Nicht im Beitrag: Wegweiser zu allen Beispielen dieses Projekts --%>
        <div style="margin-top: 30px;">
            <h3>Alle Beispiele aus Tag 7</h3>
            <ul>
                <li><a href="${pageContext.request.contextPath}/products.jsp">products.jsp</a> – Product-Card mit &lt;jsp:param&gt;</li>
                <li><a href="${pageContext.request.contextPath}/dashboard.jsp">dashboard.jsp</a> – Conditional Include (Widget nach Rolle)</li>
                <li><a href="${pageContext.request.contextPath}/dashboard-param.jsp?widgetType=statistics">dashboard-param.jsp?widgetType=statistics</a> – Include-Pfad per EL</li>
                <li><a href="${pageContext.request.contextPath}/hybrid.jsp">hybrid.jsp</a> – Best Practice #1: Hybride Strategie</li>
                <li><a href="${pageContext.request.contextPath}/scope.jsp">scope.jsp</a> – Best Practice #6: Scope Awareness</li>
                <li><a href="${pageContext.request.contextPath}/chain.jsp">chain.jsp</a> – Technik #1: Include-Chain</li>
                <li><a href="${pageContext.request.contextPath}/dashboard-servlet.jsp">dashboard-servlet.jsp</a> – Technik #2: Include über WidgetServlet</li>
                <li><a href="${pageContext.request.contextPath}/flush.jsp">flush.jsp</a> – Technik #4: Buffer-Flushing</li>
                <li><a href="${pageContext.request.contextPath}/wrapper">/wrapper</a> – Technik #5: Request-Wrapping</li>
                <li><a href="${pageContext.request.contextPath}/template-products.jsp">template-products.jsp</a> – Pattern #1: Template</li>
                <li><a href="${pageContext.request.contextPath}/components.jsp">components.jsp</a> – Pattern #2: Komponenten (Button)</li>
                <li><a href="${pageContext.request.contextPath}/page?layout=sidebar">/page?layout=sidebar</a> – Pattern #3: Layout-Composition (main, sidebar, fullwidth, admin)</li>
                <li><a href="${pageContext.request.contextPath}/usercard.jsp">usercard.jsp</a> – Quiz Frage 3: userCard mit Parametern</li>
                <li><a href="${pageContext.request.contextPath}/faq.jsp">faq.jsp</a> – FAQ 1 + 5 und Quiz Frage 2 (config.jsp)</li>
                <li><a href="${pageContext.request.contextPath}/login">Login</a> / <a href="${pageContext.request.contextPath}/logout">Logout</a> – Demo-User in der Session</li>
            </ul>
        </div>
    </main>
    
    <!-- INCLUDE-DIREKTIVE: Statischer Footer (Compile-Time) -->
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
