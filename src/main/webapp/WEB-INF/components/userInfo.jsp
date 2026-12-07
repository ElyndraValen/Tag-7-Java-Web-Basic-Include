<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%-- Mit Default-Werten (Best Practice #4) --%>
<c:set var="showAvatar" value="${not empty param.showAvatar ? param.showAvatar : 'false'}" />
<c:set var="avatarSize" value="${not empty param.avatarSize ? param.avatarSize : '50'}" />
<c:set var="user" value="${sessionScope.currentUser}" />

<div style="border: 2px solid #4CAF50; border-radius: 10px; padding: 15px; background-color: #f0f0f0; margin: 20px 0;">
    <h3>👤 User Info</h3>
    
    <c:choose>
        <c:when test="${not empty sessionScope.currentUser}">
            <c:if test="${showAvatar == 'true'}">
                <img src="${user.avatarUrl}" width="${avatarSize}" height="${avatarSize}" />
            </c:if>
            <p><strong>Welcome back, ${sessionScope.currentUser.username}!</strong></p>
            <p>Email: ${sessionScope.currentUser.email}</p>
            <p>Role: ${sessionScope.currentUser.role}</p>
            <p>Page Context: ${param.context}</p>
        </c:when>
        <c:otherwise>
            <p>You are not logged in.</p>
            <p><a href="${pageContext.request.contextPath}/login">Login</a></p>
        </c:otherwise>
    </c:choose>
</div>
