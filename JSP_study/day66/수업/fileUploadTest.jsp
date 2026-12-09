<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/mainLayout.css">
</head>
<body>
<%@include file="header.jsp" %>
<section>
	<article>
		<h2>파일 업로드 테스트</h2>
		<form name="fileUpload" action="fileUploadTest_ok.jsp"
		method="post" enctype="multipart/form-data" >
		<fieldset>
			<legend>업로드테스트</legend>
			<label>파일 : </label>
			<input type="file" name="upload">
			<input type="submit" value="파일올리기">
		</fieldset>
		</form>
	</article>
</section>
<%@include file="footer.jsp" %>
</body>
</html>
