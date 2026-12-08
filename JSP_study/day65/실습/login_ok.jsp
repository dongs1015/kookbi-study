<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="mdao" class="com.yong.member.MemberDAO" scope="session"></jsp:useBean>
<%
request.setCharacterEncoding("UTF-8");
String id=request.getParameter("id");
String pwd= request.getParameter("pwd");

int result=mdao.loginCheck(id, pwd);
String name = null;

if(result==1){
	name= mdao.getUserInfo(id);
	session.setAttribute("name", name);
}	
String msg=result>0?name+"님 환영합니다.":"아이디가 없습니다.or비밀번호가 틀립니다";

%>
<script>
if(<%=result%>==1){
	alert('<%=msg%>');
	opener.location.reload();
	window.close();
}else{
	alert('<%=msg%>');
	location.href='login.jsp';
}
</script>