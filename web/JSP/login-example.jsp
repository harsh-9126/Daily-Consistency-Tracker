<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Daily Consistency Tracker</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/login.css">
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>
        
        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">
            <div>
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div>
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            
            <button type="submit">Login</button>
        </form>
        
        <div class="register-link">
            Don't have an account? <a href="register.jsp">Register</a>
        </div>
    </div>
</body>
</html>
