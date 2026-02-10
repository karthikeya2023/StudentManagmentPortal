package com.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/DisplayAllStudents")
public class DisplayAllStudents extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> students = new ArrayList<>();

        try {
            Connection con = DBConnections.getconnection();
            PreparedStatement ps =con.prepareStatement("SELECT * FROM user");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] student = new String[6];
                student[0] = rs.getString("StudentId");
                student[1] = rs.getString("StudentName");
                student[2] = rs.getString("FatherName");
                student[3] = rs.getString("MotherName");
                student[4] = rs.getString("StuEmail");
                student[5] = rs.getString("Course");

                students.add(student);
            }

            request.setAttribute("students", students);
            request.getRequestDispatcher("DisplayAllStudents.jsp")
                   .forward(request, response);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
