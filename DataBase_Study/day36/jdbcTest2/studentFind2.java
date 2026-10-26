package jdbcTest2;

import java.sql.*;
import java.util.*;

public class studentFind2 {

	public static void main(String[] args) {
		
		Scanner sc = new Scanner(System.in);
		
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url="jdbc:oracle:thin:@localhost:1521:xe";
			String user="scott";
			String pwd="1234";
			Connection conn=DriverManager.getConnection(url, user, pwd);
			
			System.out.println("검색할 학생의 이름을 입력하세요");
			System.out.print("이름:");
			String name = sc.nextLine();
			
			String sql = "select * from student where name=?"; // 데이터가 들어가는 부분만 (in파라미터 = ?)를 넣어 값이 들어갈 영역을 나중에 set을 사용해서 값을 넣기위한 위치를 가리킴
			PreparedStatement ps =conn.prepareStatement(sql);
			ps.setString(1, name);
			ResultSet rs =ps.executeQuery(); // next를 사용하기 좋고 next는 불린이나온다
			
			if(rs.next()) {
				do {
					String dbname =rs.getString("name");
					int dbage = rs.getInt("age");
					String dbaddr = rs.getString("address");
					String dbtel = rs.getString("tel");
					System.out.println(dbname + "\t"+dbage+"\t"+dbaddr+"\t"+dbtel);
				}while(rs.next());
				rs.close();
				ps.close();
			}else {
				System.out.println("==등록된 학생이 없습니다.==");
				///    2part start ///
				System.out.println("새로 추가하시겠습니까?(y/n)");
				String ans = sc.nextLine();
				if(ans.equals("Y")||ans.equals("y")) {
					System.out.println(name+"의 정보를 새롭게 입력합니다.");
					System.out.print("나이:");
					int age = sc.nextInt();
					sc.nextLine();
					System.out.print("주소:");
					String addr = sc.nextLine();
					System.out.print("전화번호:");
					String tel = sc.nextLine();
					
					String sql2 = "insert into student values(?,?,?,?)";
					PreparedStatement ps2 =conn.prepareStatement(sql2);
					
					ps2.setString(1, name);
					ps2.setInt(2, age);
					ps2.setString(3, addr);
					ps2.setString(4, tel);
					
					int count=ps2.executeUpdate();
					System.out.println(count+"명의 학생정보가 추가되었습니다.");
					ps2.close();
				}
			}
			conn.close();
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}catch (SQLException e) {
			System.out.println("db연동후 발생하는 오류");
			e.printStackTrace();
		}
	}
}
