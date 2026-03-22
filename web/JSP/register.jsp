<%@ page language="java" %>

<html>
<head>
<title>Register</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css">
</head>

<body>

<div class="center-box">

    <div class="form-card">

        <h2>Register</h2>

        <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

            Name:
            <input type="text" name="name" required>

            Email:
            <input type="email" name="email" required>

            Password:
            <input type="password" name="password" required>

            <br><br>

            <button type="submit">Register</button>

        </form>

        <br>

        <a href="login.jsp">Already have account? Login</a>

    </div>

</div>

</body>
</html>