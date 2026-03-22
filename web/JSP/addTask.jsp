<html>
<head>
<title>Add Task</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css">
</head>

<body>

<div class="center-box">

<div class="form-card">

<h2>Add Task</h2>

<form action="<%=request.getContextPath()%>/AddTaskServlet" method="post">

Title:
<input type="text" name="title" required>

Description:
<input type="text" name="description">

Priority:
<select name="priority">
<option>Low</option>
<option>Medium</option>
<option>High</option>
</select>

Frequency:
<select name="frequency">
<option>Daily</option>
<option>Weekly</option>
</select>

<br><br>

<button type="submit">Add Task</button>

</form>

</div>

</div>

</body>
</html>