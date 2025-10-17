<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="common.JDBConnect" %>
<%@ page import="java.sql.*" %>    
<%
JDBConnect jdbc = new JDBConnect();   // JDBC 연결 객체 생성
Connection conn = jdbc.getCon();      // Connection 얻기
PreparedStatement psmt = null;
ResultSet rs = null;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>도시 인구 조회</title>
</head>
<body>

<h2>입력한 인구 수보다 많은 도시 목록</h2>

<form method="get" action="dbmission01.jsp">
        인구 수 입력: <input type="text" name="num" />
        <input type="submit" value="검색">
</form>
<%
		String param = request.getParameter("num");
		int minPopulation = 0;


if (param != null && !param.trim().equals("")) {
//        Connection conn = null;
//        PreparedStatement psmt = null;
//        ResultSet rs = null;

    
    try {
    	minPopulation = Integer.parseInt(param);
    	
    	// 🔌 JDBC 연결
//         Class.forName("com.mysql.cj.jdbc.Driver");
//         String url = "jdbc:mysql://localhost:3306/world";
//         String user = "musthave";
//         String password = "tiger";
         //conn = DriverManager.getConnection(url, user, password);

        String sql = "SELECT Name, CountryCode, Population FROM City WHERE Population > ?";
        psmt = conn.prepareStatement(sql);
        psmt.setInt(1, minPopulation);
        rs = psmt.executeQuery();
%>   
		 <h3><%= minPopulation %>명 이상 도시 목록</h3>
            <table border="1">
                <tr>
                    <th>도시명</th>
                    <th>국가코드</th>
                    <th>인구</th>
                </tr>
<%
            while (rs.next()) {
%>
                <tr>
                    <td><%= rs.getString("Name") %></td>
                    <td><%= rs.getString("CountryCode") %></td>
                    <td><%= rs.getInt("Population") %></td>
                </tr>
<%
            }
%> 
			</table>                              
<%
    } catch(Exception e){ 
    	 out.println("DB 오류: " + e.getMessage());
%>
<%-- 		 <p style="color:red;">오류 발생: <%= e.getMessage() %></p> --%>
<%
	} finally {
		try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (psmt != null) psmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
	}
%>

<%
} 
%>


</body>
</html>