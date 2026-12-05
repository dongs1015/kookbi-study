package javaTest;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class HashTest {

	public static void main(String[] args) {
		System.out.println("==데이터 암호화 테스트==");
		
		String str="helloJava";
		
		System.out.println("원본데이터:"+str);
		
		/**1. 암호기 할당*/
		try {
			MessageDigest md=MessageDigest.getInstance("SHA-256");
			
			/**2.실제데이터를 암호기에 삽입*/
			md.update(str.getBytes());
			
			/**3.암호화된 결과 반환*/
			byte bytes[]=md.digest();
			
			/**반환된 암호값 출력*/
			for(int i=0; i<bytes.length;i++) {
				System.out.println(String.format("%02x", bytes[i]));
			}
		} catch (NoSuchAlgorithmException e) {

			e.printStackTrace();
		}

	}

}
