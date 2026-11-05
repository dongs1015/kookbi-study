package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.ArrayList;

public class ScheduleSelect extends Panel implements ActionListener {
    Movie app;
    Connection conn = DB.get();                       
    Button bt_ss_back, bt_ss_home;
    ArrayList<Button> bt_ss_list = new ArrayList<>();
    ArrayList<ScheduleInfo> infoList = new ArrayList<>();  //추가

    public ScheduleSelect(Movie app, int movie_id) {
        this.app = app;
        setLayout(new BorderLayout());
        Panel p_ss_flow = new Panel(new GridLayout(4, 1, 10, 10));
        Panel p_ss_back = new Panel(new BorderLayout(10,10));
        add(p_ss_flow);
        add(p_ss_back, "South");

        bt_ss_back = new Button("뒤로가기");
        bt_ss_home = new Button("처음으로");
        bt_ss_back.addActionListener(this);
        bt_ss_home.addActionListener(this);

        String sql = "select sc.screen_id, m.title, sch.show_date, sc.screen_num, sc.total_seats, " +
              "sch.schedule_id, sch.show_start_time, sch.show_end_time, m.runtime, " +
              "sc.total_seats - count(t.ticket_id) as remain_seats " +
              "from schedule sch " +
              "join screen sc on sch.screen_id = sc.screen_id " +
              "left join ticket t on t.schedule_id = sch.schedule_id " +
              "join movie m on sch.movie_id = m.movie_id " +
              "where sch.movie_id = ? " +
              "group by sc.screen_id, sc.screen_num, sc.total_seats, m.title, sch.show_date, " +
              "sch.schedule_id, sch.show_start_time, sch.show_end_time , m.runtime " +
              "order by sc.screen_id, sch.show_start_time";    //Sql수정 m.title, show_date select 추가

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movie_id);
            ResultSet rs = ps.executeQuery();
            int prevScreen = -1; 
            Panel p_ss_ticket = null;
            while(rs.next()) {
                int sid = rs.getInt("screen_id"); 
                if (sid != prevScreen) {       
                    Panel p_ss_screen = new Panel(new BorderLayout());
                    p_ss_screen.setFont(new Font("맑은 고딕", Font.PLAIN, 30));
                    p_ss_screen.add(new Label(rs.getString("screen_num"), Label.LEFT), "North");
                    p_ss_ticket = new Panel(new GridLayout(0, 3, 10, 10));
                    p_ss_screen.add(p_ss_ticket, "Center");
                    p_ss_flow.add(p_ss_screen);
                    prevScreen = sid;      
                }
					///////////////////////////////////////////scheduleinfo관련 추가
					ScheduleInfo info = new ScheduleInfo();
					info.scheduleId = rs.getInt("schedule_id");
					info.screenId   = rs.getInt("screen_id");
					info.title      = rs.getString("title");
					info.screenName = rs.getString("screen_num");
					String d = rs.getString("show_date");
					info.showDate   = (d != null && d.length() >= 10) ? d.substring(0, 10) : "";
					info.startTime  = rs.getString("show_start_time");
					info.endTime    = rs.getString("show_end_time");
					infoList.add(info);   // bt_ss_list.add(bt_ss_1)과 같은 순서로 들어감
					//////////////////////////////////////////////////////////////////
                Button bt_ss_1 = new Button(rs.getString("show_start_time")
                        + "~" + rs.getString("show_end_time"));
                bt_ss_1.setActionCommand(String.valueOf(rs.getInt("schedule_id")));
                bt_ss_list.add(bt_ss_1);
                Panel p_ss_slot = new Panel(new GridLayout(3,1));
                p_ss_slot.add(bt_ss_1);                                

                Panel p_seat_info = new Panel(new FlowLayout(FlowLayout.CENTER, 0, 0));
                Label remainLabel = new Label(String.valueOf(rs.getInt("remain_seats")));
                remainLabel.setForeground(Color.RED);                          // 남은 좌석만 빨강
                Label totalLabel = new Label("/ " + rs.getInt("total_seats") + " (석)");
                p_seat_info.add(remainLabel);
                p_seat_info.add(totalLabel);
                p_ss_slot.add(p_seat_info);                                   // 2칸: 좌석

                p_ss_slot.add(new Label(rs.getInt("runtime") + "분", Label.CENTER));   // 3칸: 러닝타임
                p_ss_ticket.add(p_ss_slot);
                bt_ss_1.addActionListener(this);
            }
            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        p_ss_back.add(bt_ss_back, "West");
        p_ss_back.add(bt_ss_home, "East");
    }

    
    @Override
    public void actionPerformed(ActionEvent e) {
        Object obj = e.getSource();

        // 뒤로가기 버튼 처리 (영화 선택 화면으로 이동)
        if (obj == bt_ss_back) {
            app.showMovieSelect();
            return;
        }

        // 처음으로 버튼 처리 (영화 선택 화면으로 이동)
        if (obj == bt_ss_home) {
            app.showMovieSelect();
            return;
        }

        // 시간표 버튼 클릭 시 좌석 화면으로 이동
        for (int i = 0; i < bt_ss_list.size(); i++) {
            if (obj == bt_ss_list.get(i)) {
                app.showSeat(infoList.get(i));
                return;
            }
        }
    }
}