package com.yong.gd;

import java.sql.*;
import java.util.*;

import com.yong.db.YongDB;

public class GdInfoDAO {

    public GdInfoDAO() {
    }

    // 상품 상세정보 조회
    public GdInfoDTO getGoodsDetail(int gd_idx) throws Exception {
        try (Connection conn = YongDB.getConn()) {
            return getGoodsDetail(conn, gd_idx);
        }
    }

    // 장바구니, 주문 DAO에서도 사용할 상품 조회
    public GdInfoDTO getGoodsDetail(
            Connection conn, int gd_idx) throws Exception {

        GdInfoDTO dto = null;

        String sql =
            "SELECT g.*, i.group_name, "
            + "CASE "
            + "WHEN g.gd_sale_date > SYSDATE THEN '판매예정' "
            + "WHEN g.gd_sale_end IS NULL THEN '상시판매' "
            + "WHEN g.gd_sale_end < SYSDATE THEN '판매종료' "
            + "ELSE '판매중' "
            + "END AS sale_status "
            + "FROM gd_info g "
            + "LEFT JOIN idol_group i "
            + "ON g.group_idx = i.group_idx "
            + "WHERE g.gd_idx = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, gd_idx);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    dto = new GdInfoDTO();
                    dto.setGd_idx(rs.getInt("gd_idx"));
                    dto.setGd_tag_idx(rs.getInt("gd_tag_idx"));
                    dto.setGroup_idx(rs.getInt("group_idx"));
                    dto.setGd_name(rs.getString("gd_name"));
                    dto.setGd_value(rs.getLong("gd_value"));

                    // NULL과 숫자 0 구분
                    int stock = rs.getInt("gd_stock");
                    dto.setGd_stock(rs.wasNull() ? null : stock);
                    dto.setGd_sale_date(rs.getString("gd_sale_date"));
                    dto.setGd_sale_end(rs.getString("gd_sale_end"));
                    dto.setGd_title_img(rs.getString("gd_title_img"));
                    dto.setGd_detail_img(rs.getString("gd_detail_img"));
                    dto.setGd_notice_content(rs.getString("gd_notice_content"));
                    dto.setGd_notice_date(rs.getString("gd_notice_date"));
                    dto.setGroup_name(rs.getString("group_name"));
                    dto.setSale_status(rs.getString("sale_status"));
                }
            }
        }

        if (dto != null) {
            loadOptions(conn, dto);
        }
        return dto;
    }

    //그룹별 굿즈 목록 
    public ArrayList<GdInfoDTO> getGroupGoodsList(int group_idx) throws Exception{
    		
    		ArrayList<GdInfoDTO> list = new ArrayList<GdInfoDTO>();
    		
    	String sql = 
    		"SELECT g.gd_idx, g.gd_name, g.gd_value, g.gd_title_img, "
    		+ "g.gd_tag_idx, t.gd_tag_name "
    		+ "FROM gd_info g "
    		+ "JOIN gd_tag t ON g.gd_tag_idx = t.gd_tag_idx "
    		+ "WHERE g.group_idx = ? "
    		+ "ORDER BY g.gd_sale_date DESC";
    		
    	try(Connection conn = YongDB.getConn();
    			PreparedStatement ps = conn.prepareStatement(sql)) {
    				ps.setInt(1, group_idx);
    				try(ResultSet rs = ps.executeQuery()){
    					while(rs.next()) {
    						GdInfoDTO dto = new GdInfoDTO();
    						dto.setGd_idx(rs.getInt("gd_idx"));
    						dto.setGd_name(rs.getString("gd_name"));
    						dto.setGd_value(rs.getLong("gd_value"));
    						dto.setGd_title_img(rs.getString("gd_title_img"));
    						dto.setGd_tag_idx(rs.getInt("gd_tag_idx"));
    						dto.setGd_tag_name(rs.getString("gd_tag_name"));
    						list.add(dto);
    					}
    				}
    	}
    	return list;
    }

    //베스트 굿즈 목록
    public ArrayList<GdInfoDTO> getBestGoodsList(int count) throws Exception{
    	
    		ArrayList<GdInfoDTO> list = new ArrayList<GdInfoDTO>();
    	
    		 String sql =
    	                "SELECT * FROM ( "
    	                + "SELECT g.gd_idx, g.gd_name, g.gd_value, g.gd_title_img, "
    	                + "NVL(SUM(d.gd_order_amount), 0) AS total_amount "
    	                + "FROM gd_info g "
    	                + "LEFT JOIN gd_order_detail d ON g.gd_idx = d.gd_idx "
    	                + "GROUP BY g.gd_idx, g.gd_name, g.gd_value, g.gd_title_img, g.gd_sale_date "
    	                + "ORDER BY total_amount DESC, g.gd_sale_date DESC "
    	                + ") "
    	                + "WHERE rownum <= ?";

    	        try (Connection conn = YongDB.getConn();
    	             PreparedStatement ps = conn.prepareStatement(sql)) {
    	                ps.setInt(1, count);
    	                try (ResultSet rs = ps.executeQuery()) {
    	                        while (rs.next()) {
    	                                GdInfoDTO dto = new GdInfoDTO();
    	                                dto.setGd_idx(rs.getInt("gd_idx"));
    	                                dto.setGd_name(rs.getString("gd_name"));
    	                                dto.setGd_value(rs.getLong("gd_value"));
    	                                dto.setGd_title_img(rs.getString("gd_title_img"));
    	                                list.add(dto);
    	                        }
    	                }
    	        }
    	        return list;
    	    }
    
    
    
    // 상품 옵션 조회
    private void loadOptions(
            Connection conn, GdInfoDTO goods) throws Exception {

        String sql =
            "SELECT gd_option_idx, gd_idx, gd_tag_idx, "
            + "gd_member, gd_pakage, gd_option_stock "
            + "FROM gd_option "
            + "WHERE gd_idx = ? "
            + "ORDER BY gd_option_idx";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, goods.getGd_idx());

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    GdOptionDTO option = new GdOptionDTO();

                    option.setGd_option_idx(rs.getInt("gd_option_idx"));
                    option.setGd_idx(rs.getInt("gd_idx"));
                    option.setGd_tag_idx(rs.getInt("gd_tag_idx"));
                    option.setGd_member(rs.getString("gd_member"));
                    option.setGd_pakage(rs.getString("gd_pakage"));
                    option.setGd_option_stock(rs.getInt("gd_option_stock"));
                    goods.addOption(option);
                }
            }
        }
    }

    // 회원별 주문, 장바구니 변경 작업 동시 실행 방지
    static void lockUser(Connection conn, int user_idx)
            throws Exception {

        String sql =
            "SELECT user_idx FROM user_data "
            + "WHERE user_idx = ? FOR UPDATE";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, user_idx);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {

                    throw new IllegalArgumentException(
                            "회원 정보를 찾을 수 없습니다.");
                }
            }
        }
    }

    // 상품 및 옵션 잠금
    static void lockGoods(Connection conn,
            int gd_idx, int gd_option_idx) throws Exception {

        String sql =
            "SELECT gd_idx FROM gd_info "
            + "WHERE gd_idx = ? FOR UPDATE";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, gd_idx);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    throw new IllegalArgumentException(
                            "상품이 존재하지 않습니다.");
                }
            }
        }

        sql =
            "SELECT gd_option_idx FROM gd_option "
            + "WHERE gd_idx = ? "
            + "AND gd_option_idx = ? FOR UPDATE";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, gd_idx);
            ps.setInt(2, gd_option_idx);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    throw new IllegalArgumentException(
                            "상품 옵션이 존재하지 않습니다.");
                }
            }
        }
    }
}