<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<section>
	<h2>아티스트샵 검색</h2>
	<form action="${pageContext.request.contextPath}/gd/gd_artist_search.jsp" method="get">
		<input type="text" name="search">
		<button type="submit">검색</button>
	</form>
	<%
	// idol_group dto, dao 나오면 그때 추가
	%>
</section>
</body>
</html>