<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
<style>
h2{
	text-align : center;
}
fieldset{
	width:450px;
	margin: 0px auto;
}
table{
	margin: 0px auto;
}
</style>

</head>
<body>
<%@include file="../header.jsp" %>
<section>
	<article>
		<form name="memeberJoin" action="memberJoin_ok.jsp">
		<fieldset>
			<h2>회원가입</h2>
			<table>
				<tr>
					<td>아이디</td>
					<td><input type="text" name="id" readonly></td>
					<td><input type = "button" value="중복검사" 
					onclick="window.open('idCheck.jsp','popup','width=550,height=400')"></td>
				</tr>
				<tr>
					<td>이름</td>
					<td><input type="text" name="name"></td>
				</tr>
				<tr>
					<td>비밀번호</td>
					<td><input type="text" name="pwd"></td>
				</tr>
				<tr>
					<td>E-mail</td>
					<td><input type="text" name="email"></td>
				</tr>
				<tr>
					<td>주소</td>
					<td><input type="text" name="addr"></td>
				</tr>
				<tr>
					<td>전화번호</td>
					<td><input type="text" name="tel"></td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit" value="회원가입">
						<input type="reset" value="다시작성">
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