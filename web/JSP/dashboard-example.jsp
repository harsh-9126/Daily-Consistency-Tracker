<%@ page import="java.util.List" %>
<%@ page import="com.dct.model.TaskBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Daily Consistency Tracker</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/dashboard.css">
</head>
<body>
    <div class="header">
        <h2>Daily Consistency Tracker</h2>
        <h3>Total Score: <%=request.getAttribute("score")%></h3>
        
        <div class="nav-links">
            <a href="<%=request.getContextPath()%>/JSP/addTask.jsp">Add Task</a>
            <a href="<%=request.getContextPath()%>/JSP/analytics.jsp">Analytics</a>
            <a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
        </div>
    </div>
    
    <div class="section">
        <h3>Pending Tasks</h3>
        <%
        List<TaskBean> pending = (List<TaskBean>) request.getAttribute("pendingTasks");
        if(pending != null && !pending.isEmpty()){
            for(TaskBean t : pending){
        %>
            <div class="task-item">
                <span class="task-title"><%=t.getTitle()%></span>
                <div class="task-actions">
                    <a href="<%=request.getContextPath()%>/StartTaskServlet?taskId=<%=t.getTaskId()%>" class="btn-start">Start</a>
                    <a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>" class="btn-delete">Delete</a>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div class="empty-state">No pending tasks</div>
        <%
        }
        %>
    </div>
    
    <div class="section">
        <h3>Running Tasks</h3>
        <%
        List<TaskBean> running = (List<TaskBean>) request.getAttribute("runningTasks");
        if(running != null && !running.isEmpty()){
            for(TaskBean t : running){
        %>
            <div class="task-item">
                <span class="task-title"><%=t.getTitle()%></span>
                <div class="task-actions">
                    <a href="<%=request.getContextPath()%>/CompleteTaskServlet?taskId=<%=t.getTaskId()%>" class="btn-complete">Complete</a>
                    <a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>" class="btn-delete">Delete</a>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div class="empty-state">No running tasks</div>
        <%
        }
        %>
    </div>
    
    <div class="section">
        <h3>Completed Tasks</h3>
        <%
        List<TaskBean> completed = (List<TaskBean>) request.getAttribute("completedTasks");
        if(completed != null && !completed.isEmpty()){
            for(TaskBean t : completed){
        %>
            <div class="task-item">
                <span class="task-title"><%=t.getTitle()%></span>
                <div class="task-actions">
                    <a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>" class="btn-delete">Delete</a>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div class="empty-state">No completed tasks</div>
        <%
        }
        %>
    </div>
</body>
</html>
