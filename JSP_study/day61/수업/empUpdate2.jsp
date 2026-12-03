<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="com.yong.emp.*" %>
<jsp:useBean id="edto" class="com.yong.emp.EmpDTO"></jsp:useBean>
<jsp:setProperty property="*" name="edto" />
<jsp:useBean id="edao" class="com.yong.emp.EmpDAO"></jsp:useBean>

<%
String idx_s=request.getParameter("idx");
if(idx_s==null|idx_s.equals("")){
	idx_s="0";
}
int idx=Integer.parseInt(idx_s);
EmpDTO dto=edao.empUpdateFind(idx);

if(dto==null){
	%>
	<script>
	widnow.alert('퇴사한 사원이거나 잘못된 사원번호입니다.')
	location.href='emp2.jsp';
	</script>
	<%
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="/myweb/css/mainLayout.css">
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
<%@include file="../header.jsp" %>
<section>
	<article>
	<h2><%=dto.getIdx() %>사번의 사원정보 수정</h2>
	<form name="empUpdate_ok" action="empUpdate2_ok.jsp">
	<input type="hidden" name="idx" value="<%=dto.getIdx() %>">
	<fieldset>	
	<table>
		<tr>
			<td>사원번호</td>
			<td><%=dto.getIdx()%></td>
		</tr>
		<tr>
			<td>사원이름</td>
			<td><input type="text" name="name" value="<%=dto.getName()%>"></td>
		</tr>
		<tr>
			<td>E-mail</td>
			<td><input type="text" name="email" value="<%=dto.getEmail()%>"></td>
		</tr>
		<tr>
			<td>부서명</td>
			<td><input type="text" name="dept" value="<%=dto.getDept()%>"></td>
		</tr>
		<tr>
			<td colspan="2">
			<input type="submit" value="수정하기">
			<input type="button" value="취소하기" onclick="location.href='emp2.jsp'">
			</td>
		</tr>
		</table>
		</fieldset>
		</form>
		</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>