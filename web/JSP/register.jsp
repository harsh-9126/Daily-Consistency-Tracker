<html>

<head>
<title>Register</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/register.css">
</head>

<body>

<h2>User Registration</h2>

<form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

Name:
<input type="text" name="name"><br><br>

Email:
<input type="email" name="email"><br><br>

Password:
<input type="password" name="password"><br><br>

<button type="submit">Register</button>

</form>

<br>

<a href="login.jsp">Login</a>

</body>

</html>