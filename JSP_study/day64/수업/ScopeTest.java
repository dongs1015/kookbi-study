package com.yong.scope;

public class ScopeTest {

	private int count;
	
	public ScopeTest() {
		System.out.println("ScopeTest생성자 호출 새 객체 생성함");
		count=0;
	}
	
	public ScopeTest(int count) {
		
	}
	
	public int getCount() {
		System.out.println("현재 count의값:"+count+"값 반환됨");
		return count;
	}

	public void setCount(int count) {
		this.count += count;
		System.out.println(count+"값이 입력되고 누적된"+this.count+"값이 갱신됨");
	}
	
	
}
