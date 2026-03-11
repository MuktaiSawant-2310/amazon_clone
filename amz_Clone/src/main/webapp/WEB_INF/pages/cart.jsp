<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>Cart Page</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<h2 class="title">My Cart</h2>

<table class="cart-table">

<tr>
<th>Name</th>
<th>Category</th>
<th>Price</th>
<th>--Action--</th>
</tr>

<c:forEach var="p" items="${cartProducts}">
<tr>

<td>
<img src="${pageContext.request.contextPath}${p.imagepath}" class="cart-img">
</td>

<td>${p.name}</td>

<td>${p.category}</td>

<td>₹ ${p.price}</td>

<td>

<a href="${pageContext.request.contextPath}/removeFromCart/${p.pid}" class="btn">Delete</a>
<br><br>

<!--<form action="${pageContext.request.contextPath}/buyNow" method="post">
<input type="hidden" name="pid" value="${p.pid}">
<button type="submit" class="buy-btn">Buy Now</button>
</form>-->

<!--<a href="${pageContext.request.contextPath}/buyNow" class="buy-btn">Buy Now</a>-->

</td>

</tr>

</c:forEach>
<br>
<!--<a href="${pageContext.request.contextPath}/buyNow" class="buy-btn">
Buy All Products-->
</a>

</table>
<a href="${pageContext.request.contextPath}/buyNow" class="buy-btn">
Buy All Products
</a>

</body>
</html>