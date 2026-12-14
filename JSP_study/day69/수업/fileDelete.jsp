<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="java.io.File" %>
<%
String sid= (String)session.getAttribute("sid");
String name =request.getParameter("name");

File target = new File(application.getRealPath("webfolder/upload")+"/"+sid+"/"+name);
if(target.exists()){
	target.delete();
}
%>
<script>
location.href='webFolder.jsp'
</script>
