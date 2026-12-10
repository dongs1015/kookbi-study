package com.yong.gallery;

public class GalleryDTO {
	private int idx;
	private String oldimgname;
	private String newimgname;
	private String writerid;
	private String writername;
	
	public GalleryDTO() {
		
	}
	
	public GalleryDTO(int idx, String oldimgname, String newimgname, String writerid, String writername) {
		super();
		this.idx =idx;
		this.oldimgname = oldimgname;
		this.newimgname = newimgname;
		this.writerid = writerid;
		this.writername =writername;
		
	}

	public int getIdx() {
		return idx;
	}

	public void setIdx(int idx) {
		this.idx = idx;
	}

	public String getOldimgname() {
		return oldimgname;
	}

	public void setOldimgname(String oldimgname) {
		this.oldimgname = oldimgname;
	}

	public String getNewimgname() {
		return newimgname;
	}

	public void setNewimgname(String newimgname) {
		this.newimgname = newimgname;
	}

	public String getWriterid() {
		return writerid;
	}

	public void setWriterid(String writerid) {
		this.writerid = writerid;
	}

	public String getWritername() {
		return writername;
	}

	public void setWritername(String writername) {
		this.writername = writername;
	}

	
}
