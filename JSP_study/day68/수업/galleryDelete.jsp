<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="gdao" class="com.yong.gallery.GalleryDAO"></jsp:useBean>


<%
int idx=Integer.parseInt(request.getParameter("idx"));
String filename=request.getParameter("filename");

String absPath =request.getRealPath("/gallery/upload/"+filename);

int result=gdao.imgDelete(idx, absPath);
String msg=result>0?"이미지 삭제 성공!":"이미지 삭제 실패!";
%>

<script>
window.alert('<%=msg%>');
location.href='imageGallery.jsp'
</script>