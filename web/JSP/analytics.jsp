<%@ page import="java.sql.*" %>
<%@ page import="com.dct.util.DBConnection" %>
<%@ page import="com.dct.model.UserBean" %>

<html>
<head>
<title>Analytics</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css">
</head>

<body>

<div class="container">

<h2>Analytics</h2>

<%
UserBean user = (UserBean) session.getAttribute("user");
%>

<h3>Total Score: <%=user.getTotalScore()%></h3>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();

int total=0,completed=0,pending=0,running=0;

ResultSet rs;

PreparedStatement ps = con.prepareStatement(
    "SELECT COUNT(*) FROM tasks WHERE user_id=?"
);
ps.setInt(1, user.getUserId());
rs = ps.executeQuery();
if(rs.next()) total = rs.getInt(1);

PreparedStatement ps2 = con.prepareStatement(
    "SELECT COUNT(*) FROM tasks WHERE status='Completed' AND user_id=?"
);
ps2.setInt(1, user.getUserId());
rs = ps2.executeQuery();
if(rs.next()) completed = rs.getInt(1);

PreparedStatement ps3 = con.prepareStatement(
    "SELECT COUNT(*) FROM tasks WHERE status='Pending' AND user_id=?"
);
ps3.setInt(1, user.getUserId());
rs = ps3.executeQuery();
if(rs.next()) pending = rs.getInt(1);

PreparedStatement ps4 = con.prepareStatement(
    "SELECT COUNT(*) FROM tasks WHERE status='Running' AND user_id=?"
);
ps4.setInt(1, user.getUserId());
rs = ps4.executeQuery();
if(rs.next()) running = rs.getInt(1);
%>

<div class="section">

<table>

<tr><th>Metric</th><th>Value</th></tr>

<tr><td>Total Tasks</td><td><%=total%></td></tr>
<tr><td>Completed</td><td><%=completed%></td></tr>
<tr><td>Pending</td><td><%=pending%></td></tr>
<tr><td>Running</td><td><%=running%></td></tr>

</table>

</div>

<br>

<a href="<%=request.getContextPath()%>/DownloadAnalyticsPDFServlet">Download Analytics Report</a>

</div>

</body>
</html>