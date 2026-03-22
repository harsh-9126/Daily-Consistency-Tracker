<%@ page import="java.util.List" %>
<%@ page import="com.dct.model.TaskBean" %>

<html>
<head>
<title>Dashboard</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css">
</head>

<body>

<div class="container">

<h2>Daily Consistency Tracker</h2>

<h3>Total Score: <%=request.getAttribute("score")%></h3>

<a href="<%=request.getContextPath()%>/JSP/addTask.jsp">Add Task</a>
<a href="<%=request.getContextPath()%>/JSP/analytics.jsp">Analytics</a>
<a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>

<!-- Pending -->
<div class="section">

<h3>Pending Tasks</h3>

<%
List<TaskBean> pending = (List<TaskBean>)request.getAttribute("pendingTasks");

if(pending != null){
for(TaskBean t : pending){
%>

<p>
<b><%=t.getTitle()%></b>

<a class="start" href="<%=request.getContextPath()%>/StartTaskServlet?taskId=<%=t.getTaskId()%>">Start</a>

<a class="delete" href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">Delete</a>
</p>

<%
}
}
%>

</div>

<!-- Running -->
<div class="section">

<h3>Running Tasks</h3>

<%
List<TaskBean> running = (List<TaskBean>)request.getAttribute("runningTasks");

if(running != null){
for(TaskBean t : running){
%>

<p>
<b><%=t.getTitle()%></b>

<a class="complete" href="<%=request.getContextPath()%>/CompleteTaskServlet?taskId=<%=t.getTaskId()%>">Complete</a>

<a class="delete" href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">Delete</a>
</p>

<%
}
}
%>

</div>

<!-- Completed -->
<div class="section">

<h3>Completed Tasks</h3>

<%
List<TaskBean> completed = (List<TaskBean>)request.getAttribute("completedTasks");

if(completed != null){
for(TaskBean t : completed){
%>

<p>
<b><%=t.getTitle()%></b>

<a class="delete" href="<%=request.getContextPath()%>/DeleteTaskServlet?taskId=<%=t.getTaskId()%>">Delete</a>
</p>

<%
}
}
%>

</div>

</div>

</body>
</html>