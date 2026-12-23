<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.main.*" %>
<%@ page import="java.util.*" %>
<jsp:useBean id="mdao" class="com.yong.main.MainDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>아티스트 검색</title>
<style>
body{
	margin: 0px;
	padding: 20px;
	font-family: sans-serif;
	color: #222
}
h2{
	font-size: 18px;
	margin: 0 0 16px;
}
form{
	display: flex;
	gap: 8px;
	margin-bottom: 16px;
}
form input{
	flex: 1;
	padding: 10px 12px;
	border: 1px solid #ccc;
	border-radius: 6px;
	font-size: 14px;
}
form button{
	padding: 0px 16px;
	border: none;
	border-radius: 6px;
	background: #222;
	color: #fff;
	cursor: pointer;
}
.gd-search-item{
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 10px 4px;
	border-bottom: 1px solid #eee;
	color: #222;
	text-decoration: none;
}
.gd-search-item img{
	width: 44px;
	height: 44px;
	border-radius: 50%;
	object-fit: cover;
}
.gd-search-item:hover{
	background: #f7f7f7;
}
.gd-search-name{
	font-size: 15px;
}
.gd-search-empty{
	padding: 40px 0;
	text-align: center;
	color: #999;
}
</style>
</head>
<% 
request.setCharacterEncoding("utf-8");

String search=request.getParameter("search");
if(search == null){
	search="";
}
search = search.trim();

List<MainDTO> allList = mdao.getAllGroupList(0);
List<MainDTO> resultList = new ArrayList<MainDTO>();

for(int i =0; i<allList.size(); i++){
	MainDTO artist = allList.get(i);
	
	if(search.equals("") || artist.getGroup_name().toLowerCase().contains(search.toLowerCase())){
			resultList.add(artist);
	}
}
%>
<body>
<section>
	<h2>아티스트샵 검색</h2>
	<form action="${pageContext.request.contextPath}/gd/gd_artist_search.jsp" method="get">
		<input type="text" name="search" value="<%=search%>">
		<button type="submit">검색</button>
	</form>
	<%
	if(resultList.size()==0){
		%>
		<p class="gd-search-empty">검색 결과가 없습니다</p>
		<% 
	}else{
		for(int i =0; i<resultList.size(); i++){
			MainDTO artist =resultList.get(i);
			%>
			<a href="#" class="gd-search-item" onclick="parent.location.href='${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=artist.getGroup_idx()%>'; return false;">
			<img src="${pageContext.request.contextPath}<%=artist.getIdol_icon_img()%>" alt="<%=artist.getGroup_name()%>">
			<span class="gd-search-name"><%=artist.getGroup_name()%></span>
			</a>
			<% 
		}
	}
	%>
</section>
</body>
</html>