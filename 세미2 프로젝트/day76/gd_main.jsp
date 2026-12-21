<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gd.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.yong.main.*" %>
<jsp:useBean id="mdao" class="com.yong.main.MainDAO"></jsp:useBean>
<jsp:useBean id="gddao" class="com.yong.gd.GdMainBannerDAO"></jsp:useBean>
<jsp:useBean id="ndao" class="com.yong.gd.NoticeDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
</head>
<%
boolean follow = false; // 팔로우 수 0 , 로그인 x 일때
%>
<body>
<%@include file="gd_header.jsp"%>
<main class="gd-main">

<section class="gd-banner-wrap">
	<button type="button" class="gd-banner-prev">‹</button>
	<%
	ArrayList<GdMainBannerDTO> arr = gddao.getMainBannerList();
	if(arr==null||arr.size()==0){
		%>
		<article class="gd-banner on">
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
			<article class="gd-banner<%= i == 0 ? " on" : "" %>">
			<a href="${pageContext.request.contextPath}/gd/gd_datil.jsp?gd_idx=<%=arr.get(i).getGd_idx()%>"><img src="${pageContext.request.contextPath}/<%=arr.get(i).getBanner_img()%>" alt="배너"></a>
			<div class="gd-banner-text">
				<h2><%=arr.get(i).getBanner_title()%></h2>
				<p><%=arr.get(i).getBanner_content()%></p>
			</div>
			</article>
			<% 
		}
	}
	%>
	<button type="button" class="gd-banner-next">›</button>
</section>
<section class="gd-box gd-artist">
        <h2 class="gd-artist-title"><%= follow ? "My Artist" : "인기 아티스트" %></h2>

        <div class="gd-artist-list">
        <% if (follow) { %>
                <a href="그룹페이지" class="gd-artist-item">
                        <img src="${pageContext.request.contextPath}/image/artist/boyGroup/bts/icon/bts_icon.png" alt="BTS">
                        <span>BTS</span>
                </a>
                <a href="그룹페이지" class="gd-artist-item">
                        <img src="${pageContext.request.contextPath}/image/artist/girlSolo/iu/icon/iu_icon.png" alt="아이유">
                        <span>아이유</span>
                </a>
                <a href="그룹페이지" class="gd-artist-item">
                        <img src="${pageContext.request.contextPath}/image/artist/boyGroup/straykids/icon/straykids_icon.png" alt="스트레이키즈">
                        <span>스트레이키즈</span>
                </a>
        <% } else { 
                List<MainDTO> artistList = mdao.getAllGroupList(0);
                artistList.sort((a,b) -> a.getGroup_name().compareToIgnoreCase(b.getGroup_name()));
                
                int max = Math.min(8, artistList.size());
                for(int i = 0; i<max; i++) {
                	MainDTO g = artistList.get(i);
                	
                	%>
                	<a href="${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=g.getGroup_idx()%>" class="gd-artist-item">
                    <img src="${pageContext.request.contextPath}<%=g.getIdol_icon_img()%>" alt="<%=g.getGroup_name()%>">
                    <span><%=g.getGroup_name()%></span>
            </a>
            <% 
                }
         } 
         %>
        </div>
        <button type="button" class="gd-artist-search" onclick="window.open('${pageContext.request.contextPath}/gd/gd_artist_search.jsp', 'artistSearch', 'width=550,height=500')">🔍 아티스트 검색</button>
</section>
<section class="gd-box gd-now">
	<div class="gd-now-title">
		<span>Now</span>
		<a href="그룹굿즈목록">BTS ›</a>
	</div>
	<div class="gd-list">
		<a href="${pageContext.request.contextPath}/gd/gd_order.jsp" class="gd-item">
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
		<a href="${pageContext.request.contextPath}/gd/gd_order.jsp" class="gd-item">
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
	<% ArrayList<NoticeDTO> noticeArr = ndao.getMainNoticeList(); 
	if(noticeArr==null || noticeArr.size()==0){
		%>
			<h2>등록된 공지가 없습니다.</h2>
		<%
	}else{
		%>
		<div class="gd-notice-list">
		<%
		for(int i=0; i<noticeArr.size(); i++){
			NoticeDTO n = noticeArr.get(i);
		%>
			<a href="${pageContext.request.contextPath}/gd/gd_notice_detail.jsp?notice_idx=<%=n.getNotice_idx()%>" class="gd-notice-item">
				<span class="gd-notice-tag"><%=n.getNotice_category()%></span>
				<p class="gd-notice-subject"><%=n.getNotice_title()%></p>
				<span class="gd-notice-date"><%=n.getNotice_date()%></span>
			</a>
		<%
		}
		%>
		</div>
		<%
	}
	%>
    <div class="gd-notice-dots">
        <span class="on"></span>
        <span></span>
    </div>
</section>

</main>
<script>
/* 배너 슬라이드: on 클래스가 붙은 배너 1장만 보임 (CSS: .gd-banner.on)
   좌우 화살표로 넘기기 + 5초마다 자동 넘기기 */

// 1. 필요한 요소 찾기
var banners = document.querySelectorAll('.gd-banner');       // 배너 전체
var prevBtn = document.querySelector('.gd-banner-prev');     // 왼쪽 화살표
var nextBtn = document.querySelector('.gd-banner-next');     // 오른쪽 화살표

var current = 0;        // 지금 보이는 배너 번호 (0부터 시작)
var timer = null;       // 자동 넘김 타이머
var DELAY = 5000;       // 자동 넘김 간격 (5초)

// 2. n번째 배너만 보여주기
function showBanner(n) {
	banners[current].classList.remove('on');   // 지금 배너 숨기기
	current = n;
	banners[current].classList.add('on');      // n번째 배너 보이기
}

// 3. 다음 / 이전 (마지막 다음 → 처음, 처음 이전 → 마지막)
function nextBanner() {
	showBanner((current + 1) % banners.length);
}
function prevBanner() {
	showBanner((current - 1 + banners.length) % banners.length);
}

// 4. 자동 넘김 시작 (이미 돌고 있으면 멈추고 다시 시작)
function startAuto() {
	clearInterval(timer);
	timer = setInterval(nextBanner, DELAY);
}

// 5. 배너가 1장 이하면 화살표 숨김
if (banners.length <= 1) {
	prevBtn.style.display = 'none';
	nextBtn.style.display = 'none';
} else {
	// 화살표를 누르면 넘기고, 5초를 처음부터 다시 셈
	prevBtn.addEventListener('click', function () {
		prevBanner();
		startAuto();
	});
	nextBtn.addEventListener('click', function () {
		nextBanner();
		startAuto();
	});

	startAuto();
}
</script>
</body>
</html>