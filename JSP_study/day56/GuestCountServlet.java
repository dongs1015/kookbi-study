package com.yong.servlet;

import java.io.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class GuestCountServlet extends HttpServlet{
	
	private int count;
	
	public GuestCountServlet() {
		count=0;
	}
	
	@Override
	public void init() throws ServletException {
		// 기능의 초기화
		try {
			BufferedReader br = new BufferedReader(new FileReader("c:/Java_Study/count.txt"));
			String count_s=br.readLine();
			count=Integer.parseInt(count_s);
		} catch (FileNotFoundException e) {
			e.printStackTrace();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		
		resp.setContentType("text/html;charset=UTF-8");
		PrintWriter pw=resp.getWriter();
		
		pw.println("<html><head><title>");
		pw.println("손님 입장수 카운트");
		pw.println("</title></head><body>");
		
		count++;
		pw.println("<h1 style='color:blue;'>현재까지의 고객 입장수:"+count+"명</h1>");
		
		pw.println("</body></html>");
		pw.close();

	}
	
	@Override
	public void destroy() {
		//서버 종료
			try {
				PrintWriter out = new PrintWriter(new FileWriter("c:/Java_Study/count.txt"));
				out.println(count);
				out.close();
			} catch (IOException e) {
				e.printStackTrace();
			}
	}
}
