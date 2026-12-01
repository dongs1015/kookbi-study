
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
</head>
<body>
<%@ include file="header.jsp"%>
<section>
	<article>
		<h2>reauest객체 정보들..</h2>
		<ul>
		<li>사용자 IP:<%=request.getRemoteAddr() %></li>
		<li>사용자 접속 port:<%=request.getRemotePort() %></li>
		<li>서버 제공 이름:<%=request.getServerName() %></li>
		<li>서버 제공 포트:<%=request.getServerPort() %></li>
		<li>사용자 접속 방식:<%=request.getMethod() %></li>
		<li>접속 프로토콜:<%=request.getProtocol() %></li>
		<li>사용자 접속 페이지:<%=request.getRequestURI() %></li>
		<li>서버의 절대경로:<%=request.getRealPath("/") %></li>
		</ul>
	</article>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>