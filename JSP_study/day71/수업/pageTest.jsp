<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%
int totalCnt=56; // db로 가져옴
int listSize=5; // 보여줄 리스트 수
int pageSize=5; // 보여줄 페이지 수

String cp_s=request.getParameter("cp");
if(cp_s==null||cp_s.equals("")){
	cp_s="1";
}

int cp=Integer.parseInt(cp_s); // 사용자 페이지 위치

int totalPage = totalCnt/listSize +1;
if(totalCnt%listSize==0)totalPage--;

int userGroup = cp/pageSize;
if(cp%pageSize==0)userGroup--; //사용자가 속해있는 그룹 구하기
%>
</head>
<body>
<h1>페이징 테스트</h1>
<fieldset>
	<legend>정보</legend>
	<h4>총게시물수:<%=totalCnt %></h4>
	<h4>보여줄 리스트 수:<%=listSize %></h4>
	<h4>총 페이지 수:<%=totalPage %></h4>
	<h4>보여줄 페이지 수:<%=pageSize %></h4>
	<h4>사용자 현재 위치:<%=cp %></h4>
</fieldset>
<hr>
<%
if(userGroup!=0){
	%><a href="pageTest.jsp?cp=<%=(userGroup-1)*pageSize+pageSize%>">&lt;&lt;</a><% 
}
%>
<%
for(int i=userGroup*pageSize+1; i<=userGroup*pageSize+5; i++){
	%>&nbsp;&nbsp;<a href="pageTest.jsp?cp=<%=i%>"><%=i%></a>&nbsp;&nbsp;<% 
	if(i==totalPage){
		break;
	}
}
%>
<%
if(userGroup!=(totalPage/pageSize-(totalPage%pageSize==0?1:0))){
	%>
	<a href="pageTest.jsp?cp=<%=(userGroup+1)*pageSize+1%>">&gt;&gt;</a>
	<% 
}
%>
</body>
</html>