<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>sessionTest.jsp</h1>

<%
String keys[]=session.getValueNames();
out.println("<h2>현재 세션에 저장된 데이터 수:"+keys.length+"</h2>");
out.println("<h2>저장된 name값:"+session.getAttribute("name")+"</h2>");

Integer age=(Integer)session.getAttribute("age");
out.println("<h2>저장된 age값:"+age+"</h2>");

out.println("<hr>");
session.removeAttribute("name");

for(int i=0; i<keys.length; i++){
	out.println("<h3>저장된 key:"+keys[i]+"/value:"+session.getAttribute(keys[i])+"</h3>");	
}

%>
<!-- ----------- -->
<%
session.setAttribute("name", "홍 길동");
session.setAttribute("age", 20);
%>
</body>
</html>