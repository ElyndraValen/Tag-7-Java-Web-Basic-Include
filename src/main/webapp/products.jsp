<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <title>Products - Fleet Data Shop</title>
</head>
<body>
    <%@ include file="/WEB-INF/includes/header.jsp" %>
    
    <main style="padding: 20px;">
        <h2>Our Products</h2>
        
        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px;">
            <!-- Product 1 -->
            <jsp:include page="/WEB-INF/components/productCard.jsp">
                <jsp:param name="productName" value="Laptop Dell XPS 15" />
                <jsp:param name="category" value="Electronics" />
                <jsp:param name="price" value="1299.99" />
                <jsp:param name="description" value="High-Performance Laptop" />
            </jsp:include>
            
            <!-- Product 2 -->
            <jsp:include page="/WEB-INF/components/productCard.jsp">
                <jsp:param name="productName" value="iPhone 15 Pro" />
                <jsp:param name="category" value="Electronics" />
                <jsp:param name="price" value="1199.99" />
                <jsp:param name="description" value="Apple Smartphone with A17 Chip" />
            </jsp:include>
            
            <!-- Product 3 -->
            <jsp:include page="/WEB-INF/components/productCard.jsp">
                <jsp:param name="productName" value="Sony WH-1000XM5" />
                <jsp:param name="category" value="Audio" />
                <jsp:param name="price" value="379.99" />
                <jsp:param name="description" value="Premium Noise-Cancelling Headphones" />
            </jsp:include>
        </div>
    </main>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
</body>
</html>
