<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">

    <title>Amazon Home</title>
    <link rel="stylesheet" href="/resources/css/style.css">
</head>
<body>

<!-- HEADER -->
<jsp:include page="header.jsp" />

<!-- MAIN CONTENT -->
<div class="container">
    <div class="home-box">

        <h1>Welcome, ${user.fullName} 👋</h1>

        <p><strong>Email:</strong> ${user.email}</p>

        <hr style="margin:20px 0;">

        <p>You have successfully logged into your Amazon account.</p>

        <br>

        <a href="/logout">
            <button class="btn">Logout</button>
        </a>

    </div>
</div>

<!-- FOOTER -->
<jsp:include page="footer.jsp" />

</body>
</html>