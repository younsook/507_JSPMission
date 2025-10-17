<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>gugudan2</title>
<style type="text/css">
table {
	border: 1px solid;
	border-collapse: collapse;
}
td, tr{
	border: 1px solid;
	padding: 4px 10px;
}
.title {
	text-align: center;
	background-color: lightgray;
	font-weight: bold;
}
</style>
</head>
<body>

<table >
	<tr class="title">
        <% for(int i=2; i<=9; i++) { %>
            <td><%= i %>단</td>
        <% } %>
    </tr>
    
    <% for(int j=1;j<=9;j++) { %>
    <tr>
	    <% for (int i = 2; i <= 9; i++) { %>
	    	<td><%= i %>* <%= j %> = <%=(i * j) %></td>
	    <% } %>
    </tr>
    <% } %>
    
 <%
//  for(int j=1;j<=9;j++) {
// 	out.println("<tr>");
//     for (int i = 2; i <= 9; i++) {
//         out.print("<td>" + i + " x " + j + " = " + (i * j) + "</td>");
//     }
//     out.println("</tr>");
//  }
 %>   
    
</table>

</body>
</html>