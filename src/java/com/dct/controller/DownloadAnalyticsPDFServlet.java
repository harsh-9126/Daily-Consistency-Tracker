package com.dct.controller;

import java.io.IOException;
import java.sql.*;
import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import com.itextpdf.text.pdf.PdfPTable;
import com.dct.util.DBConnection;
import com.dct.model.UserBean;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DownloadAnalyticsPDFServlet")
public class DownloadAnalyticsPDFServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("user") == null){
            response.sendRedirect("JSP/login.jsp");
            return;
        }

        UserBean user = (UserBean) session.getAttribute("user");

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition","attachment; filename=analytics_report.pdf");

        try{

            Document document = new Document();

            PdfWriter.getInstance(document,response.getOutputStream());

            document.open();

            document.add(new Paragraph("Daily Consistency Tracker - Analytics Report"));
            document.add(new Paragraph("User: "+user.getName()));
            document.add(new Paragraph(" "));
            document.add(new Paragraph("Total Score: "+user.getTotalScore()));
            document.add(new Paragraph(" "));

            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();

            ResultSet rs;

            rs = st.executeQuery("SELECT COUNT(*) FROM tasks");
            rs.next();
            int total = rs.getInt(1);

            rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Completed'");
            rs.next();
            int completed = rs.getInt(1);

            rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Pending'");
            rs.next();
            int pending = rs.getInt(1);

            rs = st.executeQuery("SELECT COUNT(*) FROM tasks WHERE status='Running'");
            rs.next();
            int running = rs.getInt(1);

            PdfPTable table = new PdfPTable(2);

            table.addCell("Metric");
            table.addCell("Value");

            table.addCell("Total Tasks");
            table.addCell(String.valueOf(total));

            table.addCell("Completed Tasks");
            table.addCell(String.valueOf(completed));

            table.addCell("Pending Tasks");
            table.addCell(String.valueOf(pending));

            table.addCell("Running Tasks");
            table.addCell(String.valueOf(running));

            document.add(table);

            document.close();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}