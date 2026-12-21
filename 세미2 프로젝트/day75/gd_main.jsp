<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gd.*" %>
<%@ page import="java.util.*" %>
<jsp:useBean id="gddao" class="com.yong.gd.GdMainBannerDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
</head>
<body>
<%@include file="gd_header.jsp"%>
<main class="gd-main">

<section class="gd-banner-wrap">
	<%
	ArrayList<GdMainBannerDTO> arr = gddao.getMainBannerList();
	if(arr==null||arr.size()==0){
		%>
		<article class="gd-banner">
		<a href="해당 상세 굿즈 이미지"><img src="굿즈이미지" alt="배너"></a>
		<div class="gd-banner-text">
			<h2>제목</h2>
			<p>내용</p>
		</div>
		</article>
		<% 
	}else{
		for(int i=0; i<arr.size(); i++){
			%>
			<article class="gd-banner">
			<a href="상세페이지?gd_idx=<%=arr.get(i).getGd_idx()%>"><img src="<%=arr.get(i).getBanner_img()%>" alt="배너"></a>
			<div class="gd-banner-text">
				<h2><%=arr.get(i).getBanner_title()%></h2>
				<p><%=arr.get(i).getBanner_content()%></p>
			</div>
			</article>
			<% 
		}
	}
	%>
</section>

<section class="gd-box gd-artist">
	<h2 class="gd-artist-title">Artist</h2>
	<div class="gd-artist-list">
		<a href="그룹페이지" class="gd-artist-item">
			<img src="그룹이미지" alt="BTS">
			<span>BTS</span>
		</a>
	</div>
	<a href="아티스트검색" class="gd-artist-search">🔍 아티스트 검색</a>
</section>

<section class="gd-box gd-now">
	<div class="gd-now-title">
		<span>Now</span>
		<a href="그룹굿즈목록">BTS ›</a>
	</div>
	<div class="gd-list">
		<a href="굿즈상세정보" class="gd-item">
			<img src="굿즈이미지" alt="굿즈이름">
			<span class="gd_name">굿즈이름</span>
			<span class="gd_value">굿즈가격</span>
			<span class="gd_tax">세금포함</span>
			<span class="gd_tag_name">굿즈태그</span>
		</a>
	</div>
	<div class="gd-paging">
		<button type="button" class="prev">‹</button>
		<span><b>01</b> / 03</span>
		<button type="button" class="next">›</button>
	</div>
</section>

<section class="gd-box gd-best">
	<h2 class="gd-best-title">Best</h2>
	<div class="gd-best-tabs">
		<a href="#" class="gd-tab on">BTS</a>
	</div>
	<div class="gd-list">
		<a href="굿즈상세정보" class="gd-item">
			<img src="굿즈이미지" alt="굿즈이름">
			<span class="gd_name">굿즈이름</span>
			<span class="gd_value">굿즈가격</span>
			<span class="gd_tax">세금포함</span>
			<span class="gd_tag_name">굿즈태그</span>
		</a>
	</div>
	<a href="그룹굿즈목록" class="gd-best-more">더보기 ›</a>
</section>

<section class="gd-box gd-notice">
	<div class="gd-notice-head">
		<h2 class="gd-notice-title">Notice</h2>
		<a href="공지목록" class="gd-notice-more">더보기 ›</a>
	</div>
	<div class="gd-notice-list">
		<a href="공지상세" class="gd-notice-item">
		 	<span class="gd-notice-tag">공통</span>
         	<p class="gd-notice-subject">공지제목 <span class="gd-new">N</span></p>
         	<span class="gd-notice-date">2026.12.17</span>
        </a>
    </div>
    <div class="gd-notice-dots">
        <span class="on"></span>
        <span></span>
    </div>
</section>

</main>
</body>
</html>