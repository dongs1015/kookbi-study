<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>이것은 구구단입니다</h1>
<table border="1">
<%
for(int i=1; i<=9; i++){
	out.println("<tr>");
	for(int j=2; j<=9; j++){
		out.println("<td>"+j+"*"+i+"="+(j*i)+"</td>");
	}
	out.println("</tr>");
}
%>
</table>
<hr>
<table border="1" width="550" cellspacaing="0">
	<%for(int i=1; i<=9; i++){ %>
	<tr>
		<%for(int j=2;j<=9;j++){ %> 
		<td><%=j %>X<%=i %>=<%=i*j%></td>
		<%} %>
	</tr>	
	<%} %>
</table>
</body>
</html>