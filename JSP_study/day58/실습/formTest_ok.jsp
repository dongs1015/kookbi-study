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
<%@include file="header.jsp" %>
<section>
	<article>
		<h2>폼페이지로부터 넘어온 데이터</h2>
		<%
		String name=request.getParameter("name");
		String pwd=request.getParameter("pwd");
		String se=request.getParameter("se");
		//String cbs=reques.getParmeter("cbs") 값이 여러개라 하나만받는getparameter는 불간능
		
		String[] cbs=request.getParameterValues("cbs");
		%>
		<h3>넘어온 이름값:<%=name %></h3>
		<h3>넘어온 비밀번호:<%=pwd %></h3>
		<h3>넘어온 성별:<%=se %></h3>
		<h3>취미: <% if (cbs != null) {
		    for (int i=0; i<cbs.length; i++) { 
		        out.print(cbs[i] + " ");
//if를 쓰지않고 이렇게만 할경우 아무것도 클릭하지 않을경우 null 이되서 length가 나오지 않게되서 오류가 발생
    		}}else if(cbs==null || cbs.length==0){
    			out.println("선택한 취미가 없습니다.");
//목적값이 있기때문에 뒤에가 null이 아닐경우만 뒤에를 실행한다 질문 두번 널인지 and 빈문자열인지 
    		} %></h3> 
		
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>
<!-- 		String pwd=request.getParameter("pwd");
		String se=request.getParameter("se");
		String cbs=request.getParameter("cbs"); -->