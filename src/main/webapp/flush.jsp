<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page buffer="8kb" autoFlush="true" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Buffer-Flushing</title></head>
<body>
    <p id="before">Response committed vor dem Include: ${pageContext.response.committed}</p>

    <jsp:include page="/WEB-INF/includes/header.jsp" flush="true" />

    <p id="after">Response committed nach flush="true": ${pageContext.response.committed}</p>
    <p>Ab jetzt sind Header, Cookies, Redirects und Forwards nicht mehr möglich
       (sonst <code>IllegalStateException: Response already committed</code>).</p>

    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
