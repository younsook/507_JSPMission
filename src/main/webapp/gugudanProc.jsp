<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
String sel = request.getParameter("sel");
String val = request.getParameter("val");

if(sel.equals("3")){
	if(val == null || val.trim().equals("")){
		val = "2";
	}
}

if(sel.equals("4")){
	if(val == null || val.trim().equals("")){
		val = "3";
	}
}

String url = "gugudan"+sel+".jsp";
if(!sel.equals("1")&& !sel.equals("2")){
	url += ("?val="+val);
}
request.getRequestDispatcher(url).forward(request, response);

%>