package com.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * Servlet implementation class SignUp
 */
@WebServlet("/SignUp")
public class SignUp extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		Connection con;
		con=DBConnections.getconnection();
		if(con !=null) {
			String query ="insert into user(StudentId,StudentName,FatherName,MotherName,StuEmail,Course) values(?,?,?,?,?,?)";
			try {
				PreparedStatement psmt=con.prepareStatement(query);
				psmt.setInt(1,Integer.parseInt(request.getParameter("studentId")));
				psmt.setString(2,request.getParameter("studentName"));
				psmt.setString(3,request.getParameter("fatherName"));
				psmt.setString(4,request.getParameter("motherName"));
				psmt.setString(5,request.getParameter("email"));
				psmt.setString(6,request.getParameter("course"));
				int rows=psmt.executeUpdate();
				PrintWriter writer=response.getWriter();
				if (rows > 0) {
	                response.sendRedirect("AdminDashBoard.jsp");
	            } else {
	                response.sendRedirect("createStudent.jsp?error=1");
	            }
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}
	}

}
