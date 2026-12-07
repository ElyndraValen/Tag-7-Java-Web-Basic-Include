<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<body>
    <h1>Welcome</h1>
    
    <!-- Include mit Parametern -->
    <jsp:include page="/WEB-INF/components/userCard.jsp">
        <jsp:param name="username" value="${sessionScope.currentUser.username}" />
        <jsp:param name="email" value="${sessionScope.currentUser.email}" />
        <jsp:param name="showAvatar" value="true" />
        <jsp:param name="avatarSize" value="100" />
    </jsp:include>
</body>
</html>
