<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard (widgetType)</title>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>

    <main>
        <h2>Dashboard</h2>
        <%-- Abweichung vom Beitrag: nur bekannte Widgets zulassen, sonst wählt der
             Aufrufer per URL jede beliebige JSP unter /WEB-INF/widgets/ (oder 404/500). --%>
        <c:choose>
            <c:when test="${param.widgetType == 'statistics' or param.widgetType == 'adminWidget'
                            or param.widgetType == 'developerWidget' or param.widgetType == 'userWidget'}">
                <!-- Include basiert auf Request-Parameter -->
                <jsp:include page="/WEB-INF/widgets/${param.widgetType}.jsp" />

                <!-- URL: dashboard?widgetType=statistics → /WEB-INF/widgets/statistics.jsp -->
            </c:when>
            <c:otherwise>
                <p>Unbekannter widgetType. Erlaubt: statistics, adminWidget, developerWidget, userWidget</p>
            </c:otherwise>
        </c:choose>
    </main>

    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
