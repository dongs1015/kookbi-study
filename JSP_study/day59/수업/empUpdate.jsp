<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
String idx_s=request.getParameter("idx");

if(idx_s==null || idx_s.equals("")){
	idx_s="0";
}


int idx=Integer.parseInt(idx_s);

Class.forName("oracle.jdbc.driver.OracleDriver");
String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn=DriverManager.getConnection(url, user, pwd);
String sql="select * from employee where idx = ?";
PreparedStatement ps = conn.prepareStatement(sql);
ps.setInt(1, idx);
ResultSet rs= ps.executeQuery();

if(!rs.next()){
	%>
	<script>
	window.alert('잘못된 사원번호 또는 퇴사사원의 사번입니다.');
	location.href='emp.jsp';
	</script>
	<% 
	return;
}

String name=rs.getString("name");
String email=rs.getString("email");
String dept=rs.getString("dept");

rs.close();
ps.close();
conn.close();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
<style>
h2{
	text-align: center;
}
fieldset{
	width: 550px;
	margin: 0px auto;
}
fieldset table{
	width: 400px;
	margin: 0px auto;
}
fieldset table td[colspan='2']{
	text-align: center;
}
</style>
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<article>
	<h2><%=idx %>사번의 사원정보 수정</h2>
	<form name="empUpdate" action="empUpdate_ok.jsp">
	<fieldset>
		<legend>사원 정보 수정</legend>
		<table>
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
		<tr>
			<td colspan="2">
				<input type="submit" value="정보수정">
				<input type="button" value="취소하기" id="returnBack">
				<input type="hidden" name="idx" value="<%=idx %>">
		</tr>
	</table>
	</fieldset>
	</form>
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
<script>
var backBt=document.all.returnBack;
bacckBt.addEventLister('click',function(){location.href='emp.jsp';})
</script>
</html>