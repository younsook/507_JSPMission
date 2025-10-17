<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>구구단 Form(JSP)</title>
</head>
<body>
<form action="gugudanProc.jsp" method="post">
	<table>
		<tr>
			<td><input type="radio" name="sel" value="1" checked>Type1</td>
		</tr>
		<tr>
			<td><input type="radio" name="sel" value="2">Type2 :가로</td>
		</tr>
		<tr>
			<td><input type="radio" name="sel" value="3" >Type3 : 하나만</td>
		</tr>
		<tr>
			<td><input type="radio" name="sel" value="4" >Type4 : 여러개</td>
		</tr>
		<tr>
			<td><input type="text" name="val" value="2" >단수/열수</td>
		</tr>
		<tr>
			<td><input type="submit" value="선택" ></td>
		</tr>
	</table>
</form>
</body>
</html>