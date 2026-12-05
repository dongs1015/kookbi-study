<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import = "java.net.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>cookieTest.jpg</h1>

<%
//1.쿠키들을가져옴
Cookie cks[]=request.getCookies();
//2.키와 밸류찾기
if(cks !=null){ // 쿠키가 있는지 여부 체크하기
	for(int i=0; i<cks.length;i++){ 
		String key=cks[i].getName();
		String value=URLDecoder.decode(cks[i].getValue());
		out.println("<h3>key="+key+"/value="+value+"</h3>");
	}

}
%>

<%
String name="홍 길동";
name=URLEncoder.encode(name);

//1.쿠키 객체 생성
Cookie ck1=new Cookie("name",name);
//2.나이를 지정
ck1.setMaxAge(60*3);
//3.사용자 심기
response.addCookie(ck1);

Cookie ck2=new Cookie("age", "20"); // 내가 저장하는건 결국 텍스트파일이라 문자열이기에 문자열로 저장
ck2.setMaxAge(60*3);
response.addCookie(ck2);
%>
</body>
</html>