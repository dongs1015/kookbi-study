<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="java.util.*" %>
<%@ page import = "com.yong.emp.*" %>
<jsp:useBean id="edto" class="com.yong.emp.EmpDTO"></jsp:useBean>
<jsp:setProperty property="*" name="edto" />
<jsp:useBean id="edao" class="com.yong.emp.EmpDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/mainLayout.css">
</head>
<body>
<%@include file="../header.jsp" %>
<section>
	<article>
	<h2>사원 정보</h2>
	<table>
	<thead>
		<tr>
			<th>사원번호</th>
			<th>사원이름</th>
			<th>E-mail</th>
			<th>부서명</th>
		</tr>
	</thead>
	<tbody>
	<%
	ArrayList<EmpDTO> arr=edao.empSearch(edto.getName());
	if(arr==null||arr.size()==0){
		%>
		<tr>
			<td>
			등록된 사원이없습니다
			</td>
		</tr>
		<% 
	}else{
		for(int i=0; i<arr.size(); i++){
			EmpDTO temp=arr.get(i);
			%>
			<tr>
				<td><%=temp.getIdx() %></td>
				<td><%=temp.getName() %></td>
				<td><%=temp.getEmail() %></td>
				<td><%=temp.getDept() %></td>
			</tr>
			<% 
		}
	}
	%>
	</tbody>
	</table>
	</article>
</section>

<%@include file="../footer.jsp" %>
</body>
</html>