package javaTest;

import java.io.*;
public class FileTest {

	public static void main(String[] args) {
		
		File f=new File("c:/Java_Study/lib/ojdbc6.jar");
		
		System.out.println("f야 너 존재하니?"+f.exists());
		
		System.out.println("f야 너 폴더니?"+f.isDirectory());
		System.out.println("f야 너 파일이니?"+f.isFile());
		
		System.out.println("f야 너 이름이 뭐야?"+f.getName());
		System.out.println("f야 너 어디있니?"+f.getPath());
		
		System.out.println("f야 너 용량은 얼만큼이야?"+((f.length()/1024)/1024));
	
		File f2=new File("c:/Java_study");
		
		System.out.println("f2야 너 있냐?"+f2.isDirectory());
		System.out.println("f2 폴더"+f2.isDirectory());
		System.out.println("f2 파일? "+f2.isFile());
		
		File files[]=f2.listFiles();
		System.out.println("java_study의 내부 목록 개수:"+files.length);
		System.out.println("----------------");
		
		for(int i=0; i<files.length;i++) {
			String type=files[i].isFile()?"[FILE]\t":"[DIR]\t";
			String len=files[i].isFile()?"("+files[i].length()+"byte)":"";
			System.out.println(type+files[i].getName()+len);
		}
			/**
			if(type=="[FILE]\t") {
				System.out.println(type+files[i].getName()+" "+f.length());
			}else {
				System.out.println(type+files[i].getName());
			} */
		
			File f3=new File("c:/Java_Study/lib/testYong.jar");
			
			f3.delete();
		
	}

}
