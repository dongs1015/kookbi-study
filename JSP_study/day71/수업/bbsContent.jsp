<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.bbs.*" %>
<jsp:useBean id="bdao" class="com.yong.bbs.BbsDAO"></jsp:useBean>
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
String idx_s = request.getParameter("idx");
if(idx_s==null||idx_s.equals("")){
	idx_s="0";
}
int idx=Integer.parseInt(idx_s);
BbsDTO dto = bdao.bbsContent(idx);
if(dto==null){
	%>
	<script>
	window.alert('삭제된 게시글 또는 잘못된 접근입니다.')
	location.href='bbsList.jsp';
	</script>
	<%
	return;
}
%>
<body>
<%@include file="../header.jsp" %>
<section>
<article>
	<h2>자유게시판 본문보기</h2>
	<table border="1" width="550">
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
			<tr height="250">
				<td colspan="4" valign="top">
				<%=dto.getContent().replaceAll("\n", "<br>") %>
				</td>
			</tr>
			<tr>
				<td colspan="4" align="center">
				목록으로..
				</td>
			</tr>
		</tbody>
	</table>
</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>