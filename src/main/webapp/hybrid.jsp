<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <%@ include file="/WEB-INF/includes/meta-tags.jsp" %>
    <title>My Page</title>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main>
        <%-- Best Practice #3: explizite Parameter statt nacktem Include --%>
        <jsp:include page="/WEB-INF/components/userInfo.jsp">
            <jsp:param name="userId" value="${sessionScope.currentUser.id}" />
            <jsp:param name="showAvatar" value="true" />
            <jsp:param name="context" value="Dashboard" />
        </jsp:include>
        <jsp:include page="/WEB-INF/components/notifications.jsp" />
        
        <!-- Main Content -->
        <h2>Hybride Strategie</h2>
        <p>Header, Footer, Meta-Tags und Analytics: &lt;%@ include %&gt;. User-Info und Notifications: &lt;jsp:include&gt;.</p>
    </main>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
    <%@ include file="/WEB-INF/includes/analytics.jsp" %>
</body>
</html>
