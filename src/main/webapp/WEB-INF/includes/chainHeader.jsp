<%-- Technik #1 (im Beitrag: header.jsp) – Include-Chain mit verschachteltem Include --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<header>
    <h1>My Website</h1>
    
    <!-- Nested Include -->
    <jsp:include page="/WEB-INF/includes/navigation.jsp" />
</header>
