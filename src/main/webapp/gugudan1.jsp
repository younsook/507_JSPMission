<%@page import="java.io.PrintWriter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%!
void printGugudan(int dan, JspWriter out) throws Exception{
	for(int j=1;j<=9;j++){
		out.println(dan+"x"+j+"="+(dan*j)+"<br/>");
	}
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>gugudan1</title>
</head>
<body>
<%

for (int i=2; i<=9;i++){
	out.println("<h3>"+i+"단"+"</h3>");
	printGugudan(i, out);
	out.println("<br/>");
} 


/* 
for (int i=2; i<=9;i++){
	out.println("<h3>"+i+"단"+"</h3>");
	for(int j=1;j<=9;j++){
		out.println(i+"x"+j+"="+(i*j)+"<br/>");
	} 
	out.println("<br/>");
}  
*/
%>


</body>
</html>