<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.yong.gd.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.yong.main.*" %>
<jsp:useBean id="mdao" class="com.yong.main.MainDAO"></jsp:useBean>
<jsp:useBean id="infodao" class="com.yong.gd.GdInfoDAO"></jsp:useBean>
<jsp:useBean id="ndao" class="com.yong.gd.NoticeDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Goods Shop</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdmain.css">
<link rel="icon" type="image/png" href="${pageContext.request.contextPath}/image/icon/black_shop.png">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/gdfooter.css">
<style>
.gd-ag-wrap{
	display:flex;
	gap: 24px;
	align-items: flex-start;
}
.gd-ag-products{
	flex: 1;
}
.gd-ag-notice{
	width: 320px;
	flex-shrink: 0;
}
.gd-ag-notice .gd-notice-list{
	flex-direction: column;
}
.gd-ag-tabs{
	display: flex;
	gap: 8px;
	margin-bottom: 16px;
}
.gd-ag-tabs a{
	padding: 8px 16px;
	border: 1px solid #ddd;
	border-radius: 20px;
}
.gd-ag-tabs a.on{
	background: #222;
	color: #fff;
	border-color: #222;
}
#gdHeaderSearch:checked ~ .gd-search-drop {
	display: block;             
}
</style>
</head>
<%
// 그룹 번호 받기
String group_s=request.getParameter("group_idx");
int group =0;
if(group_s != null && !group_s.equals("")){
	group = Integer.parseInt(group_s);
}

// 그룹 번호로 그룹 굿즈 목록 가져오기
ArrayList<GdInfoDTO> gdList= new ArrayList<GdInfoDTO>();
try{
	gdList = infodao.getGroupGoodsList(group);
}catch(Exception e){
	e.printStackTrace();
}

// 그룹 번호로 그룹이름 찾기
List<MainDTO> allList = mdao.getAllGroupList(0);
MainDTO nowGroup = null;
for(int i =0; i<allList.size(); i++){
	 MainDTO artist = allList.get(i);
	 if(artist.getGroup_idx()==group){
		 nowGroup = artist;
	 }
}
if(nowGroup!=null){
	request.setAttribute("headerGroupName", nowGroup.getGroup_name());
}

//굿즈 태그이름 가져오기
String tag_s = request.getParameter("tag");
int tag = 0;
if(tag_s != null && !tag_s.equals("")){
	tag = Integer.parseInt(tag_s);
}

ArrayList<Integer> tagIdxList = new ArrayList<Integer>();
ArrayList<GdInfoDTO> tagList = new ArrayList<GdInfoDTO>();

for(int i=0; i<gdList.size(); i++){
	GdInfoDTO goods = gdList.get(i);
	if(!tagIdxList.contains(goods.getGd_tag_idx())){
		tagIdxList.add(goods.getGd_tag_idx());
		tagList.add(goods);
	}	
}
%>
<body>
<%@include file="/gd/gd_header.jsp"%>
<main class="gd-main">
<%if(nowGroup != null){ %>
<section class="gd-banner-wrap">
	<article class="gd-banner on">
		<img src="${pageContext.request.contextPath}<%=nowGroup.getIdol_title_img()%>" alt="<%=nowGroup.getGroup_name()%>">
		<div class="gd-banner-text">
			<h2><%=nowGroup.getGroup_name()%></h2>
		</div>
	</article>
</section>
<%} %>
	<div class="gd-ag-wrap">
		<!-- 굿즈 베스트 목록 -->
		<section class="gd-box gd-best gd-ag-products">
			<h2 class="gd-best-title">Products</h2>
			<div class="gd-ag-tabs">
			<a href="${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=group%>&tag=0" class="<%=tag ==0?"on":""%>">New</a>
			<% 
			for(int i = 0; i<tagList.size(); i++){
				GdInfoDTO t = tagList.get(i);
				%>
				<a href="${pageContext.request.contextPath}/gd/gd_artist_goods.jsp?group_idx=<%=group%>&tag=<%=t.getGd_tag_idx()%>" class="<%=tag ==t.getGd_tag_idx()?"on":""%>"><%=t.getGd_tag_name()%></a>
				<%
			}
			%>
			</div>
			<div class="gd-list">
				<%
					for(int b=0; b<gdList.size(); b++){
						GdInfoDTO goods = gdList.get(b);
						if(tag != 0 && goods.getGd_tag_idx() != tag){
							continue;
						}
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

		<section class="gd-box gd-notice gd-ag-notice">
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
	</div>
</main>

<%@include file="/mainPage/main_footer.jsp" %>
</body>
</html>