package com.student;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnections {
	
	private DBConnections() {
		
	}
	public static Connection getconnection() {
		Connection con=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/Studentmanagement","root","Rama@1122");
			return con;
		}
		catch(Exception e) {
			System.out.println(e);
		}
		return con;
		
	}

}
