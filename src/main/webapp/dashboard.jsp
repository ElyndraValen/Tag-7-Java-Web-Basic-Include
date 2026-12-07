<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main>
        <h2>Dashboard</h2>
        
        <!-- Dynamisch entscheiden, welches Widget angezeigt wird -->
        <c:choose>
            <c:when test="${sessionScope.currentUser.role == 'Admin'}">
                <jsp:include page="/WEB-INF/widgets/adminWidget.jsp" />
            </c:when>
            <c:when test="${sessionScope.currentUser.role == 'Developer'}">
                <jsp:include page="/WEB-INF/widgets/developerWidget.jsp" />
            </c:when>
            <c:otherwise>
                <jsp:include page="/WEB-INF/widgets/userWidget.jsp" />
            </c:otherwise>
        </c:choose>
    </main>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
