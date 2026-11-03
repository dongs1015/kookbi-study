package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.ArrayList;

public class ScheduleSelect extends Panel implements ActionListener {
    Movie app;
    Connection conn = DB.get();                       
    int schedule_id = 0;                   
    int screen_id = 0;                     
    String movieTitle = "", screenName = "", showDate = "", startTime = "", endTime = "";
    Panel p_ss_back, p_ss_flow, p_ss_screen, p_ss_ticket;
    Button bt_ss_back, bt_ss_home, bt_ss_1;
    ArrayList<Button> bt_ss_list = new ArrayList<>();

    public ScheduleSelect(Movie app, int movie_id) {
        this.app = app;
        this.setLayout(new BorderLayout());
        p_ss_flow = new Panel(new GridLayout(4, 1, 10, 10));
        p_ss_back = new Panel(new BorderLayout(10,10));
        this.add(p_ss_flow);
        this.add(p_ss_back, "South");

        bt_ss_back = new Button("뒤로가기");
        bt_ss_home = new Button("처음으로");
        bt_ss_back.addActionListener(this);
        bt_ss_home.addActionListener(this);

        String sql = "select sc.screen_id, sc.screen_num, sc.total_seats, " +
              "sch.schedule_id, sch.show_start_time, sch.show_end_time, m.runtime, " +
              "sc.total_seats - count(t.ticket_id) as remain_seats " +
              "from schedule sch " +
              "join screen sc on sch.screen_id = sc.screen_id " +
              "left join ticket t on t.schedule_id = sch.schedule_id " +
              "join movie m on sch.movie_id = m.movie_id " +
              "where sch.movie_id = ? " +
              "group by sc.screen_id, sc.screen_num, sc.total_seats, " +
              "sch.schedule_id, sch.show_start_time, sch.show_end_time , m.runtime " +
              "order by sc.screen_id, sch.show_start_time";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movie_id);
            ResultSet rs = ps.executeQuery();
            int prevScreen = -1; 
            while(rs.next()) {
                int sid = rs.getInt("screen_id"); 
                if (sid != prevScreen) {          
                    p_ss_screen = new Panel(new BorderLayout());
                    p_ss_screen.add(new Label(rs.getString("screen_num"), Label.LEFT), "North");
                    p_ss_ticket = new Panel(new GridLayout(0, 3, 10, 10));
                    p_ss_screen.add(p_ss_ticket, "Center");
                    p_ss_flow.add(p_ss_screen);
                    prevScreen = sid;      
                }
                bt_ss_1 = new Button(rs.getString("show_start_time")
                        + "~" + rs.getString("show_end_time"));
                bt_ss_1.setActionCommand(String.valueOf(rs.getInt("schedule_id")));
                bt_ss_list.add(bt_ss_1);
                Panel p_ss_slot = new Panel(new GridLayout(3,1));
                p_ss_slot.add(bt_ss_1);
                p_ss_slot.add(new Label(rs.getInt("remain_seats")+ "/"+ rs.getInt("total_seats")+"(석)", Label.CENTER));
                p_ss_slot.add(new Label(rs.getInt("runtime")+ "분", Label.CENTER));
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
                schedule_id = Integer.parseInt(e.getActionCommand());
                app.showSeat(schedule_id);
                return;
            }
        }
    }
}