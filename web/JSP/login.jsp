<html>

<head>
<title>Login</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/login.css">
</head>

<body>

<h2>Login</h2>

<form action="<%=request.getContextPath()%>/LoginServlet" method="post">

Email:
<input type="email" name="email"><br><br>

Password:
<input type="password" name="password"><br><br>

<button type="submit">Login</button>

</form>

<br>

<a href="register.jsp">Register</a>

</body>

</html>