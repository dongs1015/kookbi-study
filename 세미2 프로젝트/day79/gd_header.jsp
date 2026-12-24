<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	Object headerSidx = session.getAttribute("sidx");
	boolean isLogin = (headerSidx != null);
	Object headerGroup = request.getAttribute("headerGroupName");
%>
<style>
.gd-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	background-color: #ffffff;
	border-bottom: 1px solid #e5e5e5;
	padding: 12px 24px;
}

.gd-header-left,
.gd-header-right {
	display: flex;
	align-items: center;
	gap: 16px;
}

.gd-header-right {
	gap: 12px;
}

.gd-logo-wrap {
	display: flex;
	align-items: center;
	margin-right: 4px;
}

.gd-header img {
	height: 40px;
	width: auto;
	display: block;
}

.gd-header img.shop-logo {
	height: 28px;
	margin-left: -5.3px;
	transform: translateY(-1px);
}

.gd-select-bg {
	display: inline-flex;
	align-items: center;
	background-color: #f4f4f4;
	border-radius: 4px;
	padding: 0 8px;
	height: 30px;
	gap: 8px;
}

.gd-select-bg select {
	border: none;
	background: transparent;
	color: #000;
	font-size: 13px;
	font-weight: 500;
	cursor: pointer;
	outline: none;
	padding: 2px 2px;
}

.gd-header-right a {
	text-decoration: none;
	color: #000;
	font-size: 13px;
	font-weight: 500;
}

.gd-header-right a:hover {
	text-decoration: underline;
	text-underline-offset: 4px;
}

.gd-divider {
	color: #d4d4d4;
	font-size: 12px;
	user-select: none;
}
.gd-ar{
	position: relative;
}
.gd-ar label{
	font-weight: bold; 
	font-size: 18px;
	cursor: pointer;
}
.gd-ar .gd-search-drop{
	width: 360px;
	right: auto;
}

</style>

<section class="gd-header">
	<div class="gd-header-left">
		<div class="gd-logo-wrap">
			<a href="${pageContext.request.contextPath}/"><img src="${pageContext.request.contextPath}/image/icon/black_logo.png"></a>
			<a href="${pageContext.request.contextPath}/gd/gd_main.jsp"><img class="shop-logo" src="${pageContext.request.contextPath}/image/icon/shop_logoicon.png"></a>
		</div>
		<% 
		if(headerGroup != null){
			%>
			<div class="gd-ar">
				<input type="checkbox" id="gdHeaderSearch" class="gd-search-toggle">
				<label for="gdHeaderSearch"><%=headerGroup%> ▾</label>
				<div class="gd-search-drop">
					<iframe src="${pageContext.request.contextPath}/gd/gd_artist_search.jsp" title="아티스트 검색"></iframe>
				</div>
			</div>
			<% 
		}
		%>
		<div class="gd-select-bg">
			<select name="lang">
				<option value="ko">KOR</option>
				<option value="eng">ENG</option>
			</select>
			<select name="currency">
				<option value="krw">KRW ₩</option>
				<option value="usd">USD $</option>
			</select>
		</div>
	</div>

	<div class="gd-header-right">
		<a href="${pageContext.request.contextPath}/gd/gd_cart.jsp">장바구니</a>
		<span class="gd-divider">|</span>
		<% if (isLogin) { %>
			<a href="${pageContext.request.contextPath}/mainPage/user_profile.jsp">내정보</a>
			<span class="gd-divider">|</span>
			<a href="${pageContext.request.contextPath}/mainPage/logout.jsp">로그아웃</a>
		<% } else { %>
			<a href="${pageContext.request.contextPath}/mainPage/login.jsp">로그인</a>
			<span class="gd-divider">|</span>
			<a href="${pageContext.request.contextPath}/mainPage/signup.jsp">회원가입</a>
		<% } %>
		<span class="gd-divider">|</span>
		<a href="${pageContext.request.contextPath}/mainPage/main_center.jsp">고객센터</a>
	</div>
</section>