<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.bbs.BbsDTO" %>
<jsp:useBean id="gdao" class="com.yong.bbs.BbsDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
<style>
h2{
	text-align:center;
}
section table{
	width:550px;
	margin:0px auto;
	boder-spacing: 0px;
}
article a{
	margin:opx auto;
}
</style>
</head>
<%
int idx = Integer.parseInt(request.getParameter("idx"));
BbsDTO dto = gdao.bbsContent(idx);
%>
<body>
<%@include file="../header.jsp" %>
<section>
<article>
	<h2>자유게시판 본문</h2>
	<table border="1">
		<thead>
			<tr>
				<th>번호</th>
				<td><%=dto.getIdx() %></td>
				<th>작성날짜</th>
				<td><%=dto.getWritedate() %></td>
			</tr>
			<tr>
				<th>작성자</th>
				<td><%=dto.getWriter() %></td>
				<th>조회수</th>
				<td><%=dto.getReadnum() %></td>
			</tr>
		</thead>
		<tbody>
			<tr>
				<td>제목</td>
				<td colspan="3"><%=dto.getTitle() %></td>
			</tr>
			<tr>
				<td colspan="4"><%=dto.getContent() %></td>
			</tr>
		</tbody>
	</table>
		<a href="bbsList.jsp">목록</a>
</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>