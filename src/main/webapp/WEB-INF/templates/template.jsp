<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <title>${param.pageTitle}</title>
    <%@ include file="/WEB-INF/includes/meta-tags.jsp" %>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main>
        <!-- Content-Bereich: Wird von konkreter Seite gefüllt -->
        <jsp:include page="${param.contentPage}" />
    </main>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
