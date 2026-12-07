<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Fullwidth-Layout (ohne Sidebar)</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px; width: 100%;">
        <p><em>Layout: Fullwidth-Layout (ohne Sidebar)</em></p>
        <jsp:include page="${contentPage}" />
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
