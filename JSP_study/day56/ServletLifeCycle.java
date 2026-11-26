package com.yong.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ServletLifeCycle extends HttpServlet{
	
	public ServletLifeCycle() {
		//기능의 초기화
		System.out.println("1.서블릿 테스트 생성자호출됨");
	}
	
	@Override
	public void init() throws ServletException {
		//기능 구현
		System.out.println("2.init()메서드 호출됨");
	}

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		//기능구현
		System.out.println("3.service()메서드 호출됨");
	}
	
	@Override
	public void destroy() {
		// 소멸자(자원반납)
		System.out.println("4.destroy()메서드 수행됨");
	}
	
}

