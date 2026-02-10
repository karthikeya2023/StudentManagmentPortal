package com.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DeleteStudent")
public class DeleteStudent extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int studentId = Integer.parseInt(request.getParameter("studentId"));

        try {
            Connection con = DBConnections.getconnection();

            PreparedStatement ps =
                con.prepareStatement("delete from user where StudentId=?");
            ps.setInt(1, studentId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("DeleteStudentId.jsp?success=1");
            } else {
                response.sendRedirect("DeleteStudentId.jsp?error=1");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
