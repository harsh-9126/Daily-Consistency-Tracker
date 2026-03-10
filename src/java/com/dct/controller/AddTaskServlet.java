package com.dct.controller;

import java.io.IOException;

import com.dct.dao.TaskDAO;
import com.dct.model.TaskBean;
import com.dct.model.UserBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddTaskServlet")
public class AddTaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("JSP/login.jsp");
            return;
        }

        UserBean user = (UserBean) session.getAttribute("user");

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String priority = request.getParameter("priority");
        String frequency = request.getParameter("frequency");
        int points = 0;

        if(priority.equalsIgnoreCase("Low"))
            points = 5;

        else if(priority.equalsIgnoreCase("Medium"))
            points = 10;

        else if(priority.equalsIgnoreCase("High"))
            points = 20;

        TaskBean task = new TaskBean();

        task.setUserId(user.getUserId());
        task.setTitle(title);
        task.setDescription(description);
        task.setPriority(priority);
        task.setFrequency(frequency);
        task.setPoints(points);
        task.setStatus("Pending");

        TaskDAO dao = new TaskDAO();
        
        if(dao.taskExists(user.getUserId(), title)){
    response.getWriter().println("Task already exists!");
    return;
}
        dao.addTask(task);

        response.sendRedirect("DashboardServlet");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }
}