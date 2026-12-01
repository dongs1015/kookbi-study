<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
//1.데이터받기
String name=request.getParameter("name");
//2.드라이버 로딩
Class.forName("oracle.jdbc.driver.OracleDriver");
//3.DB접속
String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn=DriverManager.getConnection(url, user, pwd);
//4.쿼리작성
String sql="delete from employee where name=? ";
//5.데이터 세팅
PreparedStatement ps =conn.prepareStatement(sql);
ps.setString(1, name);
//6.전달
int count=ps.executeUpdate();
//7.자원반납
ps.close();
conn.close();
//8.사용자에게 정보전달
if(count>0){
	%>
	<script>
	window.alert('사원이 삭제되었습니다.');
	location.href='emp.jsp';
	</script>
	<% 
}else{
	%>
	<script>
	window.alert('사원삭제에 실패하였습니다.');
	location.href='emp.jsp';
	</script>
	<% 
}
%>
