package com.yong.wf;
import java.io.*;
public class WebFolderDAO {

    private String abspath;
    private String userid;

    private long totalSize,usedSize,freeSize;
    
    private String crpath; /**현재위치를 기억하기 위해 생성*/
    
    public WebFolderDAO() {
       totalSize= 1024*1024*10;
       usedSize=0;
       freeSize=0;
    }

    public WebFolderDAO(String abspath, String userid) {
        super();
        this.abspath = abspath;
        this.userid = userid;
    }

    public String getAbspath() {
        return abspath;
    }

    public void setAbspath(String abspath) {
        this.abspath = abspath;
    }

    public String getUserid() {
        return userid;
    }

    public void setUserid(String userid) {
        this.userid = userid;
    }

    
    public long getTotalSize() {
		return totalSize;
	}

	public void setTotalSize(int totalSize) {
		this.totalSize = totalSize;
	}

	public long getUsedSize() {
		return usedSize;
	}

	public void setUsedSize(int usedSize) {
		this.usedSize = usedSize;
	}

	public long getFreeSize() {
		return freeSize;
	}

	public void setFreeSize(int freeSize) {
		this.freeSize = freeSize;
	}

	
	public String getCrpath() {
		return crpath;
	}

	public void setCrpath(String crpath) {
		this.crpath = crpath;
	}

	/**폴더의 존재유무 확인 및 생성관련*/
    public void folderExists() {
        File f = new File(abspath+"/"+userid);
        if(!f.exists()) {
        	f.mkdir();
        }
        usedSize=0;
        folderSize(f);
        freeSize=totalSize-usedSize;
    }
    
    /**용량관련 메서드*/
    public void folderSize(File f) { /**재귀 함수 호출 먼저 시작한게 가장늦게 끝나고 가장늦게 시작한게 가장빨리끝*/
    	File files[]= f.listFiles();
    	for(int i=0; i<files.length;i++) {
    		if(files[i].isFile()) {
    			usedSize+=files[i].length();
    		}else {
    			folderSize(files[i]);
    		}
    	}
    }
}