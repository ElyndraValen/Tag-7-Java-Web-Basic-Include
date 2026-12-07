<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Admin-Layout</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px;">
        <p><em>Layout: Admin-Layout mit Dashboard</em></p>
        <jsp:include page="/WEB-INF/widgets/adminWidget.jsp" />
        <jsp:include page="${contentPage}" />
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
