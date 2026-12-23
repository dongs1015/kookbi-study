package com.yong.gd;

import java.sql.*;
import java.util.*;

public class NoticeDAO {
	
	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public NoticeDAO() {
		
	}
	
	public ArrayList<NoticeDTO> getMainNoticeList(){
		try {
			conn = com.yong.db.YongDB.getConn();
			  String sql = "select notice_idx, notice_category, notice_title, notice_content, "
					  	+"to_char(notice_date, 'yyyy.mm.dd') as notice_date "
					  	+"from (select * from notice order by notice_date desc, notice_idx desc) "
					  	+"where rownum <= 2";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<NoticeDTO> arr = new ArrayList<NoticeDTO>();
			while(rs.next()) {
				int notice_idx=rs.getInt("notice_idx");
				String notice_category=rs.getString("notice_category");
				String notice_title=rs.getString("notice_title");
				String notice_content=rs.getString("notice_content");
				String notice_date = rs.getString("notice_date");
				NoticeDTO dto = new NoticeDTO(notice_idx, notice_category, notice_title, notice_content, notice_date);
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

	 public ArrayList<NoticeDTO> getAllNoticeList(){
         try {
                 conn = com.yong.db.YongDB.getConn();
                 String sql = "select notice_idx, notice_category, notice_title, notice_content, "
                                         +"to_char(notice_date, 'yyyy.mm.dd') as notice_date "
                                         +"from notice order by notice_date desc, notice_idx desc";
                 ps = conn.prepareStatement(sql);
                 rs = ps.executeQuery();
                 ArrayList<NoticeDTO> arr = new ArrayList<NoticeDTO>();
                 while(rs.next()) {
                         int notice_idx = rs.getInt("notice_idx");
                         String notice_category = rs.getString("notice_category");
                         String notice_title = rs.getString("notice_title");
                         String notice_content = rs.getString("notice_content");
                         String notice_date = rs.getString("notice_date");
                         NoticeDTO dto = new NoticeDTO(notice_idx, notice_category, notice_title, notice_content, notice_date);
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
	public ArrayList<NoticeDTO> getNoticeList(int cp, int listSize){
        try {
            conn = com.yong.db.YongDB.getConn();
            String sql = "select * from ( "
                          +"select rownum as rnum, a.* from ( "
                          +"select notice_idx, notice_category, notice_title, notice_content, "
                          +"to_char(notice_date, 'yyyy.mm.dd') as notice_date "
                          +"from notice order by notice_date desc, notice_idx desc "
                          +") a "
                          +") "
                          +"where rnum >= ? and rnum <= ?";
            ps = conn.prepareStatement(sql);
            int start = (cp-1) * listSize +1;
            int end = cp * listSize;
            ps.setInt(1, start);
            ps.setInt(2, end);
            rs = ps.executeQuery();
            ArrayList<NoticeDTO> arr = new ArrayList<NoticeDTO>();
            while(rs.next()) {
                int notice_idx = rs.getInt("notice_idx");
                String notice_category = rs.getString("notice_category");
                String notice_title = rs.getString("notice_title");
                String notice_content = rs.getString("notice_content");
                String notice_date = rs.getString("notice_date");
                NoticeDTO dto = new NoticeDTO(notice_idx, notice_category, notice_title, notice_content, notice_date);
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
	
	public NoticeDTO getNoticeDetail(int notice_idx) {
		try {
			conn = com.yong.db.YongDB.getConn();
			String sql="select notice_idx, notice_category, notice_title, notice_content,"
					+ "to_char(notice_date, 'yyyy.mm.dd') as notice_date "
					+ "from notice where notice_idx = ?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, notice_idx);
			rs= ps.executeQuery();
			if(rs.next()) {
					String notice_category = rs.getString("notice_category");
					String notice_title = rs.getString("notice_title");
					String notice_content = rs.getString("notice_content");
					String notice_date = rs.getString("notice_date");
					NoticeDTO dto = new NoticeDTO(notice_idx, notice_category, notice_title, notice_content, notice_date);
					return dto;
			}
			return null;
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
	
	public int getTotalCnt() {
		try {
			conn = com.yong.db.YongDB.getConn();
			String sql="select count(*) from notice";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			if(rs.next()) {
				int count = rs.getInt(1);
				return count;
			}
			return 0;
		}catch(Exception e) {
			e.printStackTrace();
			return 0;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	
}

