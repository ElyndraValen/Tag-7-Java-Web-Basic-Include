<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="btnType" value="${not empty param.type ? param.type : 'primary'}" />
<c:set var="btnSize" value="${not empty param.size ? param.size : 'medium'}" />

<c:choose>
    <c:when test="${btnType == 'primary'}">
        <c:set var="bgColor" value="#4CAF50" />
    </c:when>
    <c:when test="${btnType == 'danger'}">
        <c:set var="bgColor" value="#f44336" />
    </c:when>
    <c:otherwise>
        <c:set var="bgColor" value="#2196F3" />
    </c:otherwise>
</c:choose>

<button style="background-color: ${bgColor}; color: white; border: none; padding: ${btnSize == 'large' ? '15px 30px' : '10px 20px'}; border-radius: 5px; cursor: pointer; font-size: ${btnSize == 'large' ? '18px' : '16px'};">
    ${param.label}
</button>
