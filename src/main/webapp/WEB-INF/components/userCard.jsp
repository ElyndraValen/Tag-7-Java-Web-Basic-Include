<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="user-card">
    <h3>User Profile</h3>
    <p><strong>Username:</strong> ${param.username}</p>
    <p><strong>Email:</strong> ${param.email}</p>
    
    <c:if test="${param.showAvatar == 'true'}">
        <img src="/avatars/${param.username}.jpg" 
             width="${param.avatarSize}" 
             height="${param.avatarSize}" 
             alt="Avatar" />
    </c:if>
</div>
