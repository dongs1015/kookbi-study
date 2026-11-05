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
	        removeAll();
	        add(new MovieSelect(this));
	        validate();
	        repaint();
	    }
    
    public void showSchedule(int movie_id) {
    	this.movie_id = movie_id;
    	removeAll();
    	add(new ScheduleSelect(this,movie_id));
    	validate();
    	repaint();
    }
    
    public void showSeat(ScheduleInfo info) {
    	this.info = info;
    	removeAll();
    	add(new seat(this,info.scheduleId,info.screenId));
    	validate();
    	repaint();
    }
    
    public void showPayment(int adultcount, int minorcount, boolean[][] picked, int[][] seatsId) {
    	removeAll();
    	add(new payment(this,info , adultcount, minorcount, picked, seatsId));
    	validate();
    	repaint();
    }
    
    
    @Override
    public Insets getInsets() {
        return new Insets(50, 20, 20, 20);
    }
    
    public static void main(String[] args) {
        Movie mv = new Movie();
        mv.setSize(1000, 1000);
        mv.setVisible(true);
        mv.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosing(WindowEvent e) {
                System.exit(0);
            }
        });
    }
}