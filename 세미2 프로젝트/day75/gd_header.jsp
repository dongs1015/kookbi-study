<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.gd-header{
	display:flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #ddd;
	padding-bottom: 10px;
}
.gd-header-left,
.gd-header-right{
	display:flex;
	align-items:center;
	gap:12px;
}
.gd-header img{
	height:28px;
	width:auto;
	display: block;
}
.gd-header a {
	text-decoration: none;
	color:#222;
}
</style>
<section class="gd-header">
	<div class="gd-header-left">
	<a href="main.jsp"><img src="${pageContext.request.contextPath}/image/icon/black_logo.png" width="30"></a>
	<a href="gdmain.jsp"><img src="${pageContext.request.contextPath}/image/icon/black_shop.png" width="30"></a>
	<select>
		<option value="ko">KO</option>
		<option value="eng">ENG</option>
	</select>
	<select>
		<option value="krw">KRW ₩</option>
		<option value="usd">USD $</option>
	</select>
	</div>
	<div class="gd-header-right">
		<a href="">장바구니</a> 
		<select>
			<option value="로그인">로그인</option>
			<option value="회원가입">회원가입</option>
		</select>
		<a href="">고객센터</a>	
	</div>
</section>