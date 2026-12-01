<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<%
String idx = request.getParameter("idx");
String name= request.getParameter("name");
String email=request.getParameter("email");
String dept=request.getParameter("dept");

Class.forName("oracle.jdbc.driver.OracleDriver");
String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn = DriverManager.getConnection(url, user, pwd);
String sql = "update employee set name=? , email=?, dept=? where idx=?";
PreparedStatement ps = conn.prepareStatement(sql);
ps.setString(1, name);
ps.setString(2, email);
ps.setString(3, dept);
ps.setString(4, idx);

int count=ps.executeUpdate();

ps.close();
conn.close();
%>
<body>
<script>
window.alert('사번 수정 완료!');
location.href = 'emp.jsp';
</script>>
</body>
</html>