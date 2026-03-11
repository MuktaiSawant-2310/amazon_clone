<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>AMZ | Product Details</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<%@ include file="header.jsp" %>

<div class="product-container">

<h2 class="page-title">Available Products</h2>

<div class="product-grid">
<c:forEach var="p" items="${products}">
    
    <div class="product-card">

		<img src="${pageContext.request.contextPath}${p.imagepath}" 
		     alt="${p.name}" 
		     class="product-img">
        <h3>${p.name}</h3>
        <p>${p.category}</p>
        <p>Ru. ${p.price}</p>

       <!-- <a href="${pageContext.request.contextPath}/add-to-cart/${p.pid}" class="cart-btn">
        Add To Cart-->
        </a>

    </div>

</c:forEach>

</div>

</div>

</body>
</html>