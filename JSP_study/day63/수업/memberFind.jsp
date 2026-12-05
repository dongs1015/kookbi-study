<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("utf-8");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
<style>
h2{
	text-align: center;
}
fieldset{
	width: 550px;
	margin: 0px auto;
	text-align: center;
}
article hr{
	width: 550px;
}
article div{
	text-align: center;
}
</style>
</head>
<body>
<%@include file="../header.jsp" %>
<section>
	<article>
		<h2>회원검색</h2>
		<form name="memberFind" action="memberFind.jsp" method="post">
		<fieldset>
			<legend>회원검색</legend>
			<select name="fkey">
				<option value="1">아이디</option>
				<option value="2">이름</option>
			</select>
			<input type="text" name="fvalue">
			<input type="submit" value="검색">
		</fieldset>
		</form>
	</article>
	<article>
	<hr>
	<div>
	<%
		if(request.getMethod().equals("GET")){
			%>
				<h3>위 검색란에 검색어를 입력해주세요.</h3>
			<% 
		}else{
			%>
				<jsp:include page="result.jsp"></jsp:include> <!-- 하나의 파라미터를 공유중 -->
			<% 
		}
	%>

	</div>
	<hr>
	</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>