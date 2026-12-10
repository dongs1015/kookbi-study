<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gallery.*" %>
<%@ page import="java.util.*" %>
<jsp:useBean id="gdao" class="com.yong.gallery.GalleryDAO"></jsp:useBean>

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
section div{
	text-align: right;
}
section div input{
	margin-right: 65px;
}
section table{
	width: 550px;
	margin: 0px auto;
	border-top: 3px double darkblue;
	border-bottom: 3px double darkblue;
	border-spacing: 0px;
}
section table th{
	background-color: skyblue;
}
section img{
	width:120px;
	height: 120px;
}
</style> 
<script>
function openImgUpload(){
	window.open('galleryUpload.jsp', 'galleryUpload','width=450px, height=250px');
}
</script>
</head>
<body>
<%@include file="/header.jsp" %>
<section>
<article>
	<h2>이미지 갤러리</h2>
	<div>
	<%
	if(sname==null){
		
	}else{
		%><input type="button" value="이미지 올리기" onclick="openImgUpload();"><% 
	}
	 %>
	</div>
	<table border="1">
	<thead>
		<tr>
			<th>번호</th>
			<th>이미지</th>
			<th>파일명</th>
			<th>작성자</th>
			<th>삭제</th>
		</tr>
		</thead>
		<tbody>
		<%
		ArrayList<GalleryDTO> arr =gdao.galleryList();
		if(arr==null||arr.size()==0){
			%>
			<tr>
				<td colspan="5" align="center">
				등록된 이미지가 없습니다.
				</td>
			</tr>
			<% 
		}else{
			for(int i=0;i<arr.size(); i++){
				%> 
				<tr>
					<td><%=arr.get(i).getIdx() %></td>
					<td><img src="upload/<%=arr.get(i).getNewimgname()%>"></td>
					<td><%=arr.get(i).getOldimgname() %></td>
					<td><%=arr.get(i).getWritername() %></td>
					<td>삭제</td>
				</tr>
				<% 
			}
		}
		%>
		</tbody>
	</table>
</article>
</section>
<%@include file="/footer.jsp" %>
</body>
</html>