package movie;

import java.awt.*;
import java.sql.*;
import java.awt.event.*;

public class payment extends Panel implements ActionListener {
	
	Movie app;
    // ===== 3. 결제 확인 화면 =====
    Label pay_check;
    Button pay_btn, back3_btn, back4_btn;
    TextArea ta_movie_info;
    Connection conn;
    int adultcount,minorcount, schedule_id;
    boolean[][] picked;
    int[][] seatsId;
    String movieTitle, screenName, showDate, startTime, endTime;

    final int ADULT_PRICE = 12000;
    final int MINOR_PRICE = 9000;

    
    
    
    public payment(Movie app,int schedule_id, String movieTitle, String screenName,
            String showDate, String startTime, String endTime,
            int adultcount, int minorcount,
            boolean[][] picked, int[][] seatsId) {
    	this.adultcount = adultcount;
    	conn=DB.get();
    	
    	this.app = app;
    	this.schedule_id = schedule_id;
        this.movieTitle = movieTitle;
        this.screenName = screenName;
        this.showDate = showDate;
        this.startTime = startTime;
        this.endTime = endTime;
        this.adultcount = adultcount;
        this.minorcount = minorcount;
        this.picked = picked;
        this.seatsId = seatsId;
        
        setLayout(new BorderLayout());   
        Panel p = new Panel(new BorderLayout(10, 10));
        Panel p_center = new Panel(new BorderLayout(5, 5));
        Panel p_bottom = new Panel(new BorderLayout(5, 5));

        Label title = new Label("예매 정보 확인", Label.CENTER);
        title.setFont(new Font("맑은 고딕", Font.BOLD, 20));

        ta_movie_info = new TextArea("", 10, 30);
        ta_movie_info.setFont(new Font("맑은 고딕", Font.PLAIN, 16));
        ta_movie_info.setEditable(false);

        p_center.add(title, "North");
        p_center.add(ta_movie_info, "Center");

        pay_check = new Label("결제를 완료하여 주시기 바랍니다.", Label.CENTER);

        back3_btn = new Button("뒤로가기");
        back4_btn = new Button("처음으로");
        pay_btn = new Button("결제하기");

        Panel p_btns = new Panel(new FlowLayout());
        p_btns.add(back3_btn);
        p_btns.add(pay_btn);
        p_btns.add(back4_btn);

        p_bottom.add(pay_check, "North");
        p_bottom.add(p_btns, "Center");

        p.add(p_center, "Center");
        p.add(p_bottom, "South");
        this.add(p,"Center");

        back3_btn.addActionListener(this);
        back4_btn.addActionListener(this);
        pay_btn.addActionListener(this);
        fillInfo();  
    }
    
    // n번째 좌석의 가격 (앞에서부터 성인, 나머지 청소년)
    int priceOf(int n) {
        return (n < adultcount) ? ADULT_PRICE : MINOR_PRICE;
    }
    
    // 확인 화면에 내용 채우기 (DB 조회 없이 화면 선택값 사용)
    void fillInfo() {
        ta_movie_info.setText("");
        ta_movie_info.append("영화: " + movieTitle + "\n");
        ta_movie_info.append("관: " + screenName + "\n");
        ta_movie_info.append("일시: " + showDate + " " + startTime + " ~ " + endTime + "\n\n");
        ta_movie_info.append("성인: " + adultcount + "명\n");
        ta_movie_info.append("청소년: " + minorcount + "명\n");
        ta_movie_info.append("좌석: ");

        int n = 0;
        int total = 0;
        for (int i = 0; i < picked.length; i++) {
            for (int k = 0; k < picked[i].length; k++) {
                if (picked[i][k]) {
                    ta_movie_info.append((char) ('A' + i) + "" + (k + 1) + " ");
                    total += priceOf(n);
                    n++;
                }
            }
        }
        ta_movie_info.append("\n\n결제 금액: " + total + "원\n");
    }

    // 결제하기: 선택한 좌석을 ticket에 저장
    void pay() {
        String sql = "INSERT INTO ticket (ticket_id, schedule_id, seat_id, price) "
                + "VALUES (ticket_idx.NEXTVAL, ?, ?, ?)";
        try {
            conn.setAutoCommit(false);            // 전부 성공해야 저장
            PreparedStatement ps = conn.prepareStatement(sql);
            int n = 0;
            for (int i = 0; i < picked.length; i++) {
                for (int k = 0; k < picked[i].length; k++) {
                    if (picked[i][k]) {
                        ps.setInt(1, schedule_id);
                        ps.setInt(2, seatsId[i][k]);
                        ps.setInt(3, priceOf(n));
                        ps.executeUpdate();
                        n++;
                    }
                }
            }
            ps.close();
            conn.commit();
            pay_check.setText("결제가 완료되었습니다!");
            pay_btn.setEnabled(false);
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                conn.rollback();
            } catch (SQLException e2) {
                e2.printStackTrace();
            }
            pay_check.setText("결제 실패: 이미 예매된 좌석이거나 DB 오류입니다.");
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException e3) {
                e3.printStackTrace();
            }
	
        }
        }
	
	@Override
	public void actionPerformed(ActionEvent e) {
		Object obj = e.getSource();
        // --- 결제 확인 화면의 버튼 ---
		if (obj == back3_btn) { app.showSeat(schedule_id); return; }
		if (obj == back4_btn) { app.showMovieSelect(); return; }
        if (obj == pay_btn) { pay(); return; }
		
	}
       
}
