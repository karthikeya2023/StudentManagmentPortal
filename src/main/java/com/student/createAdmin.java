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

@WebServlet("/createAdmin")
public class createAdmin extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("Id"));
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnections.getconnection();

            // Check if admin already exists
            PreparedStatement check =
                con.prepareStatement("SELECT * FROM admin WHERE Aemial=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                response.sendRedirect("CreateAdmin.jsp?error=1");
                return;
            }

            PreparedStatement ps =
                con.prepareStatement(
                    "INSERT INTO admin(AdminId,Aemial,Apassword) VALUES(?,?,?)");

            ps.setInt(1, id);
            ps.setString(2, email);
            ps.setString(3, password);

            ps.executeUpdate();

            response.sendRedirect("createAdmin.jsp?success=1");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
