<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script>
function autoWrite(){
	var fullAddr=document.fm.address.value;
	
	var z1=fullAddr.substring(1,6);
	var z2=fullAddr.substring(8);
	
	opener.document.join.zip.value=z1;
	opener.document.join.addr1.value=z2;
	
	window.self.close();
}
</script>
</head>
<body>
<form name="fm">
<fieldset>
	<legend>주소검색</legend>
	<label>주소입력:</label>
	<input type="text" name="address" size="45"><br>
	<input type="button" value="주소확인" onclick="autoWrite();">
</fieldset>
</form>
</body>
</html>