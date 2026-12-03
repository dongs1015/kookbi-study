package com.yong.member;

import java.sql.*;
import java.util.*;

public class MemberDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public MemberDAO() {
		System.out.println("DAO호출");
	}
	
	public void dbConnect() {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url="jdbc:oracle:thin:@localhost:1521:xe";
			String user="scott";
			String pwd="1234";
			conn = DriverManager.getConnection(url, user, pwd);
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public int memberJoin(MemberDTO dto) {
		try {
			dbConnect();
			String sql="insert into jsp_member values(jsp_member_idx.nextval,?,?,?,?,?,?,default)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getId());
			ps.setString(2, dto.getName());
			ps.setString(3, dto.getPwd());
			ps.setString(4, dto.getEmail());
			ps.setString(5, dto.getAddr());
			ps.setString(6, dto.getTel());
			int count=ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				ps.close();
				conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public boolean idCheck(String id) {
	    boolean exist = false;                    // true면 이미 사용 중
	    try {
	        dbConnect();
	        String sql = "select id from jsp_member where id = ?";
	        ps = conn.prepareStatement(sql);
	        ps.setString(1, id);                  // ? 자리에 검색할 아이디
	        rs = ps.executeQuery();
	        if (rs.next()) {                      // 행이 있으면 중복
	            exist = true;
	        }
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				rs.close();
				ps.close();
				conn.close();
			}catch(Exception e2) {}
		}
		return exist;
	}
	
	
}
