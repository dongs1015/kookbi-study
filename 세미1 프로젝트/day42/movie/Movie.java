package movie;

import java.awt.*;
import java.awt.event.*;

public class Movie extends Frame {
	
	
	ScheduleInfo info;   ///추가
	int movie_id;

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
    
    public void showSeat(ScheduleInfo info) {
    	this.info = info;
    	this.removeAll();
    	this.add(new seat(this,info.scheduleId,info.screenId));
    	this.validate();
    	this.repaint();
    }
    
    public void showPayment(int adultcount, int minorcount, boolean[][] picked, int[][] seatsId) {
    	this.removeAll();
    	this.add(new payment(this,info , adultcount, minorcount, picked, seatsId));
    	this.validate();
    	this.repaint();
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