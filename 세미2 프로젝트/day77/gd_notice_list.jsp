<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gd.*"%>
<%@ page import="java.util.*" %>
<jsp:useBean id="ndao" class="com.yong.gd.NoticeDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdfooter.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
<style>
.gd-notice-list-page{
	padding: 32px 28px;
}
.gd-notice-list-title{
	font-size: 22px;
	margin: 0 0 16px;
	padding-bottom: 16px;
	border-bottom: 2px solid #222;
	
}
.gd-notice-row{
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 18px 4px;
	color: #222;
	text-decoration: none;
}
.gd-notice-row-tag{
	flex-shrink: 0;
	padding: 2px 8px;
	border: 1px solid #ccc;
	border-radius: 4px;
	font-size: 12px;
	color: #666;
}
.gd-notice-row-title{
	flex: 1;                    
	font-size: 15px;
	white-space: nowrap;       
	overflow: hidden;           
	text-overflow: ellipsis;    
}
.gd-notice-row-date{
	flex-shrink: 0;             
	font-size: 13px;
	color: #888;
}
.gd-notice-row{               
	border-bottom: 1px solid #eee;
}
.gd-notice-row:hover .gd-notice-row-title{  
	text-decoration: underline;
}
.gd-notice-empty{              
	padding: 60px 0;
	text-align: center;
	color: #999;
}
.gd-notice-paging{
	text-align: center;
	margin-top:24px;
}
.gd-notice-paging a, .gd-notice-paging b{
	display: inline-block;
	min-width: 32px;
	padding: 6px 4px;
	margin: 0px 2px;
	color: #666;
	text-decoration: none;
}
.gd-notice-paging b.on{
    color: #222;
    border-bottom: 2px solid #222;
}
</style>
</head>
<%
int listSize = 10;
int pageSize = 5;

String cp_s = request.getParameter("cp");
int cp = 1;
if (cp_s != null && !cp_s.equals("")) {
        cp = Integer.parseInt(cp_s);
}

int totalCnt = ndao.getTotalCnt();
int totalPage = (totalCnt - 1) / listSize + 1;
if (totalPage < 1) totalPage = 1;

ArrayList<NoticeDTO> dto = ndao.getNoticeList(cp, listSize);
%>

<body>
<%@include file="/gd/gd_header.jsp" %>
<main class="gd-main">
<section class="gd-box gd-notice-list-page">
	<h2 class="gd-notice-list-title">공지사항</h2>
	<%
	if(dto==null || dto.size()==0){
		%>
		<p class="gd-notice-empty">공지가 없습니다.</p>
		<%
	}else{
		for(int i=0; i<dto.size(); i++){
			%>
			<a href="${pageContext.request.contextPath}/gd/gd_notice_detail.jsp?notice_idx=<%=dto.get(i).getNotice_idx() %>" class="gd-notice-row">
				<span class="gd-notice-row-tag"><%=dto.get(i).getNotice_category()%></span>
				<span class="gd-notice-row-title"><%=dto.get(i).getNotice_title() %></span>
				<span class="gd-notice-row-date"><%=dto.get(i).getNotice_date() %></span>
			</a>
			<% 	
		}
			
	}
	%>
	<div class="gd-notice-paging">
	<%
		int group = (cp - 1) / pageSize;
		int startPage = group * pageSize +1;
		int endPage = startPage + pageSize -1;
		if (endPage > totalPage) {
				endPage = totalPage;
		}
		
		if (group > 0){
			%>
			<a href="${pageContext.request.contextPath}/gd/gd_notice_list.jsp?cp=<%=startPage -1%>">&lsaquo;</a>
			<% 
		}
		
		for( int p = startPage; p<=endPage; p++){
			if(p==cp){
				%>
				<b class="on"><%=p%></b>
				<% 
			}else{
				%>
				<a href="${pageContext.request.contextPath}/gd/gd_notice_list.jsp?cp=<%=p%>"><%=p%></a>
				<%
			}
		}
		if(endPage < totalPage){
			%>
			<a href="${pageContext.request.contextPath}/gd/gd_notice_list.jsp?cp=<%=endPage +1%>">&rsaquo;</a>
			<% 
		}
	%>
	</div>
</section>
</main>
<%@include file="/mainPage/main_footer.jsp"%>
</body>
</html>
