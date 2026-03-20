<%@ page import="java.sql.*" %>
<%@ page import="com.dct.util.DBConnection" %>

<html>
<head>
<title>Analytics</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/analytics.css">
</head>

<body>

    
<%
UserBean user = (UserBean) session.getAttribute("user");
int score = user.getTotalScore();
%>

<h2>Task Analytics</h2>

<h3>Total Score : <%=score%></h3>

<%@ page import="java.sql.*" %>
<%@ page import="com.dct.util.DBConnection" %>

<%@ page import="com.dct.model.UserBean" %>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();

int totalTasks = 0;
int completedTasks = 0;
int pendingTasks = 0;
int runningTasks = 0;

ResultSet rs;

rs = st.executeQuery("SELECT COUNT(*) FROM tasks");
if(rs.next()){
    totalTasks = rs.getInt(1);
}

rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Completed'");
if(rs.next()){
    completedTasks = rs.getInt(1);
}

rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Pending'");
if(rs.next()){
    pendingTasks = rs.getInt(1);
}

rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Running'");
if(rs.next()){
    runningTasks = rs.getInt(1);
}
%>

<table border="1">

<tr>
<th>Metric</th>
<th>Value</th>
</tr>

<tr>
<td>Total Tasks</td>
<td><%=totalTasks%></td>
</tr>

<tr>
<td>Completed Tasks</td>
<td><%=completedTasks%></td>
</tr>

<tr>
<td>Pending Tasks</td>
<td><%=pendingTasks%></td>
</tr>

<tr>
<td>Running Tasks</td>
<td><%=runningTasks%></td>
</tr>

</table>

<br>

<a href="<%=request.getContextPath()%>/DownloadAnalyticsPDFServlet">
Download Analytics Report (PDF)
</a>

<a href="<%=request.getContextPath()%>/DashboardServlet">Back to Dashboard</a>

</body>
</html>