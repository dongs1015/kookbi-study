<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
<%
String ref=request.getParameter("ref");
String lev=request.getParameter("lev");
String sunbun=request.getParameter("sunbun");
String title=request.getParameter("title");
%>
</head>
<body>
<%@include file="../header.jsp" %>
<section>
<article>
	<h2>자 유 게 시 판 답 변 쓰 기</h2>
	<form name="bbsReWrite" action="bbsReWrite_ok.jsp" method="post">
	<input type="hidden" name="ref" value="<%=ref%>">
	<input type="hidden" name="lev" value="<%=lev%>">
	<input type="hidden" name="sunbun" value="<%=sunbun%>">
		<table border="1">
		<thead>
			<tr>
				<th>작성자</th>
				<td><input type="text" name="writer"></td>
				<th>비밀번호</th>
				<th><input type="password" name="pwd"></th>
			</tr>
		</thead>
			<tr>
				<th>제목</th>
				<td colspan="3"><input type="text" name="title" value="Re:)<%=title%>"></td>
			</tr>
		<tbody>
			<tr>
				<td colspan="4">
				<textarea name="content" rows="10" cols="55" name="content"></textarea>
				</td>
			</tr>
			<tr>
				<td colspan="4" align="center">
			 		<input type="submit" value="글작성" >
					<input type="reset" value="다시작성">
				</td>
			</tr>	
		</tbody>
		</table>
	</form>
</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>