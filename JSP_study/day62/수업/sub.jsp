<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1 style="color:red;">sub.jsp입니다.</h1>
<%
String str2="JSP";
String str=request.getParameter("str");
String temp=request.getParameter("temp");
%>
<h1 style="color:red;">sub.jsp에서 출력한 문장A.</h1>
<h1 style="color:red;">sub.jsp의 str2의 값:<%=str2 %></h1>

<h1 style="color:green">super에서 가져온 str:<%=str2 %></h1>
<h1 style="color:pink">super에서 파라미터로 전달한 temp:<%=temp %></h1>

<h1 style="color:red;">sub.jsp에서 출력한 문장B.</h1>
</body>
</html>