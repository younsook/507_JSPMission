<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
//무조건 String 으로 가져온다.
String val = request.getParameter("val");
int dan = 3;

if (val != null){
	dan = Integer.parseInt(val); //문자(val)를 숫자(int)로 바꿔서 dan 변수에 저장
	if (dan < 2 || dan > 9){
		dan = 3;  
	} 
}

int endDan = 1 + dan; // 2단부터 danCount개의 단
%>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>gugudan4</title>
</head>
<body>
<!-- 
http://localhost:8080/JSPMission/gugudan4.jsp?val=6
출력: 2~9단까지출력을하는데, 파라미터에입력된개수의단을수평출력
파라미터가없으면default로val=3으로실행 
http://localhost:8080/JSPMission/gugudan4.jsp
-->
<%-- <h2><%= dan %>단 입니다.</h2> --%>
<%
// for(int j=1;j<=9;j++){
// 	out.println(dan+"*"+j+"="+(dan*j)+"<br>");
// }
%>

<table >
	<tr class="title">
        <% for(int i=2; i<=endDan; i++) { %>
            <td><%= i %>단</td>
        <% } %>
    </tr>
    
    <% for(int j=1;j<=9;j++) { %>
    <tr>
	    <% for (int i = 2; i <= endDan; i++) { %>
	    	<td><%= i %>* <%= j %> = <%=(i * j) %></td>
	    <% } %>
    </tr>
    <% } %>
    
</table>

</body>
</html>