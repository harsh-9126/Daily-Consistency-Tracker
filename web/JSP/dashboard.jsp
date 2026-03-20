<%@ page import="java.util.List" %>
<%@ page import="com.dct.model.TaskBean" %>

<html>

<head>
<title>Dashboard</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/dashboard.css">
</head>

<body>

<h2>Daily Consistency Tracker</h2>

<h3>Total Score: <%=request.getAttribute("score")%></h3>

<a href="<%=request.getContextPath()%>/JSP/addTask.jsp">Add Task</a> |
<a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a> |
<a href="<%=request.getContextPath()%>/JSP/analytics.jsp">Analytics</a>

<hr>

<h3>Pending Tasks</h3>

<%
List<TaskBean> pending = (List<TaskBean>) request.getAttribute("pendingTasks");

if(pending != null){
for(TaskBean t : pending){
%>

<p>
<b><%=t.getTitle()%></b>

<a href="<%=request.getContextPath()%>/StartTaskServlet?taskId=<%=t.getTaskId()%>">
Start
</a>

<a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">
Delete
</a>

</p>

<%
}
}
%>

<hr>

<h3>Running Tasks</h3>

<%
List<TaskBean> running = (List<TaskBean>) request.getAttribute("runningTasks");

if(running != null){
for(TaskBean t : running){
%>

<p>
<b><%=t.getTitle()%></b>

<a href="<%=request.getContextPath()%>/CompleteTaskServlet?taskId=<%=t.getTaskId()%>">
Complete
</a>

<a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">
Delete
</a>

</p>

<%
}
}
%>

<hr>

<h3>Completed Tasks</h3>

<%
List<TaskBean> completed = (List<TaskBean>) request.getAttribute("completedTasks");

if(completed != null){
for(TaskBean t : completed){
%>

<p>
<b><%=t.getTitle()%></b>

<a href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">
Delete
</a>

</p>

<%
}
}
%>

</body>
</html>