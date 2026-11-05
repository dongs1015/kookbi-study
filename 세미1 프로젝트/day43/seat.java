package movie;

import java.sql.*;
import java.awt.*;
import java.awt.event.*;

public class seat extends Panel implements ActionListener {
	
	Movie app;
    // ===== 공통 =====
    Connection conn;                       // DB 연결 (하나만 만들어서 계속 사용)
    int schedule_id = 0;                   // 선택한 상영 번호
    int screen_id = 0;                     // 선택한 상영의 관 번호
//  String movieTitle = "", screenName = "", showDate = "", startTime = "", endTime = "";
    
    // ===== 2. 인원 / 좌석 선택 화면 =====
    Label adult_label, minor_label, ticket_infor_adult, ticket_infor_minor, seat_msg;
    Button adultbtn[] = new Button[7];
    Button minorbtn[] = new Button[7];
    Button seats[][];
    boolean picked[][];
    boolean reserved[][];
    int seatsId[][] = new int[30][30];
    Button next_btn, back1_btn, back2_btn;

    int adultcount = 0;
    int minorcount = 0;
    int adult_plus_minor = 0;
    int pickedcount = 0;
//삭제예약    int row = 0;
//    int col = 0;
    
    public seat(Movie app,int schedule_id, int screen_id ) {
    	
    	setLayout(new BorderLayout());  
    	this.app = app;
    	this.schedule_id = schedule_id;
    	this.screen_id = screen_id;
    	conn = DB.get();
        // 상단: 인원 버튼
        Panel p_north = new Panel(new GridLayout(2, 8));

        adult_label = new Label("성인", Label.CENTER);
        adult_label.setFont(new Font("맑은 고딕", Font.BOLD, 13));
        p_north.add(adult_label);
        for (int i = 0; i < adultbtn.length; i++) {
            adultbtn[i] = new Button(String.valueOf(i + 1));
            adultbtn[i].setBackground(Color.white);
            adultbtn[i].addActionListener(this);
            p_north.add(adultbtn[i]);
        }

        minor_label = new Label("청소년", Label.CENTER);
        minor_label.setFont(new Font("맑은 고딕", Font.BOLD, 13));
        p_north.add(minor_label);
        for (int i = 0; i < minorbtn.length; i++) {
            minorbtn[i] = new Button(String.valueOf(i + 1));
            minorbtn[i].setBackground(Color.white);
            minorbtn[i].addActionListener(this);
            p_north.add(minorbtn[i]);
        }
        this.add(p_north, "North");

        // 중앙: 좌석표 (seat 테이블에서 읽기)
        //seatsId = new int[30][30]; 삭제예약
        int row = 0;
        int col = 0;
        String sql = "SELECT seat_id, seat_row, seat_col FROM seat WHERE screen_id = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, screen_id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int r = rs.getInt("seat_row");
                int c = rs.getInt("seat_col");
                seatsId[r - 1][c - 1] = rs.getInt("seat_id");
                if (r > row) row = r;
                if (c > col) col = c;
            }
            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        seats = new Button[row][col];
        picked = new boolean[row][col];
        reserved = new boolean[row][col];

        Panel p_center = new Panel(new GridLayout(row, col + 1, 3, 3));
        for (int i = 0; i < row; i++) {
            Label rowLabel = new Label(String.valueOf((char) ('A' + i)), Label.CENTER);
            rowLabel.setFont(new Font("맑은 고딕", Font.BOLD, 13));
            p_center.add(rowLabel);

            for (int k = 0; k < col; k++) {
                seats[i][k] = new Button(String.valueOf(k + 1));
                seats[i][k].setBackground(Color.white);
                seats[i][k].addActionListener(this);
                p_center.add(seats[i][k]);
            }
        }
        this.add(p_center, "Center");

        loadReservedSeats();   // 버튼을 만든 뒤에 호출

        // 하단
        Panel p_bottom_main = new Panel(new BorderLayout());
        Panel p_bottom = new Panel(new FlowLayout());

        ticket_infor_adult = new Label("성인:0");
        ticket_infor_minor = new Label("청소년:0");
        seat_msg = new Label("인원을 먼저 선택하세요                    ");
        p_bottom.add(ticket_infor_adult);
        p_bottom.add(ticket_infor_minor);

        next_btn = new Button("확인");
        next_btn.setEnabled(false);
        next_btn.addActionListener(this);
        p_bottom.add(next_btn);

        back1_btn = new Button("뒤로가기");
        back2_btn = new Button("처음으로");
        back1_btn.addActionListener(this);
        back2_btn.addActionListener(this);
        p_bottom_main.add(back1_btn, "West");
        p_bottom_main.add(back2_btn, "East");
        p_bottom_main.add(p_bottom, "Center");
        p_bottom_main.add(seat_msg, "North");

        this.add(p_bottom_main, "South");
    }
    
    // 이미 팔린 좌석은 막기
    void loadReservedSeats() {
        String sql = "SELECT st.seat_row, st.seat_col "
                + "FROM ticket t JOIN seat st ON t.seat_id = st.seat_id "
                + "WHERE t.schedule_id = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, schedule_id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int r = rs.getInt("seat_row") - 1;
                int c = rs.getInt("seat_col") - 1;
                reserved[r][c] = true;
                seats[r][c].setBackground(Color.DARK_GRAY);
                seats[r][c].setEnabled(false);
            }
            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 좌석 선택 / 해제
    void toggleSeat(int i, int k) {
        if (reserved[i][k]) return;

        adult_plus_minor = adultcount + minorcount;
        if (adult_plus_minor == 0) {
            seat_msg.setText("인원을 먼저 선택하세요");
            return;
        }

        if (picked[i][k]) {                         // 이미 선택 → 해제
            picked[i][k] = false;
            pickedcount--;
            seats[i][k].setBackground(Color.white);
            seat_msg.setText("");
        } else {                                    // 새로 선택
            if (pickedcount >= adult_plus_minor) {
                seat_msg.setText(adult_plus_minor + "명까지만 선택 가능합니다");
                return;
            }
            picked[i][k] = true;
            pickedcount++;
            seats[i][k].setBackground(Color.blue);
            seat_msg.setText("");
        }
        updateNext();
    }

    // 인원이 바뀌면 좌석 선택 초기화
    void onCountChanged() {
        adult_plus_minor = adultcount + minorcount;
        resetSeats();
        seat_msg.setText("");
        updateNext();
    }

    void resetSeats() {
        if (seats == null) return;
        for (int i = 0; i < seats.length; i++) {
            for (int k = 0; k < seats[i].length; k++) {
                picked[i][k] = false;
                if (!reserved[i][k]) seats[i][k].setBackground(Color.white);
            }
        }
        pickedcount = 0;
    }

    // 인원 수 == 선택한 좌석 수일 때만 '확인' 활성화
    void updateNext() {
        if (next_btn != null) {
            next_btn.setEnabled(adult_plus_minor > 0 && adult_plus_minor == pickedcount);
        }
    }
    
    @Override
    public void actionPerformed(ActionEvent e) {
    	Object obj = e.getSource();
        // --- 성인 인원 ---
        for (int i = 0; i < adultbtn.length; i++) {
            if (obj == adultbtn[i]) {
                adultcount = i + 1;
                ticket_infor_adult.setText("성인:" + adultcount);
                for (int k = 0; k < adultbtn.length; k++) adultbtn[k].setBackground(Color.white);
                adultbtn[i].setBackground(Color.red);
                onCountChanged();
                return;
            }
        }
        
        // --- 청소년 인원 ---
        for (int i = 0; i < minorbtn.length; i++) {
            if (obj == minorbtn[i]) {
                minorcount = i + 1;
                ticket_infor_minor.setText("청소년:" + minorcount);
                for (int k = 0; k < minorbtn.length; k++) minorbtn[k].setBackground(Color.white);
                minorbtn[i].setBackground(Color.red);
                onCountChanged();
                return;
            }
        }
        
        // --- 좌석 ---
        if (seats != null) {
            for (int i = 0; i < seats.length; i++) {
                for (int k = 0; k < seats[i].length; k++) {
                    if (obj == seats[i][k]) {
                        toggleSeat(i, k);
                        return;
                    }
                }
            }
        }
        
        // --- 확인 → 결제 확인 화면 ---
        if (obj == next_btn) {
            app.showPayment(adultcount, minorcount, picked, seatsId);
            return;
        }
        if (obj == back1_btn || obj == back2_btn) {
            app.showSchedule(app.movie_id); // 또는 showMovieSelect()
            return;
        }
    }
}
