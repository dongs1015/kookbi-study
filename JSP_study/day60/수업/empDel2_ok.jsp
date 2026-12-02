<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="edto" class="com.yong.emp.EmpDTO"></jsp:useBean>
<jsp:setProperty property="*" name="edto" />
<jsp:useBean id="edao" class="com.yong.emp.EmpDAO"></jsp:useBean>
<%
int result=edao.empDel(edto);
String msg=result>0?"사원삭제성공!":"사원삭제실패";
%>
<script>
window.alert('<%=msg%>');
location.href='emp2.jsp'
</script>
