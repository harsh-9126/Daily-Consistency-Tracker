package com.dct.controller;

import java.io.IOException;

import com.dct.dao.TaskDAO;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateTaskServlet")
public class UpdateTaskServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int taskId = Integer.parseInt(request.getParameter("taskId"));
        String status = request.getParameter("status");

        TaskDAO dao = new TaskDAO();

        dao.updateTaskStatus(taskId, status);

        response.sendRedirect("DashboardServlet");
    }
}