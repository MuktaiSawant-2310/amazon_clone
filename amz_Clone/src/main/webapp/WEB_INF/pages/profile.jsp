<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<title>Customer Profile</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<h2 class="title">My Profile</h2>

<div class="profile-container">

<table class="profile-table">

<tr>
<td><b>Customer ID :</b></td>
<td>${customer.cid}</td>
</tr>

<tr>
<td><b>Name :</b></td>
<td>${customer.fullname}</td>
</tr>

<tr>
<td><b>Username :</b></td>
<td>${customer.username}</td>
</tr>

<tr>
<td><b>Password :</b></td>
<td>${customer.password}</td>
</tr>

<tr>
<td><b>Email :</b></td>
<td>${customer.email}</td>
</tr>

<tr>
<td><b>Mobile :</b></td>
<td>${customer.mobile}</td>
</tr>

</table>

<br>

<a href="${pageContext.request.contextPath}/shop" class="btn">Go To Shop</a>

</div>

</body>
</html>