<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<%
String idx=request.getParameter("idx");
String name=request.getParameter("name");
String email=request.getParameter("email");
String dept=request.getParameter("dept");

Class.forName("oracle.jdbc.driver.OracleDriver");

String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn=DriverManager.getConnection(url, user, pwd);

String sql="select * from employee";

PreparedStatement ps = conn.prepareStatement(sql);
ResultSet rs=ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>사원 목록</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
<style>
h1{
	text-align:center;
}
form{
	text-align:center;
}
table{
	margin: 0px auto;
}
</style>

</head>
<body>
<%@include file="header.jsp" %>
	<h1>사원 목록 전체보기</h1>
	<form>
	<table border="1">
		<tr>
			<th>사원번호</th>
			<th>사원이름</th>
			<th>E-mail</th>
			<th>부서명</th>
		</tr>
		<%
		while(rs.next()){
		%>
			<tr>
				<td><%=rs.getInt("idx")%></td>
				<td><%=rs.getString("name") %></td>
				<td><%=rs.getString("email") %></td>
				<td><%=rs.getString("dept") %></td>
			</tr>
		
		<%
		}
		%>
	</table>
	</form>
<%@include file="footer.jsp" %>
</body>
</html>


<% 
ps.close();
conn.close();

%>
