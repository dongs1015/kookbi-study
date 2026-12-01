<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>

<% 
//1.데이터받기
String name=request.getParameter("name");
String email=request.getParameter("email");
String dept=request.getParameter("dept");
//2.드라이버 로딩
Class.forName("oracle.jdbc.driver.OracleDriver");
//3.DB접속
String url="jdbc:oracle:thin:@localhost:1521:xe";
String user="scott";
String pwd="1234";
Connection conn=DriverManager.getConnection(url, user, pwd);
//4.쿼리작성
String sql="insert into employee values(employee_idx.nextval,?,?,?)";
//5.데이터 세팅
PreparedStatement ps = conn.prepareStatement(sql);
ps.setString(1, name);
ps.setString(2, email);
ps.setString(3, dept);
//6.전달
int count=ps.executeUpdate();
//7.자원반납
ps.close();
conn.close();
//8.사용자에게 정보전달
if(count>0){
	%>
	<script>
	window.alert('사원이 등록되었습니다.');
	location.href='emp.jsp'; // 이동할때 사용하는 객체
	</script>
	<%
}else{
	%>
	<script>
	window.alert('사원등록에 실패하였습니다.');
	location.href='emp.jsp';
	</script>
	<%
}
//내가 처리해야하는 언어 따로 응답해야하는 언어 따로 응답하는게 자바스크립트
%>