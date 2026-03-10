package com.dct.dao;

import java.sql.*;
import java.util.*;

import com.dct.model.TaskBean;
import com.dct.util.DBConnection;

public class TaskDAO {

    public boolean addTask(TaskBean task){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="INSERT INTO tasks(user_id,title,description,priority,frequency,points,status) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1, task.getUserId());
            ps.setString(2, task.getTitle());
            ps.setString(3, task.getDescription());
            ps.setString(4, task.getPriority());
            ps.setString(5, task.getFrequency());
            ps.setInt(6, task.getPoints());
            ps.setString(7, task.getStatus());

            int rows=ps.executeUpdate();

            if(rows>0){
                status=true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

    public List<TaskBean> getTasksByUser(int userId){

        List<TaskBean> list=new ArrayList<>();

        try{

            Connection con=DBConnection.getConnection();

            String sql="SELECT * FROM tasks WHERE user_id=? ORDER BY status, task_id DESC";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,userId);

            ResultSet rs=ps.executeQuery();

            while(rs.next()){

                TaskBean task=new TaskBean();

                task.setTaskId(rs.getInt("task_id"));
                task.setTitle(rs.getString("title"));
                task.setDescription(rs.getString("description"));
                task.setPriority(rs.getString("priority"));
                task.setStatus(rs.getString("status"));

                list.add(task);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    public void updateTaskStatus(int taskId,String status){

        try{

            Connection con=DBConnection.getConnection();

            String sql="UPDATE tasks SET status=? WHERE task_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1,status);
            ps.setInt(2,taskId);

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
    
    public boolean taskExists(int userId, String title){

    boolean exists=false;

    try{

        Connection con=DBConnection.getConnection();

        String sql="SELECT * FROM tasks WHERE user_id=? AND title=?";

        PreparedStatement ps=con.prepareStatement(sql);

        ps.setInt(1,userId);
        ps.setString(2,title);

        ResultSet rs=ps.executeQuery();

        if(rs.next()){
            exists=true;
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return exists;
}
    
    public void deleteTask(int taskId){

    try{

        Connection con=DBConnection.getConnection();

        String sql="DELETE FROM tasks WHERE task_id=?";

        PreparedStatement ps=con.prepareStatement(sql);

        ps.setInt(1,taskId);

        ps.executeUpdate();

    }catch(Exception e){
        e.printStackTrace();
    }
}
    
    public int completeTask(int taskId){

    int points = 0;

    try{

        Connection con = DBConnection.getConnection();

        String getPoints = "SELECT points FROM tasks WHERE task_id=?";
        PreparedStatement ps1 = con.prepareStatement(getPoints);
        ps1.setInt(1, taskId);

        ResultSet rs = ps1.executeQuery();

        if(rs.next()){
            points = rs.getInt("points");
        }

        String update = "UPDATE tasks SET status='Completed' WHERE task_id=?";
        PreparedStatement ps2 = con.prepareStatement(update);
        ps2.setInt(1, taskId);

        ps2.executeUpdate();

    }
    catch(Exception e){
        e.printStackTrace();
    }

    return points;
}
    
    public void updateUserScore(int userId,int points){

    try{

        Connection con=DBConnection.getConnection();

        String sql="UPDATE users SET total_score=total_score+? WHERE user_id=?";

        PreparedStatement ps=con.prepareStatement(sql);

        ps.setInt(1,points);
        ps.setInt(2,userId);

        ps.executeUpdate();

    }catch(Exception e){
        e.printStackTrace();
    }
}
    
    public void startTask(int taskId){

    try{

        Connection con = DBConnection.getConnection();

        String sql = "UPDATE tasks SET status='Running' WHERE task_id=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, taskId);

        ps.executeUpdate();

    }catch(Exception e){
        e.printStackTrace();
    }
}
    
    public List<TaskBean> getTasksByStatus(int userId, String status){

    List<TaskBean> list = new ArrayList<>();

    try{

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM tasks WHERE user_id=? AND status=? ORDER BY task_id DESC";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);
        ps.setString(2, status);

        ResultSet rs = ps.executeQuery();

        while(rs.next()){

            TaskBean task = new TaskBean();

            task.setTaskId(rs.getInt("task_id"));
            task.setUserId(rs.getInt("user_id"));
            task.setTitle(rs.getString("title"));
            task.setDescription(rs.getString("description"));
            task.setPriority(rs.getString("priority"));
            task.setPoints(rs.getInt("points"));
            task.setStatus(rs.getString("status"));

            list.add(task);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return list;
}
    
    public int getUserScore(int userId){

    int score = 0;

    try{

        Connection con = DBConnection.getConnection();

        String sql = "SELECT total_score FROM users WHERE user_id=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            score = rs.getInt("total_score");
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return score;
}
    
    public void insertTaskHistory(int taskId,int points){

    try{

        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO task_history(task_id,completion_date,points) VALUES(?,CURDATE(),?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1,taskId);
        ps.setInt(2,points);

        ps.executeUpdate();

    }
    catch(Exception e){
        e.printStackTrace();
    }
}
}