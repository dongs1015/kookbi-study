<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<article>
		<h2>사칙 계산 결과</h2>
		<%
		int num1=Integer.parseInt(request.getParameter("num1"));
		String op=request.getParameter("op");
		int num2=Integer.parseInt(request.getParameter("num2"));
		int result=0;
		
		if (op.equals("+")){
			result= num1 + num2;
		}else if(op.equals("-")){
			result=num1 - num2;
		}else if(op.equals("*")){
			result= num1 * num2;
		}else if(op.equals("/")){
			result=num1 / num2;
		}
		%>
		<h3><%=num1+" "+op+" "+num2+" = "+result %></h3>
		
		
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>