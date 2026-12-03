<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="java.sql.*" %>
<%@ page import ="com.yong.emp.*" %>
<jsp:useBean id="edto" class="com.yong.emp.EmpDTO"></jsp:useBean>
<jsp:setProperty property="*" name="edto" />
<jsp:useBean id="edao" class="com.yong.emp.EmpDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
</head>
<body>
<%@include file="../header.jsp" %>
<section>
<%
EmpDTO result = edao.empSearch(edto);
%>
	<h2>사번의 사원정보 수정</h2>
	<form name="empUpdate_ok" action="empUpdate2_ok.jsp">
	<table border="1">
		<tr>
			<td>사원번호</td>
			<td><%=result.getIdx() %></td>
		</tr>
		<tr>
			<td>사원이름</td>
			<td><input type="text" name="name" value="<%=result.getName()%>"></td>
		</tr>
		<tr>
			<td>E-mail</td>
			<td><input type="text" name="email" value="<%=result.getEmail()%>"></td>
		</tr>
		<tr>
			<td>부서명</td>
			<td><input type="text" name="dept" value="<%=result.getDept()%>"></td>
		</tr>
	</table>
		<input type="submit" value="수정하기">
		<input type="button" value="취소하기" onclick="location.href='emp2.jsp'">
		</form>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>