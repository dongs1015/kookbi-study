<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
	width:450px;
	margin: 0px auto;
}
table{
	margin: 0px auto;
}
table td[colspan='2']{
	text-align: center;
}
</style>
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<article>
	<h2>사원 관리 프로그램(기본형)</h2>
	<form name="empAdd" action="empAdd_ok.jsp">
	<fieldset>
		<legend>사원등록</legend>
		<table>
			<tr>
				<th>사원이름</th>
				<td><input type="text" name="name"></td>
			</tr>
			<tr>
				<th>E-mail</th>
				<td><input type="text" name="email"></td>
			</tr>
			<tr>
				<th>부서명</th>
				<td><input type="text" name="dept"></td>
			</tr>
			<tr>
				<td colspan="2">
					<input type="submit" value="사원등록">
					<input type="reset" value="다시작성">
				</td>
			</tr>
		</table>
	</fieldset>
	</form>
	<form name="empDel" action="empDel_ok.jsp">
		<fieldset>
		<legend>사원삭제</legend>
		<table>
			<tr>
				<td>이름</td>
				<td><input type="text" name="name"></td>
				<td><input type="submit" value="삭제"></td>
			</tr>
		</table>
	</fieldset>
	</form>
	<fieldset>
		<form name="empList" action="empList.jsp">
		<legend>사원목록</legend>
		<table>
			<tr>
				<td><input type="submit" value="사원목록 전체보기"></td>
			</tr>
		</table>
		</form>
	</fieldset>
	</article>
	<article>
	<form name="empse" action="empSearch.jsp">
		<fieldset>
		<legend>사원검색</legend>
		<table>
			<tr>
			<td>이름</td>
			<td><input type="text" name="name"></td>
			<td><input type="submit" value="사원검색"></td>
			</tr>
		</table>
		</fieldset>
		</form>
	</article>
	<article>
	<form name="empUpdate" action="empUpdate.jsp">
	<fieldset>
	<legend>사원수정</legend>
	<table>
		<tr>
		<td>사원번호</td>
		<td><input type="text" name="idx"></td>
		<td><input type="submit" value="수정"></td>
		</tr>
	</table>
	</fieldset>
	</form>
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>