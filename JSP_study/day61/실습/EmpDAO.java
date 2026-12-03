package com.yong.emp;

import java.sql.*;
import java.util.*;

public class EmpDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public EmpDAO() {
		System.out.println("EmpDAO생성자 호출됨~");
	}
	/**DB연결*/
	public void dbConnect() {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url="jdbc:oracle:thin:@localhost:1521:xe";
			String user="scott";
			String pwd="1234";
			conn=DriverManager.getConnection(url, user, pwd);
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	/**사원등록관련 메서드, EmpDTO 하나의 카트만 보여주면 안에 다보임 */
	public int empAdd(EmpDTO dto) {
		try {
			dbConnect();
			String sql="insert into employee values(employee_idx.nextval,?,?,?)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getName());
			ps.setString(2, dto.getEmail());
			ps.setString(3, dto.getDept());
			int count=ps.executeUpdate();
			return count;
		}catch(Exception e){
			e.printStackTrace();
			return -1;
		}finally {
			try {
			ps.close();
			conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/**사원삭제관련 메서드*/ /**한두개정도 정보를 받을거면 카트를 끌필요없음
	 * 카트보다는 직접 넘기는게 낫다 empDTO 쓸필요 x */
	public int empDel(EmpDTO dto) {
		try {
			dbConnect();
			String sql="delete from employee where name=?";
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getName());
			int count=ps.executeUpdate();
			return count;
		}catch(Exception e){
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/**사원모든보기 관련 메서드*/
	public ArrayList<EmpDTO> empList() { /**변환해서 arraylist에 저장해놓음*/
		try {
			dbConnect();
			String sql="select * from employee order by idx desc";
			ps=conn.prepareStatement(sql);
			rs=ps.executeQuery();
			ArrayList<EmpDTO> arr=new ArrayList<EmpDTO>();
			while(rs.next()) {
				int idx=rs.getInt("idx");
				String name=rs.getString("name");
				String email=rs.getString("email");
				String dept=rs.getString("dept");
				
				EmpDTO dto =new EmpDTO(idx, name, email, dept);
				arr.add(dto);
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
		
			try {
				if(rs!=null)rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public ArrayList<EmpDTO> empSearch(String name){
		try {
			dbConnect();
			String sql="select * from employee where name=?";
			ps=conn.prepareStatement(sql);
			ps.setString(1, name);
			rs=ps.executeQuery();
			ArrayList<EmpDTO> arr=new ArrayList<EmpDTO>();
			while(rs.next()) {
				 EmpDTO dto = 
						 new EmpDTO(rs.getInt("idx"), rs.getString("name"),
                         rs.getString("email"), rs.getString("dept"));
				 arr.add(dto);
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
		
			try {
				if(rs!=null)rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();	
			}catch(Exception e2) {}
		}
	}
	
	public EmpDTO empSearch (EmpDTO dto) {
		
		EmpDTO result = null;
		
		try {
			dbConnect();
			String sql="select * from employee where idx=?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, dto.getIdx());
			rs=ps.executeQuery();
			
			if(rs.next()) {
				result = new EmpDTO(rs.getInt("idx"), rs.getString("name"),
						rs.getString("email"), rs.getString("dept"));
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
		return result;
	}
	
	public int empUpdate(EmpDTO dto) {
	    int count = 0;
	    try {
	        dbConnect();
	        String sql = "update employee set name=?, email=?, dept=? where idx=?";
	        ps = conn.prepareStatement(sql);
	        ps.setString(1, dto.getName());
	        ps.setString(2, dto.getEmail());
	        ps.setString(3, dto.getDept());
	        ps.setInt(4, dto.getIdx());
	        count = ps.executeUpdate();          // select의 executeQuery가 아님
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (ps != null) ps.close();      // rs가 없으니 rs.close()도 없음
	            if (conn != null) conn.close();
	        } catch (Exception e2) {}
	    }
	    return count;
	}
}	