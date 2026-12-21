package com.yong.gd;

public class GdMainBannerDTO {
	private int banner_idx;
	private int gd_idx;
	private String banner_title;
	private String banner_content;
	private String banner_img;
	private int banner_order;
	
	public GdMainBannerDTO(){
		
	}
	
	public GdMainBannerDTO(int banner_idx,int gd_idx, String banner_title, String banner_content, String banner_img, int banner_order) {
		super();
		this.banner_idx = banner_idx;
		this.gd_idx = gd_idx;
		this.banner_title = banner_title;
		this.banner_content = banner_content;
		this.banner_img = banner_img;
		this.banner_order = banner_order;
 	}

	public int getBanner_idx() {
		return banner_idx;
	}

	public void setBanner_idx(int banner_idx) {
		this.banner_idx = banner_idx;
	}

	public int getGd_idx() {
		return gd_idx;
	}

	public void setGd_idx(int gd_idx) {
		this.gd_idx = gd_idx;
	}

	public String getBanner_title() {
		return banner_title;
	}

	public void setBanner_title(String banner_title) {
		this.banner_title = banner_title;
	}

	public String getBanner_content() {
		return banner_content;
	}

	public void setBanner_content(String banner_content) {
		this.banner_content = banner_content;
	}

	public String getBanner_img() {
		return banner_img;
	}

	public void setBanner_img(String banner_img) {
		this.banner_img = banner_img;
	}

	public int getBanner_order() {
		return banner_order;
	}

	public void setBanner_order(int banner_order) {
		this.banner_order = banner_order;
	}
	
	
}


