<%@ page language="java" %>

<html>
<head>
<title>Login</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css">
</head>

<body>

<div class="center-box">

    <div class="form-card">

        <h2>Login</h2>

        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">

            Email:
            <input type="email" name="email" required>

            Password:
            <input type="password" name="password" required>

            <br><br>

            <button type="submit">Login</button>

        </form>

        <br>

        <a href="register.jsp">New User? Register</a>

    </div>

</div>

</body>
</html>