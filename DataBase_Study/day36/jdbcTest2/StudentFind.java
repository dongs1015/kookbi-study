package jdbcTest2;

import java.sql.*;
import java.util.*;

public class StudentFind {

	public static void main(String[] args) throws Exception{
		
		Class.forName("oracle.jdbc.driver.OracleDriver");
		String url="jdbc:oracle:thin:@localhost:1521:xe";
		String user="scott";
		String pwd="1234";
		Connection conn=DriverManager.getConnection(url, user, pwd);
		//비지니스 로직		
		String sql = "select * from student";
		
		Scanner sc = new Scanner(System.in);
		System.out.println("검색할 학생의 이름을 입력하세요");
		System.out.print("이름:");
		boolean found = false;
		String name = sc.nextLine();
		
		PreparedStatement ps = conn.prepareStatement(sql);
		ResultSet rs=ps.executeQuery();
		
		while(rs.next()) {
			
			String na=rs.getString("name");
			int age = rs.getInt("age");
			String addr=rs.getString("address");
			String tel = rs.getString("tel");
			
			if(na.equals(name)) {
				System.out.println(name + "\t"+age+"\t"+addr+"\t"+tel);
				found = true;
			}
		}
		
		if(!found) {
			System.out.println("=등록된 학생이 없습니다.=");
			System.out.println("새로 추가하시겠습니까?(y/n)");
			String cont = sc.nextLine();
			if(cont.equals("y")||cont.equals("Y")) {
				System.out.println(name+"의 정보를 입력합니다.");
				System.out.print("나이:");
				int age2 = sc.nextInt();
				sc.nextLine();
				System.out.print("주소:");
				String addr2 = sc.nextLine();
				System.out.print("전화번호:");
				String tel2 = sc.nextLine();
				
				String sql2 = "insert into student values(?,?,?,?)";
				PreparedStatement ps2 =conn.prepareStatement(sql2);
				
				ps2.setString(1, name);
				ps2.setInt(2, age2);
				ps2.setString(3, addr2);
				ps2.setString(4, tel2);
				
				ps2.executeUpdate();
				
				System.out.println("새로운학생이 등록되었습니다.");
			}else if(cont.equals("n")||cont.equals("n")) {
				System.out.println("시스템을 종료합니다");
			}
		}
		rs.close();
		
		conn.close();
		
	}

}
