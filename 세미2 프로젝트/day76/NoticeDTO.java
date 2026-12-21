package com.yong.gd;

public class NoticeDTO {
	private int notice_idx;
	private String notice_category;
	private String notice_title;
	private String notice_content;
	private String notice_date;

	public NoticeDTO() {
		
	}

	
	public NoticeDTO(int notice_idx, String notice_category, String notice_title, String notice_content, String notice_date) {
		super();
		this.notice_idx = notice_idx;
		this.notice_category = notice_category;
		this.notice_title = notice_title;
		this.notice_content = notice_content;
		this.notice_date = notice_date;
	}
	
	public int getNotice_idx() {
		return notice_idx;
	}

	public void setNotice_idx(int notice_idx) {
		this.notice_idx = notice_idx;
	}

	public String getNotice_category() {
		return notice_category;
	}

	public void setNotice_category(String notice_category) {
		this.notice_category = notice_category;
	}

	public String getNotice_title() {
		return notice_title;
	}

	public void setNotice_title(String notice_title) {
		this.notice_title = notice_title;
	}

	public String getNotice_content() {
		return notice_content;
	}

	public void setNotice_content(String notice_content) {
		this.notice_content = notice_content;
	}

	public String getNotice_date() {
		return notice_date;
	}

	public void setNotice_date(String notice_date) {
		this.notice_date = notice_date;
	}
	
	
	
}

