<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Amazon Sign-In</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="form-box">

        <h3>${msg}</h3>
        <h2>Login Form</h2>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>

        <form action="/verify_login" method="post">

            <label>Email</label>
            <input type="text" name="username" placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Enter your password" required>

            <button type="submit" class="btn">Sign-In</button>

        </form>

        <hr style="margin:20px 0;">

        <p style="font-size:13px;">New to Amazon?</p>

        <a href="/register" class="btn">Create your Amazon Account</a>

    </div>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>