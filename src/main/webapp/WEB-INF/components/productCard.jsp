<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- Validierung (Best Practice #4) -->
<c:choose>
    <c:when test="${empty param.productName or empty param.price}">
        <div class="error" style="border: 2px solid red; padding: 10px; color: red;">
            <strong>Error:</strong> Missing required parameters (productName, price)
        </div>
    </c:when>
    <c:otherwise>
        <div class="product-card" style="border: 1px solid #ddd; border-radius: 10px; padding: 20px; margin: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
            <h3>${param.productName}</h3>
            <p class="category" style="color: #666;">Category: ${param.category}</p>
            <p class="price" style="font-size: 24px; color: #4CAF50; font-weight: bold;">
                <fmt:formatNumber value="${param.price}" type="currency" currencySymbol="€"/>
            </p>
            <p class="description">${param.description}</p>
            <button style="background-color: #4CAF50; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer;">
                Add to Cart
            </button>
        </div>
    </c:otherwise>
</c:choose>
