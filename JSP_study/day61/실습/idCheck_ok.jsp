<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="mdto"  class="com.yong.member.MemberDTO"></jsp:useBean>
<jsp:setProperty property="*" name="mdto"/>
<jsp:useBean id="mdao" class="com.yong.member.MemberDAO"></jsp:useBean>

<%
boolean exist = mdao.idCheck(mdto.getId());
String msg = exist ? "이미 가입된 아이디입니다" : "사용 가능한 아이디입니다";
%>

<script>
alert('<%=msg %>');
<% if (!exist) { %>
opener.document.memberJoin.id.value = '<%=mdto.getId() %>';
window.close();
<% } else { %>
history.back();
<% } %>
</script>
