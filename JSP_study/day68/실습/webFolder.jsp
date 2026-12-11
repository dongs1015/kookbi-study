<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.io.File" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="/myweb/css/mainLayout.css">
<style>
h2{
	text-align:center;
}
fieldset li{
	list-style-type:none;
}
</style>
</head>
<body>
<%@include file="../header.jsp" %>
<%
String path =application.getRealPath("/upload/"+ sid);
File f =new File(path);

File[] list = f.listFiles();
long limit = 10*1024*1024;
long used=0;
if(list != null){
	for(int i =0; i<list.length; i++){
		if(list[i].isFile()){
			used += list[i].length();
		}
	}
}
long free = limit-used;
%>
<section>
<% 
if(sid==null){
	%>
	<h2>로그인후 사용가능합니다.</h2>
	<% 
}else{
	%>
<article>
	<h2><a href="/myweb/webfolder/drive.jsp">Y드라이브</a></h2>
	<fieldset>
		<legend>용량정보</legend>
		<ul>
			<li>총 용량:<progress value="<%=limit%>" max="<%=limit%>"></progress>[<%=limit/1024/1024%>MB]</li>
			<li>사용용량:<progress value="<%=used%>" max="<%=limit%>"></progress>[<%=used/1024/1024 %>MB]</li>
			<li>남은 용량:<progress value="<%=free%>" max="<%=limit%>"></progress>[<%=free/1024/1024 %>MB]</li>
		</ul>
	</fieldset>
	<input type="button" value="파일올리기">
	<input type="button" value="폴더만들기"><br>
	<table border="1">
		<thead>
			<tr>
				<th>분류</th>
				<th colspan="4">파일 및 폴더명</th>
				<th>삭제</th>
			</tr>
		</thead>
		<tbody>
			<tr>
				<td></td>
				<td colspan="4"></td>
				<td></td>
			</tr>
		</tbody>
	</table>
</article>
	<% 
}
%>


</section>
<%@include file="../footer.jsp" %>
</body>
</html>