package com.yong.gd;

import java.sql.*;
import java.util.*;

public class GdMainBannerDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public GdMainBannerDAO() {}
	
	public ArrayList<GdMainBannerDTO> getMainBannerList() {
		try {
			conn = com.yong.db.YongDB.getConn();
			String sql = "select gd_idx, banner_title, banner_content, banner_img from (select * from gd_main_banner order by banner_order, banner_idx) where rownum <=10";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<GdMainBannerDTO> arr = new ArrayList<GdMainBannerDTO>();
			while(rs.next()) {
				int gd_idx=rs.getInt("gd_idx");
				String banner_title=rs.getString("banner_title");
				String banner_content=rs.getString("banner_content");
				String banner_img=rs.getString("banner_img");
				GdMainBannerDTO dto = new GdMainBannerDTO(0, gd_idx, banner_title, banner_content, banner_img, 0);
				arr.add(dto);
			}
			return arr;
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
