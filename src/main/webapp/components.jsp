<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Komponenten</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <main style="padding: 20px;">
        <h2>Pattern #2: Component-Based Architecture</h2>

        <jsp:include page="/WEB-INF/components/Button.jsp">
            <jsp:param name="label" value="Submit" />
            <jsp:param name="type" value="primary" />
            <jsp:param name="size" value="large" />
        </jsp:include>

        <jsp:include page="/WEB-INF/components/Button.jsp">
            <jsp:param name="label" value="Cancel" />
            <jsp:param name="type" value="danger" />
        </jsp:include>

        <h3>Best Practice #4: Fehlende Pflicht-Parameter</h3>
        <jsp:include page="/WEB-INF/components/productCard.jsp">
            <jsp:param name="productName" value="Produkt ohne Preis" />
        </jsp:include>
    </main>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
