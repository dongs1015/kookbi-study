<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.io.File" %>
<%
String sid = (String)session.getAttribute("sid");
if(sid==null|| sid.equals("")){
    %>
    <script>
        window.alert('로구인 후 이용가능한 서비스입니다');
        location.href='/myweb';
   	</script>
    <%
    return;
}
%>
<jsp:useBean id ="wf" class="com.yong.wf.WebFolderDAO" scope="session"></jsp:useBean>
<%
wf.setAbspath(request.getRealPath("webfolder/upload"));
wf.setUserid(sid);

wf.folderExists();

String crpath=request.getParameter("crpath");
if(crpath==null||crpath.equals("")){
	crpath=sid;
}
wf.setCrpath(crpath);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel = "stylesheet" type = "text/css" href = "/myweb/css/mainLayout.css">
<style>
h2{
    text-align:center;
    font-size:30px;
    text-shadow:5px 5px 5px darkblue;
    color : skyblue;
}
article li{
    list-style-type:none;
}
article label{
    width:90px;
    float:left;
}
article meter{
    width: 250px;
}
article table{
    width:550px;
    margin: 0px auto;
    border-top:3px double darkblue;
    border-bottom:3px double darkblue;
    border-spacing:0px;
}
article table th{
    background-color:skyblue;
}
</style>
<script>
function openUpload(){
	window.open('fileUpload.jsp','upload','width=450px,height=250px;');
}
function openCreate(){
	window.open('fileCreate.jsp','create','width=450px,height=250px;');
}
</script>
</head>
<body>
<%@include file="../header.jsp" %>
<section>
    <article>
        <h2>Y 드라이브</h2>
        <fieldset>
            <legend>용량정보</legend>
            <ul>
                <li>총 용량 : <meter min = "0" max = "<%=wf.getTotalSize()%>" value = "<%=wf.getTotalSize()%>"></meter><%=wf.getTotalSize() %>(byte)</li>
                <li>사용 용량 : <meter min = "0" max = "<%=wf.getTotalSize()%>" value ="<%=wf.getUsedSize()%>"></meter><%=wf.getUsedSize()%>(byte)</li>
                <li>남은 용량 : <meter min = "0" max = "<%=wf.getTotalSize()%>" value = "<%=wf.getFreeSize()%>"></meter><%=wf.getFreeSize()%>(byte)</li>
            </ul>
        </fieldset>
    </article>
    <article>
        <div>
            <input type = "button" value = "파일올리기" onclick="openUpload();">
            <input type = "button" value = "폴더만들기" onclick="openCreate();">
        </div>
        <fieldset>
            <legend>탐색기</legend>
            <div>현재위치:<%=wf.getCrpath() %></div>
            <table>
                <thead>
                    <tr>
                        <th>분류</th>
                        <th>파일 및 폴더 명</th>
                        <th>삭제</th>
                    </tr>
                </thead>
                <tbody>
                <%
                if(!wf.getCrpath().equals(wf.getUserid())){
                	int pos=wf.getCrpath().lastIndexOf("/");
                	String uppath=wf.getCrpath().substring(0,pos);
                	%>
                	<tr>
                		<td colspan="3">
                		<a href="webFolder.jsp?crpath=<%=uppath %>">상위로...</a>
                		</td>
                	</tr>
                	<%
                }
                %>
                
                <%           
                File f =new File(wf.getAbspath()+"/"+wf.getCrpath());
                File files[]=f.listFiles();
                if(files==null|| files.length ==0){
                	%>
                	<tr>
                		<td colspan="3" align="center">등록된 파일이 없습니다.</td>
                	</tr>
                	<% 
                }else{
                	for(int i=0; i<files.length; i++){
                		%>
                		<tr>
                        <td><%=files[i].isFile()?"[FILE]":"[DIR]" %></td>
                        <td>
                        <%
                        if(files[i].isFile()){
                            %>
                            <a href="/myweb/webfolder/upload/<%=wf.getCrpath()%>/<%=files[i].getName()%>"><%=files[i].getName() %></a>
                            <%
                        }else{
                            %>
                            <a href="webFolder.jsp?crpath=<%=wf.getCrpath()%>/<%=files[i].getName()%>">
                            <%=files[i].getName() %></a>
                            <%
                        }
                        %>
                        </td>
                        <td><a href="fileDelete.jsp?name=<%=files[i].getName()%>">삭제</a></td>
                    </tr>
                		<% 
                	}
                }
                %>
                </tbody>
            </table>
        </fieldset>
    </article>
</section>
<%@include file = "../footer.jsp" %>
</body>
</html>