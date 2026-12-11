<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.io.File" %>
<useBean id="gdao" class="com.yong.gallery.GalleryDAO"></useBean>

<%
String mySid = (String)session.getAttribute("sid");

String path = application.getRealPath("/upload/"+mySid);
File f = new File(path);
String msg = null;
if(!f.exists()){
	f.mkdirs();
	msg = "개인폴더가 만들어졌습니다.";
}
%>

<%
if(msg != null){
%>
<script>
alert('<%=msg%>');
</script>
<%
}
%>
<script>
location.href='webFolder.jsp';
</script>