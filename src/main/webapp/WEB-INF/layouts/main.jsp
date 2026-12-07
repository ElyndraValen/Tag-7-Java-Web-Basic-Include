<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Main-Layout (Header + Content + Footer)</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px; max-width: 900px; margin: 0 auto;">
        <p><em>Layout: Main-Layout (Header + Content + Footer)</em></p>
        <jsp:include page="${contentPage}" />
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
