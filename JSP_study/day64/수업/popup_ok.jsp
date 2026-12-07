<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*"%>
<% 
String popupck= request.getParameter("popupck");
if (popupck != null) {
	Cookie ck=new Cookie("popupck", "on");
	/**시간 구하기 시작            남은 시간 구하기 */
	Calendar now=Calendar.getInstance();
	Calendar mid=Calendar.getInstance();
	mid.add(Calendar.DATE, 1);
	mid.set(Calendar.HOUR_OF_DAY, 0);
	mid.set(Calendar.MINUTE, 0);
	mid.set(Calendar.SECOND, 0);
	mid.set(Calendar.MILLISECOND, 0);
	
	long timeValue=mid.getTimeInMillis()-now.getTimeInMillis();
	int timeValue2=(int)(timeValue/1000);
	
	////////
	/*
	LocalDateTime now = LocalDateTime.now();
	LocalDateTime now2 = LocalDate.now().plusDays(1).atStartOfDay();
	Duration timeGap=Duration.between(now, now2);
	int gap2=(int)gap.getSeconds();
	
	*/
	////////
	ck.setMaxAge(60*60*24);
	response.addCookie(ck); 
	
}
%>
<script>
window.self.close();
</script>