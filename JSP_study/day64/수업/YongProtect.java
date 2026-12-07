package com.yong.secur;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class YongProtect {

	public static String getSHA256Hash(String origin) {
		
		try {
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			md.update(origin.getBytes());
			byte bytes[]=md.digest();
			
			StringBuffer sb =new StringBuffer();
			for(int i=0; i<bytes.length; i++) {
				sb.append(String.format("%02x", bytes[i]));
			}
			return sb.toString();
		} catch (NoSuchAlgorithmException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return null;
		}
		
	}
}
