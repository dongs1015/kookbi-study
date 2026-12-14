<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import = "java.util.*" %>
<%@ page import = "com.yong.bbs.*" %>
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
	width : 550px;
	margin : 0px auto;
	boder-spacing:0px;
}
</style>
</head>
<body>
<%@include file="../header.jsp" %>
<section>
<article>
	<h2>자유게시판</h2>
	<form name="bbsList" action="bbsWrite.jsp">
	<table border="1">
	<thead>
		<tr>
			<th>번호</th>
			<th>제목</th>
			<th>작성자</th>
			<th>작성일</th>
			<th>조회수</th>
		</tr>
	</thead>
	<tbody>
		<%
		ArrayList<BbsDTO> arr = bdao.bbsList();
		if(arr==null||arr.size()==0){
			%>
			<tr>
				<td colspan="5" align="center">
				등록된 게시글이 없습니다.
				</td>
			</tr>
			<% 
		}else{
			for(int i=0; i<arr.size(); i++){
				%>
				<tr>
					<td><%=arr.get(i).getIdx() %></td>
					<td><a href="bbsContent.jsp?idx=<%=arr.get(i).getIdx()%>"><%=arr.get(i).getTitle()%></a></td>
					<td><%=arr.get(i).getWriter() %></td>
					<td><%=arr.get(i).getWritedate() %></td>
					<td><%=arr.get(i).getReadnum() %></td>
				</tr>
				<% 
			}
		}
		%>
		<tr>
			<td colspan="3">1 </td>
			<td colspan="2"><input type="submit" value="글쓰기" style="width :100%"></td>
		</tr>
	</tbody>
	</table>
	</form>
</article>
</section>
<%@include file="../footer.jsp" %>
</body>
</html>