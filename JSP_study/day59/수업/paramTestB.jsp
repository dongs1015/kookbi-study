<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<%
String name=request.getParameter("name");
String age=request.getParameter("age");
%>
<body>
<h1>paramTestB.jsp</h1>
<form name="fm" action="paramTestC.jsp">
<input type="hidden" name="name" value="<%=name%>"> <!--request객체는 바로 다음까지만 데이터를넘길수있어서 form 태그를 사용해서 정보를 보관하고 넘긴다 -->
<input type="hidden" name="age" value="<%=age %>">
주소:<input type="text" name="addr" > <br>
전화번호:<input type="text" name="tel"><br>
<input type="submit" value="넘기기">
</form>

</body>
</html>