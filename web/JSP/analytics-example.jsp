<%@ page import="java.sql.*" %>
<%@ page import="com.dct.util.DBConnection" %>
<%@ page import="com.dct.model.UserBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Analytics - Daily Consistency Tracker</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/style.css"></head>
<body>
    <div class="container">
        <%
        UserBean user = (UserBean) session.getAttribute("user");
        int score = user.getTotalScore();
        %>
        
        <h2>Task Analytics</h2>
        <h3>Total Score: <%=score%></h3>
        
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
        
        <div class="stats-table">
            <table>
                <thead>
                    <tr>
                        <th>Metric</th>
                        <th>Value</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Total Tasks</td>
                        <td><%=totalTasks%></td>
                    </tr>
                    <tr>
                        <td class="completed">Completed Tasks</td>
                        <td><%=completedTasks%></td>
                    </tr>
                    <tr>
                        <td class="pending">Pending Tasks</td>
                        <td><%=pendingTasks%></td>
                    </tr>
                    <tr>
                        <td class="running">Running Tasks</td>
                        <td><%=runningTasks%></td>
                    </tr>
                </tbody>
            </table>
        </div>
        
        <div class="actions">
            <a href="<%=request.getContextPath()%>/DownloadAnalyticsPDFServlet" class="btn-primary">
                Download Analytics Report (PDF)
            </a>
            <a href="<%=request.getContextPath()%>/DashboardServlet" class="btn-secondary">
                Back to Dashboard
            </a>
        </div>
    </div>
</body>
</html>
