<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1 style="color:blue;">super.jsp입니다.</h1>
<%
String str="Java";
%>
<h1 style="color:blue;">super.jsp에서 출력한 문장A.</h1>

<h1 style="color:blue;">super.jsp의 str값:<%=str %>.</h1>

<jsp:include page="sub.jsp">
	<jsp:param value= "<%=str %>" name="str"/>
</jsp:include>

<h1 style="color:blue;">super.jsp에서 출력한 문장B.</h1>


</body>
</html>