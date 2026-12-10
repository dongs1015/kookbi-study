<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page import="com.oreilly.servlet.*"%>
<%@ page import="com.yong.gallery.*" %>
<jsp:useBean id="gdao" class="com.yong.gallery.GalleryDAO"></jsp:useBean>


<%
String savepath=request.getRealPath("gallery/upload");

MultipartRequest mr=
	new MultipartRequest(request,savepath,1024*1024*10,
			"utf-8",new DefaultFileRenamePolicy());

GalleryDTO dto=new GalleryDTO();
dto.setOldimgname(mr.getOriginalFileName("imgUpload"));
dto.setNewimgname(mr.getFilesystemName("imgUpload"));
dto.setWriterid((String)session.getAttribute("sid"));
dto.setWritername((String)session.getAttribute("sname"));
int result=gdao.InsertImage(dto);
String msg=result>0?"이미지 업로드 성공!":"이미지 업로드 실패!";
%>

<script>
window.alert('<%=msg%>');
opener.location.reload();
window.self.close();
</script>