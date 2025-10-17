<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="common.JDBConnect" %>
<%@ page import="java.sql.*" %>    
<%
// 🔌 JDBC 연결 import
JDBConnect jdbc = new JDBConnect();   // JDBC 연결 객체 생성
Connection conn = jdbc.getCon();      // Connection 얻기
PreparedStatement psmt = null;
ResultSet rs = null;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>국가명 검색</title>
</head>
<body>

<h2>국가명의 도시명, 인구 검색</h2>

<form method="get" action="dbmission03.jsp">
        국가명 입력 (예: Asia Africa North America Europe) <input type="text" name="name" />
        <input type="submit" value="검색">
</form>
<%
		String param = request.getParameter("name");
		int minPopulation = 0;

if (param != null && !param.trim().equals("")) {
  
    try {	

    	String sql = "SELECT c.Name AS CityName, c.Population, co.Name AS CountryName " +
                "FROM City c " +
                "JOIN Country co ON c.CountryCode = co.Code " +
                "WHERE co.Name LIKE ?";
        psmt = conn.prepareStatement(sql);
        psmt.setString(1, param + "%"); 
        rs = psmt.executeQuery();
%>   
		 <h3><%= param %>국가 코드의 도시 목록</h3>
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