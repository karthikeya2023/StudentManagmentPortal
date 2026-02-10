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

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String path = request.getContextPath();

        try {
            Connection con = DBConnections.getconnection();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE Aemial=? AND Apassword=?");

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
               
                response.sendRedirect("AdminDashBoard.jsp");
            } else {
            	request.setAttribute("errorMsg", "Invalid Email or Password");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
