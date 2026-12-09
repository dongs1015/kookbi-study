<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.*" %>
<%

String savepath=request.getRealPath("testUpload");

int size=10485760;

MultipartRequest mr=
	new MultipartRequest(request,savepath,size,"utf-8",new DefaultFileRenamePolicy());

String originName=mr.getOriginalFileName("upload");
String newFileName=mr.getFilesystemName("upload");

System.out.println("ori="+originName+"/new"+newFileName);

%>
<script>
window.alert("ok!");
location.href='/myweb';
</script>
