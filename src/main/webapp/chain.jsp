<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Include-Chain</title></head>
<body>
    <%-- main.jsp → header.jsp → navigation.jsp (2 Ebenen) --%>
    <jsp:include page="/WEB-INF/includes/chainHeader.jsp" />
    <main style="padding: 20px;">
        <h2>Technik #1: Include-Chain</h2>
        <jsp:include page="/WEB-INF/components/userInfo.jsp" />
        <jsp:include page="/WEB-INF/components/notifications.jsp" />
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
