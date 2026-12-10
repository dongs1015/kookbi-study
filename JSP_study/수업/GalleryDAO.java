package com.yong.gallery;

import java.sql.*;
import java.util.*;
import com.yong.db.*;

public class GalleryDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public GalleryDAO() {
	}
	
	public int InsertImage(GalleryDTO dto){
		try {
			conn=com.yong.db.yongDB.getConn();
			String sql = "insert into jsp_gallery values"
					+ "(jsp_gallery_idx.nextval,?,?,?,?)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getOldimgname());
			ps.setString(2, dto.getNewimgname());
			ps.setString(3, dto.getWriterid());
			ps.setString(4, dto.getWritername());
			int count = ps.executeUpdate();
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
		
		
	/**조회 관련 기능*/
	public ArrayList<GalleryDTO> galleryList(){
		try{
			conn=com.yong.db.yongDB.getConn();
			String sql="select * from jsp_gallery order by idx desc";
			ps= conn.prepareStatement(sql);
			rs=ps.executeQuery();
			ArrayList<GalleryDTO> arr = new ArrayList<GalleryDTO>();
			while(rs.next()) {
				int idx=rs.getInt("idx");
				String oldimgname=rs.getString("oldimgname");
				String newimgname=rs.getString("newimgname");
				String writerid=rs.getString("writerid");
				String writername=rs.getString("writername");
				GalleryDTO dto=new GalleryDTO(idx, oldimgname, newimgname, writerid, writername);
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
}
