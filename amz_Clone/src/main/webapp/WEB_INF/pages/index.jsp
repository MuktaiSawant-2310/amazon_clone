<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>AMZ 221 | Home</title>
    <link rel="stylesheet" href="/resources/css/style.css">
</head>

<body>

<!-- HEADER -->
<jsp:include page="header.jsp" />

<!-- HERO SECTION -->
<div class="container">
    <div class="index-box">
        <h1>Welcome to Amazon</h1>
        <p>Your one-stop destination for smart shopping.</p>

        <br>

        <a href="/login">
            <button class="btn">Sign In</button>
        </a>

        <br><br>

        <a href="/register">
            <button class="btn">Create Account</button>
        </a>
    </div>
</div>


<!-- FOOTER -->
<jsp:include page="footer.jsp" />

</body>
</html>