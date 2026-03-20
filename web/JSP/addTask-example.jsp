<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Task - Daily Consistency Tracker</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/addTask.css">
</head>
<body>
    <div class="container">
        <h2>Add New Task</h2>
        
        <form action="<%=request.getContextPath()%>/AddTaskServlet" method="post">
            <div class="form-group">
                <label for="title">Title</label>
                <input type="text" id="title" name="title" required>
            </div>
            
            <div class="form-group">
                <label for="description">Description</label>
                <input type="text" id="description" name="description" required>
            </div>
            
            <div class="form-group">
                <label for="priority">Priority</label>
                <select id="priority" name="priority" required>
                    <option value="Low">Low</option>
                    <option value="Medium">Medium</option>
                    <option value="High">High</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="frequency">Frequency</label>
                <select id="frequency" name="frequency" required>
                    <option value="Daily">Daily</option>
                    <option value="Weekly">Weekly</option>
                    <option value="One Time">One Time</option>
                </select>
            </div>
            
            <button type="submit">Add Task</button>
        </form>
        
        <div class="back-link">
            <a href="<%=request.getContextPath()%>/DashboardServlet">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
