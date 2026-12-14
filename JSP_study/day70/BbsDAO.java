package com.yong.bbs;

import java.sql.*;
import java.util.*;

public class BbsDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public BbsDAO(){}
	
	public int bbsWrite(BbsDTO dto) {
		try {
			conn=com.yong.db.yongDB.getConn();
			String sql = "insert into jsp_bbs values"
					+"(jsp_bbs_idx.nextval,?,?,?,?,sysdate,0,0,0,0)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getWriter());
			ps.setString(2, dto.getPwd());
			ps.setString(3, dto.getTitle());
			ps.setString(4, dto.getContent());
			int count =ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public ArrayList<BbsDTO> bbsList(){
		try {
			conn=com.yong.db.yongDB.getConn();
			String sql="select * from jsp_bbs order by idx desc";
			ps=conn.prepareStatement(sql);
			rs=ps.executeQuery();
			ArrayList<BbsDTO> arr=new ArrayList<BbsDTO>();
			while(rs.next()) {
				int idx=rs.getInt("idx");
				String title =rs.getString("title");
				String writer = rs.getString("writer");
				java.sql.Date writedate = rs.getDate("writedate");
				int readnum = rs.getInt("readnum");
				BbsDTO dto =new BbsDTO(idx, writer, null, title, null, writedate, readnum, 0, 0, 0);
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
	
	public BbsDTO bbsContent(int idx) {
		BbsDTO dto= null;
		try {
			conn=com.yong.db.yongDB.getConn();
			String sql="select * from jsp_bbs where idx = ?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, idx);
			rs=ps.executeQuery();
			while(rs.next()) {
				dto= new BbsDTO();
				dto.setIdx(idx);
				dto.setWriter(rs.getString("writer"));
				dto.setTitle(rs.getString("title"));
				dto.setContent(rs.getString("content"));
				dto.setWritedate(rs.getDate("writedate"));
				dto.setReadnum(rs.getInt("readnum"));
			}
			return dto;
		}catch(Exception e){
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
}
