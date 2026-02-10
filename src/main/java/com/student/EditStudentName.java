package com.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;


@WebServlet("/EditStudentName")
public class EditStudentName extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Connection con=DBConnections.getconnection();
		try {
			PreparedStatement psmt=con.prepareStatement("update user set StudentName=? where StudentId=?");
			psmt.setString(1, request.getParameter("UpdatedName"));
			psmt.setInt(2,Integer.parseInt(request.getParameter("SId")));
			int i=psmt.executeUpdate();
			if(i>=1) {
				response.sendRedirect("EditStudent.jsp?success=1");
			}
			else {
				request.setAttribute("errorMsg", "Invalid Student Id");
                request.getRequestDispatcher("EditStudent.jsp").forward(request, response);;
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
