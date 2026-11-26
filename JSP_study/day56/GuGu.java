package com.yong.servlet;

import java.io.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class GuGu extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		userProcess(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		userProcess(req, resp);
	}
	
	protected void userProcess(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		
		resp.setContentType("text/html;charset=UTF-8");
		
		PrintWriter pw=resp.getWriter();
		
		pw.println("<html><head><title>");
		pw.println("서블릿 구구단");
		pw.println("</title>");
		pw.println("<style>");
		pw.println("h1<text-align:center;}");
		pw.println("table{margin:opx auto;}");
		pw.println("</style>");
		pw.println("</head><body>");
		
		pw.println("<h1>서블릿 구구단</h1>");
		
		pw.println("<table border='1' width='550' cellspacing='0'>");
		for(int i=1; i<=9; i++) {
			pw.println("<tr>");
			for(int j=2; j<=9; j++) {
				pw.println("<td>"+j+"*"+i+"="+(i*j)+"</td>");
			}
			pw.println("</tr>");
		}
		pw.println("</table></body></html>");
		
		
	}
}
