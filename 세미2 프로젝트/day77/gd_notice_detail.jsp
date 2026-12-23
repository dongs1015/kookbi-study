<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import = "com.yong.gd.*" %>
<jsp:useBean id = "ndao" class="com.yong.gd.NoticeDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdfooter.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
<style>
/* 공지 상세 전용 (gd-main, gd-box 틀은 gdmain.css) */
.gd-notice-detail {
	padding: 32px 28px;
}
.gd-notice-detail-head {               /* 태그 / 제목 / 날짜 묶음 */
	padding-bottom: 20px;
	border-bottom: 1px solid #eee;     /* 본문과 구분선 */
}
.gd-notice-detail-tag {
	display: inline-block;
	padding: 2px 8px;
	border: 1px solid #ccc;
	border-radius: 4px;
	font-size: 12px;
	color: #666;
}
.gd-notice-detail-title {
	margin: 12px 0 8px;
	font-size: 22px;
	line-height: 1.4;
}
.gd-notice-detail-date {
	font-size: 13px;
	color: #888;
}
.gd-notice-detail-content {            /* 본문 */
	padding: 28px 0;
	min-height: 200px;
	font-size: 15px;
	line-height: 1.8;
	color: #333;
	white-space: pre-line;             /* DB 줄바꿈 그대로 보이게 */
}
.gd-notice-empty {                     /* 없는 공지일 때 */
	padding: 40px 0 24px;
	text-align: center;
	color: #999;
}
.gd-notice-back {                      /* 목록으로 / 메인으로 버튼 */
	display: block;
	width: 160px;
	margin: 0 auto;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 8px;
	text-align: center;
	font-size: 14px;
	color: #222;
	text-decoration: none;
}
.gd-notice-back:hover {
	border-color: #222;
}
</style>
</head>
<% 
String idx_s = request.getParameter("notice_idx");
int notice_idx = 0;
if(idx_s != null && !idx_s.equals("")){
	notice_idx = Integer.parseInt(idx_s);
}
NoticeDTO dto = ndao.getNoticeDetail(notice_idx);
%>
<body>
<%@ include file="/gd/gd_header.jsp"%>
<main class="gd-main">
<section class="gd-box gd-notice-detail">
<%
if(dto == null){
	%>
	<p class="gd-notice-empty">존재하지 않는 공지입니다.</p>
	<a href="${pageContext.request.contextPath}/gd/gd_main.jsp" class="gd-notice-back">메인으로</a>
	<% 
}else{
	%>
	<div class="gd-notice-detail-head">
		<span class="gd-notice-detail-tag"><%=dto.getNotice_category()%></span>
	 	<h2 class="gd-notice-detail-title"><%=dto.getNotice_title()%></h2>
		<span class="gd-notice-detail-date"><%=dto.getNotice_date()%></span>
	 </div>
 	  	<div class="gd-notice-detail-content"><%=dto.getNotice_content()%></div>
 		 <a href="${pageContext.request.contextPath}/gd/gd_notice_list.jsp" class="gd-notice-back">목록으로</a>
 	<%
}
%>
</section>
</main>
<%@ include file="/mainPage/main_footer.jsp" %>
</body>
</html>