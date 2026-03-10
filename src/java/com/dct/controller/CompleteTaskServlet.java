package com.dct.controller;

import java.io.IOException;

import com.dct.dao.TaskDAO;
import com.dct.model.UserBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CompleteTaskServlet")
public class CompleteTaskServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check if user is logged in
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("JSP/login.jsp");
            return;
        }

        UserBean user = (UserBean) session.getAttribute("user");

        int taskId = Integer.parseInt(request.getParameter("taskId"));

        TaskDAO dao = new TaskDAO();

        // Mark task completed and get its points
        int points = dao.completeTask(taskId);

        dao.updateUserScore(user.getUserId(), points);

        dao.insertTaskHistory(taskId, points);
// update score in session
        user.setTotalScore(user.getTotalScore() + points);
        session.setAttribute("user", user);

        response.sendRedirect("DashboardServlet");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
