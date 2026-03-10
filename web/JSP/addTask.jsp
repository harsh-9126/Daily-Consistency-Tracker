<html>

<head>
<title>Add Task</title>
</head>

<body>

<h2>Add New Task</h2>

<form action="<%=request.getContextPath()%>/AddTaskServlet" method="post">
Title:
<input type="text" name="title" required><br><br>

Description:
<input type="text" name="description" required><br><br>

Priority:
<select name="priority" required>
<option>Low</option>
<option>Medium</option>
<option>High</option>
</select><br><br>

Frequency:
<select name="frequency" required>
<option>Daily</option>
<option>Weekly</option>
<option>One Time</option>
</select><br><br>

<button type="submit">Add Task</button>

</form>

</body>
</html>