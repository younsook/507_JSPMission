package common;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletContext;

public class JDBConnect {
	private Connection con;

	
	public JDBConnect() {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			String url = "jdbc:mysql://localhost:3306/world";
			String id = "musthave";
			String pwd = "tiger";
			con = DriverManager.getConnection(url, id, pwd);
			
			System.out.println("DB 연결 성공(기본 생성자)");

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			
		}
	}
	
	
	public Connection getCon() {
	    return con;
	}
	
	public void close() {
		try {
			if (con != null) con.close();
				System.out.println("JDBC 자원 해제");
			}catch (Exception e) {
				
			}
	}
}
