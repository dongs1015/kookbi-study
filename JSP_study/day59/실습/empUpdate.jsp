<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
</head>
<%
String idx=request.getParameter("idx");
String name="";
String email="";
String dept="";

Class.forName("oracle.jdbc.driver.OracleDriver");
String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn=DriverManager.getConnection(url, user, pwd);
String sql="select * from employee where idx = ?";
PreparedStatement ps = conn.prepareStatement(sql);
ps.setString(1, idx);
ResultSet rs= ps.executeQuery();
if(rs.next()){
	name=rs.getString("name");
	email=rs.getString("email");
	dept=rs.getString("dept");
}
rs.close();
ps.close();
conn.close();
%>
<body>
<%@include file="header.jsp" %>
<section>
	<article>
	<h2><%=idx %>사번의 사원정보 수정</h2>
	<form name="empEdit" action="empUpdate_ok.jsp">
	<table border="1">
		<tr>
			<td>사원번호</td>
			<td><%=idx%>번</td>
		</tr>
		<tr>
			<td>사원이름</td>
			<td><input type="text" name="name" value="<%=name%>"></td>
		</tr>
		<tr>
			<td>E-mail</td>
			<td><input type="text" name="email" value="<%=email%>"></td>	
		</tr>
		<tr>
			<td>부서명</td>
			<td><input type="text" name="dept" value="<%=dept %>"></td>
		</tr>
	</table>
		<input type="submit" value="수정하기">
		<input type="button" value="취소하기" onclick="location.href='emp.jsp'">
		<input type="hidden" name="idx" value=<%=idx %>>
	</form>
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>