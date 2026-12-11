<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

</head>
<body>
<form name="galleryUpload" action="galleryUpload_ok.jsp"
 method="post" enctype="multipart/form-data"> <!-- 외워야함 폴더 가능하게 해주는 속성 -->
<fieldset>
	<legend>이미지 올리기</legend>
	<label>이미지 : </label>
	<input type="file" name="imgUpload">
	<input type="submit" value="이미지올리기"> 
</fieldset>
</form>
</body>
</html>