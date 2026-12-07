<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.net.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
<script>
function popupOpen(){
	window.open('popup.jsp', 'popup', 'width=450px,height=350px');
}
</script>
</head>
<%
Cookie cks[]=request.getCookies();
String lastDay="<h3 color='blue'>첫 방문이시군요!</h3>";

String popupck=null;

	if(cks!=null){
		for(int i=0; i<cks.length;i++){
			if(cks[i].getName().equals("lastDay")){
			lastDay="<h3 style='color:pink'>"+URLDecoder.decode(cks[i].getValue())+"</h3>";
				}
			if(cks[i].getName().equals("popupck")){
				popupck="ajajdkljfaioj";
			}
		}	
	}
%>
<body <%=popupck==null?"onload='popupOpen();'":"" %>>
<%@include file="header.jsp" %>
<section> <!-- 목록 -->
	<article id="mainImg"> <!-- 주요내용 -->
	<img alt="메인이미지" src="img/gugu.jpg">
	</article>
	<article id="mainSubmenu">
		<h2>반갑습니다! 여러분!</h2>
		<div>
		<!--  -->
		<%
		Calendar now=Calendar.getInstance();
		int y=now.get(Calendar.YEAR);
		int m=now.get(Calendar.MONTH)+1;
		int d=now.get(Calendar.DATE);
		
		String str="마지막 접속일: "+y+"년 "+m+"월 "+d+"일";
		
		str=URLEncoder.encode(str);
		Cookie ck=new Cookie("lastDay",str);
		ck.setMaxAge(60*60*24*30);
		response.addCookie(ck);
		%>
		</div>
		<ul>
			<li><a href="requestTest.jsp">request객체 정보들..</a></li>
			<li><a href="formTest.jsp">폼 파라미터 테스트</a></li>
			<li><a href="cal.jsp">사칙 계산기</a></li>
			<li><a href="emp.jsp">사원관리프로그램(기본형)</a></li>
			<li><a href="emp/emp2.jsp">"사원관리프로그램(Beans방식)</a></li>
			<li><a href="member/memberFind.jsp">회원 검색</a></li>
		</ul>
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>