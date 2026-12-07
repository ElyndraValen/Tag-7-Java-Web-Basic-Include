<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Quiz Frage 2, Use-Case 3: Konstanten per Include-Direktive --%>
<%@ include file="/WEB-INF/includes/config.jsp" %>
<!-- ✅ Funktioniert: -->
<%
    String pageTitle = "My Page";
%>
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <%-- FAQ 1: pageTitle ist im eingebundenen Code sichtbar (gleiche Servlet-Klasse) --%>
    <%@ include file="/WEB-INF/includes/pageTitle.jsp" %>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px;">
        <h2>FAQ-Beispiele</h2>

        <h3>Quiz Frage 2: config.jsp</h3>
        <p>APP_VERSION: <%= APP_VERSION %> · SUPPORT_EMAIL: <%= SUPPORT_EMAIL %></p>

        <h3>FAQ 5: Daten aus einem &lt;jsp:include&gt; zurückbekommen</h3>
        <jsp:include page="/WEB-INF/includes/included.jsp" />

        <!-- Danach: -->
        <p>Result from include: ${requestScope.result}</p>
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
