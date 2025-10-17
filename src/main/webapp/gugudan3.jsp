<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%= request.getMethod() %>
<%
//무조건 String 으로 가져온다.
String val = request.getParameter("val");
int dan = 2;

if (val != null){
	dan = Integer.parseInt(val); //문자(val)를 숫자(int)로 바꿔서 dan 변수에 저장
	if (dan < 2 || dan > 9){
		dan = 2;  
	}
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>gugudan3</title>
</head>
<body>

<!-- 
http://localhost:8080/JSPMission/gugudan3.jsp?val=9
/webapp/gugudan2.jsp?val=3 
파라미터에 입력된 단만 출력
파라미터가 없으면 default로 2단 출력 
2~9단까지만 출력
-->
<h2><%= dan %>단 입니다.</h2>
<%
for(int j=1;j<=9;j++){
	out.println(dan+"*"+j+"="+(dan*j)+"<br>");
}
%>
</body>
</html>