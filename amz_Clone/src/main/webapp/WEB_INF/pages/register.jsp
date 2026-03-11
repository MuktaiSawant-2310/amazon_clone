<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Register Page</title>
		<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

	</head>

	<body>

		<h3> ${msg} </h3>

		<h2>User Registration</h2>

		<form action="/add_customer" method="post">

			Customer ID:
			<input type="number" name="cid" required>
			<br><br>

			Full Name:
			<input type="text" name="fullname" required>
			<br><br>

			Address:
			<input type="text" name="address" required>
			<br><br>

			Mobile:
			<input type="text" name="mobile" required>
			<br><br>

			Email:
			<input type="email" name="email" required>
			<br><br>

			Username:
			<input type="text" name="username" required>
			<br><br>

			Password:
			<input type="password" name="password" required>
			<br><br>

			<a href="/login">
			            <button class="btn" style="margin-top:10px;">
			                Submit
			            </button>
			        </a>

		</form>

	</body>

	</html>