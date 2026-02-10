package com.student;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/DisplayById")
public class DisplayStudentById extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("studentId"));

        try {
            Connection con = DBConnections.getconnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM user WHERE StudentId=?"
            );
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("id", rs.getInt("StudentId"));
                request.setAttribute("name", rs.getString("StudentName"));
                request.setAttribute("father", rs.getString("FatherName"));
                request.setAttribute("mother", rs.getString("MotherName"));
                request.setAttribute("email", rs.getString("StuEmail"));
                request.setAttribute("course", rs.getString("Course"));

                request.getRequestDispatcher("DisplayStudent.jsp").forward(request, response);
            } else {
                request.setAttribute("msg", "Student Not Found");
                request.getRequestDispatcher("DisplayStudent.jsp")
                       .forward(request, response);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
