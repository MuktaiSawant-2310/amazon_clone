<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<title>Shop</title>
			<link rel="stylesheet" href="<%=request.getContextPath()%>/css/shop.css">
		</head>

		<body>
			<%@ include file="header.jsp" %>

				<h2 class="title">🛒 Shop Products</h2>
				
				<c:if test="${not empty msg}">
				    <p style="color:green; font-weight:bold;">
				        ${msg}
				    </p>
				</c:if>

				<div class="shop-container">

					<c:forEach var="p" items="${products}">
						<div class="product-card">

							<img src="${p.imagepath}" class="product-img" alt="Product">

							<h3 class="product-name">${p.name}</h3>
							<p class="product-category">${p.category}</p>

							<p class="product-price">₹${p.price}</p>

							<a href="/place-order/${p.pid}">
								<button class="btn">Buy Now</button>
							</a>

							<a href="/add-to-card/${p.pid}" class="btn">Add to Cart</a>
						</div>
					</c:forEach>
				</div>
				<%@ include file="footer.jsp" %>

		</body>

		</html>