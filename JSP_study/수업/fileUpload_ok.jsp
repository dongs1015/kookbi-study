<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="com.oreilly.servlet.*"%>
<jsp:useBean id ="wf" class="com.yong.wf.WebFolderDAO" scope="session"></jsp:useBean>
<%
String abspath= wf.getAbspath()+"/"+wf.getCrpath();
MultipartRequest mr = new MultipartRequest(request, abspath,(int)wf.getFreeSize(),"utf-8");
%>
<script>
window.alert('파일업로드 성공!');
opener.location.href='webFolder.jsp?crpath=<%=wf.getCrpath()%>';
window.self.close();
</script>