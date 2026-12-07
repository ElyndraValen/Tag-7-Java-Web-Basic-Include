<!DOCTYPE html>
<html>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main>
        <h2>Dashboard</h2>
        
        <!-- Servlet-basiertes Include -->
        <jsp:include page="/widget" />
    </main>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
