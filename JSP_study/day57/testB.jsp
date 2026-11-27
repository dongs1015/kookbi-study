<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>HTML에서 작성한 문자열</h1>
<!-- html에서 작성한 주석 -->
<%// 이곳은 자바코드를 작성할수 있는 영역!
/**/
/***/
System.out.println("이것은 스크립트 릿에서 작성한 문장!");
/*출력 기본객체 : out (printWriter)*/
out.println("<h2>이것도 스크립트 릿에서 작성한 문장</h2>");
String str="java";

out.println("<h2>str="+str+"</h2>");
%>
<%!
String str="jsp";

public int getSumNum(int num1,int num2){
	int result=num1+num2;
	return result;
}
%>
<%out.println("<h2>str="+this.str+"</h2>"); 
out.println("<h3>3+5="+getSumNum(3,5)+"</h3>");
%> <!-- 기존 str은 지역변수 다음 str은 전역변수 -->
<h2>str=<%=str %></h2>
<h2>6+8=<%=getSumNum(6,8) %></h2>
<%
Calendar now=Calendar.getInstance();
int y=now.get(Calendar.YEAR);
int m=now.get(Calendar.MONTH)+1;
int d=now.get(Calendar.DATE);

out.println("<h1>"+y+"년"+m+"월"+d+"일</h1>");
%>
</body>
</html>