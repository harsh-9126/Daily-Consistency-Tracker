package com.dct.controller;

import java.io.IOException;
import java.util.List;

import com.dct.dao.TaskDAO;
import com.dct.model.TaskBean;
import com.dct.model.UserBean;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Prevent browser caching (important for dashboard refresh)
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession(false);

        // Check if user is logged in
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("JSP/login.jsp");
            return;
        }

        UserBean user = (UserBean) session.getAttribute("user");

        TaskDAO dao = new TaskDAO();

        // Fetch tasks based on status (Buckets)
        List<TaskBean> pendingTasks = dao.getTasksByStatus(user.getUserId(), "Pending");
        List<TaskBean> runningTasks = dao.getTasksByStatus(user.getUserId(), "Running");
        List<TaskBean> completedTasks = dao.getTasksByStatus(user.getUserId(), "Completed");

        // Send data to JSP
        request.setAttribute("pendingTasks", pendingTasks);
        request.setAttribute("runningTasks", runningTasks);
        request.setAttribute("completedTasks", completedTasks);

        // Send user score
        int score = dao.getUserScore(user.getUserId());
        request.setAttribute("score", score);
        // Forward to dashboard page
        RequestDispatcher rd = request.getRequestDispatcher("JSP/dashboard.jsp");
        rd.forward(request, response);
    }

    // Handle POST requests safely
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}