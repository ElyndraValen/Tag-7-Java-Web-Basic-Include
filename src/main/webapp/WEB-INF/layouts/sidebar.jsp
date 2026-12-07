<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head><meta charset="UTF-8"><title>Sidebar-Layout</title></head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    <div style="display: flex; gap: 20px; padding: 20px;">
        <aside style="width: 200px;">
            <h3>Sidebar</h3>
            <jsp:include page="/WEB-INF/components/notifications.jsp" />
        </aside>
        <main style="flex: 1;">
            <p><em>Layout: Sidebar-Layout (Header + Sidebar + Content + Footer)</em></p>
            <jsp:include page="${contentPage}" />
        </main>
    </div>
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
