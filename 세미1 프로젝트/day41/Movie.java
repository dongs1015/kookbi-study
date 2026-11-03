package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.ArrayList;

public class Movie extends Frame {
	
	int movie_id, schedule_id, screen_id;
    String movieTitle = "", screenName = "", showDate = "", startTime = "", endTime = "";

	 public Movie() {
	        showMovieSelect();   // 첫 화면 = 영화 선택
	    }

	    public void showMovieSelect() {
	        this.removeAll();
	        this.add(new MovieSelect(this));
	        this.validate();
	        this.repaint();
	    }
    
    public void showSchedule(int movie_id) {
    	this.movie_id = movie_id;
    	this.removeAll();
    	this.add(new ScheduleSelect(this,movie_id));
    	this.validate();
    	this.repaint();
    }
    
    public void showSeat(int schedule_id) {
    	this.schedule_id = schedule_id;
    	loadScheduleInfo(); 
    	this.removeAll();
    	this.add(new seat(this,schedule_id,screen_id));
    	this.validate();
    	this.repaint();
    }
    
    public void showPayment(int adultcount, int minorcount, boolean[][] picked, int[][] seatsId) {
    	this.removeAll();
    	this.add(new payment(this,schedule_id, movieTitle, screenName, showDate, startTime, endTime, adultcount, minorcount, picked, seatsId));
    	this.validate();
    	this.repaint();
    }
    
    
    void loadScheduleInfo() {
        String sql = "select sch.screen_id, m.title, sc.screen_num, sch.show_date, "
                + "sch.show_start_time, sch.show_end_time "
                + "from schedule sch "
                + "join movie m on sch.movie_id = m.movie_id "
                + "join screen sc on sch.screen_id = sc.screen_id "
                + "where sch.schedule_id = ?";
        try {
            PreparedStatement ps = DB.get().prepareStatement(sql);
            ps.setInt(1, schedule_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                screen_id = rs.getInt("screen_id");
                movieTitle = rs.getString("title");
                screenName = rs.getString("screen_num");
                String d = rs.getString("show_date");
                showDate = (d != null && d.length() >= 10) ? d.substring(0, 10) : "";
                startTime = rs.getString("show_start_time");
                endTime = rs.getString("show_end_time");
            }
            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }	
    
    @Override
    public Insets getInsets() {
        return new Insets(50, 20, 20, 20);
    }
    
    public static void main(String[] args) {
        Movie mv = new Movie();
        mv.setSize(500, 500);
        mv.setVisible(true);
        mv.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosing(WindowEvent e) {
                System.exit(0);
            }
        });
    }
}