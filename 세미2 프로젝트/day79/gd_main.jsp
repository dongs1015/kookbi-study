<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gd.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.yong.main.*" %>
<jsp:useBean id="mdao" class="com.yong.main.MainDAO"></jsp:useBean>
<jsp:useBean id="gddao" class="com.yong.gd.GdMainBannerDAO"></jsp:useBean>
<jsp:useBean id="ndao" class="com.yong.gd.NoticeDAO"></jsp:useBean>
<jsp:useBean id="infodao" class="com.yong.gd.GdInfoDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Goods Shop</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
<link rel="icon" type="image/png" href="${pageContext.request.contextPath}/image/icon/black_shop.png">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdfooter.css">
</head>
<%
// 로그인 여부 확인
Object sidxObj = session.getAttribute("sidx");

int sidx = 0;
if(sidxObj != null){
	try{
		sidx = Integer.parseInt(String.valueOf(sidxObj));
	}catch(Exception e){
		sidx = 0;
	}
}

//2.팔로우 여부 확인
List<MainDTO> followList  = new ArrayList<MainDTO>();
if (sidx > 0){
		followList = mdao.getFollowGroupList(sidx);
}

boolean follow = followList.size() > 0;

//화면에 보여줄 그룹 목록
List<MainDTO> showList = new ArrayList<MainDTO>();
if (follow) {
	showList = followList;
}else{
	List<MainDTO> artistList = mdao.getAllGroupList(0);
	artistList.sort((a, b)-> a.getGroup_name().compareToIgnoreCase(b.getGroup_name()));
	int max = Math.min(8, artistList.size());
	for(int i =0; i<max; i++) {
		showList.add(artistList.get(i));
	}
}

//굿즈 베스트 목록
ArrayList<GdInfoDTO> bestList = new ArrayList<GdInfoDTO>();
try{
	bestList=infodao.getBestGoodsList(8);
}catch(Exception e){
	e.printStackTrace();
}
%>
<body>
<%@include file="/gd/gd_header.jsp"%>
<main class="gd-main">

<!-- 메인배너  -->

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
			<a href="${pageContext.request.contextPath}/gd/gd_order.jsp?gd_idx=<%=arr.get(i).getGd_idx()%>"><img src="${pageContext.request.contextPath}<%=arr.get(i).getBanner_img()%>" alt="배너"></a>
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

<!-- 팔로우 아티스트 목록 --> 

<section class="gd-box gd-artist">
        <h2 class="gd-artist-title"><%= follow ? "My Artist" : "아티스트" %></h2>
        <div class="gd-artist-list">
        <% if (follow) {
        		for(int i = 0; i<followList.size(); i++){
        			MainDTO g = followList.get(i);
        			%>
        			<a href="${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=g.getGroup_idx()%>" class ="gd-artist-item">
        				<img src="${pageContext.request.contextPath}<%=g.getIdol_icon_img()%>" alt="<%=g.getGroup_name()%>">
        				<span><%=g.getGroup_name()%></span>
        			</a>
        			<%
        		}
    	 		} else { 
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
        <input type="checkbox" id="gdSearchToggle" class="gd-search-toggle"><label for="gdSearchToggle" class="gd-artist-search">🔍 아티스트 검색</label>
<div class="gd-search-drop">
	<iframe src="${pageContext.request.contextPath}/gd/gd_artist_search.jsp" title="아티스트 검색"></iframe>
</div>

<!-- 아티스트별 굿즈 -->

</section>
<%
	for(int n=0; n<showList.size(); n++){
		MainDTO nowGroup = showList.get(n);
		
		ArrayList<GdInfoDTO> goodsList = new ArrayList<GdInfoDTO>();
		
		try{
				goodsList = infodao.getGroupGoodsList(nowGroup.getGroup_idx());
		}catch(Exception e){
			e.printStackTrace();
		}
		if(goodsList.size()==0){
			continue;
		}
		%>
		<section class="gd-box gd-now">
			<div class="gd-now-title">
				<span>Now</span>
				<a href="${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=nowGroup.getGroup_idx()%>"><%=nowGroup.getGroup_name()%> › </a>
			</div>
			<div class="gd-list">
				<%
					int goodsMax = Math.min(4, goodsList.size());
					for(int b=0; b<goodsMax; b++){
						GdInfoDTO goods = goodsList.get(b);
						%>
						<a href="${pageContext.request.contextPath}/gd/gd_order.jsp?gd_idx=<%=goods.getGd_idx()%>" class="gd-item">
						<img src="${pageContext.request.contextPath}<%=goods.getGd_title_img()%>" alt="<%=goods.getGd_name()%>">
						<span class="gd_name"><%=goods.getGd_name()%></span>
						<span class="gd_value"><%=String.format("%,d", goods.getGd_value())%></span>
						<span class="gd_tax">세금포함</span>
						</a>
						<% 
					}
					%>
			</div>
		</section>
	<%
}
%>

<!-- 굿즈 베스트 목록 -->
<section class="gd-box gd-best">
	<h2 class="gd-best-title">Best</h2>
	<div class="gd-list">
				<%
					for(int b=0; b<bestList.size(); b++){
						GdInfoDTO goods = bestList.get(b);
						%>
						<a href="${pageContext.request.contextPath}/gd/gd_order.jsp?gd_idx=<%=goods.getGd_idx()%>" class="gd-item">
						<img src="${pageContext.request.contextPath}<%=goods.getGd_title_img()%>" alt="<%=goods.getGd_name()%>">
						<span class="gd_name"><%=goods.getGd_name()%></span>
						<span class="gd_value"><%=String.format("%,d", goods.getGd_value())%></span>
						<span class="gd_tax">세금포함</span>
						</a>
						<% 
					}
					%>
			</div>
</section>

<!-- 굿즈 공지사항 -->

<section class="gd-box gd-notice">
	<div class="gd-notice-head">
		<h2 class="gd-notice-title">Notice</h2>
		<a href="${pageContext.request.contextPath}/gd/gd_notice_list.jsp" class="gd-notice-more">더보기 ›</a>
	</div>
	<% ArrayList<NoticeDTO> noticeArr = ndao.getMainNoticeList(); 
	if(noticeArr==null || noticeArr.size()==0){
		%>
			<p class="gd-notice-empty">등록된 공지가 없습니다.</p>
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
</section>

</main>
<%@include file="/mainPage/main_footer.jsp" %>
<script>

var banners = document.querySelectorAll('.gd-banner');   
var prevBtn = document.querySelector('.gd-banner-prev');   
var nextBtn = document.querySelector('.gd-banner-next');    

var current = 0;      
var timer = null;       
var DELAY = 5000;       // 자동 넘김 간격 (5초)

function showBanner(n) {
	banners[current].classList.remove('on'); 
	current = n;
	banners[current].classList.add('on');    
}


function nextBanner() {
	showBanner((current + 1) % banners.length);
}
function prevBanner() {
	showBanner((current - 1 + banners.length) % banners.length);
}


function startAuto() {
	clearInterval(timer);
	timer = setInterval(nextBanner, DELAY);
}


if (banners.length <= 1) {
	prevBtn.style.display = 'none';
	nextBtn.style.display = 'none';
} else {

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