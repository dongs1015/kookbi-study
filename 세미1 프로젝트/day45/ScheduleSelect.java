package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.ArrayList;

public class ScheduleSelect extends Panel implements ActionListener {

    // 선택한 영화의 상영 일정 조회 (영화번호는 ? 자리에 넣음)
    private static final String SCHEDULE_SQL =
            "select sc.screen_id, m.title, sch.show_date, sc.screen_num, sc.total_seats, " +
            "sch.schedule_id, sch.show_start_time, sch.show_end_time, m.runtime, " +
            "sc.total_seats - count(t.ticket_id) as remain_seats " +
            "from schedule sch " +
            "join screen sc on sch.screen_id = sc.screen_id " +
            "left join ticket t on t.schedule_id = sch.schedule_id " +
            "join movie m on sch.movie_id = m.movie_id " +
            "where sch.movie_id = ? " +
            "group by sc.screen_id, sc.screen_num, sc.total_seats, m.title, sch.show_date, " +
            "sch.schedule_id, sch.show_start_time, sch.show_end_time , m.runtime " +
            "order by sc.screen_id, sch.show_start_time";

    Movie app;
    Connection conn = DB.get();
    Button bt_ss_back, bt_ss_home;
    ArrayList<Button> bt_ss_list = new ArrayList<>();
    ArrayList<ScheduleInfo> infoList = new ArrayList<>();   // bt_ss_list와 같은 순서

    public ScheduleSelect(Movie app, int movie_id) {
        this.app = app;
        setLayout(new BorderLayout());

        Panel flow = new Panel(new GridLayout(4, 1, 10, 10));
        add(flow);                          // 가운데: 관별 상영 목록
        add(buildBottom(), "South");        // 아래: 뒤로가기/처음으로
        loadSchedules(flow, movie_id);      // DB 조회 후 flow에 채우기
    }

    // 하단 버튼
    private Panel buildBottom() {
        Panel bottom = new Panel(new BorderLayout(10, 10));
        bt_ss_back = new Button("뒤로가기");
        bt_ss_home = new Button("처음으로");
        bt_ss_back.addActionListener(this);
        bt_ss_home.addActionListener(this);
        bottom.add(bt_ss_back, "West");
        bottom.add(bt_ss_home, "East");
        return bottom;
    }

    // DB에서 상영 일정을 읽어 화면을 채운다
    private void loadSchedules(Panel flow, int movie_id) {
        try {
            PreparedStatement ps = conn.prepareStatement(SCHEDULE_SQL);
            ps.setInt(1, movie_id);
            ResultSet rs = ps.executeQuery();

            int prevScreen = -1;               // 직전 행의 관 번호
            Panel ticketPanel = null;          // 현재 관의 시간 버튼 영역
            while (rs.next()) {
                int sid = rs.getInt("screen_id");
                if (sid != prevScreen) {       // 관이 바뀔 때만 새 칸 생성
                    ticketPanel = addScreenSection(flow, rs.getString("screen_num"));
                    prevScreen = sid;
                }
                Button btn = createTimeButton(rs);
                bt_ss_list.add(btn);                 // 버튼과
                infoList.add(createInfo(rs));        // 상영 정보를 같은 순서로 저장
                ticketPanel.add(createSlot(rs, btn));
            }
            rs.close();
            ps.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 관 한 칸(관 이름 + 시간 버튼 영역)을 만들어 붙이고, 시간 버튼 영역을 돌려준다
    private Panel addScreenSection(Panel flow, String screenName) {
        Panel screen = new Panel(new BorderLayout());
        screen.setFont(new Font("맑은 고딕", Font.PLAIN, 30));
        screen.add(new Label(screenName, Label.LEFT), "North");

        Panel ticketPanel = new Panel(new GridLayout(0, 3, 10, 10));
        screen.add(ticketPanel, "Center");
        flow.add(screen);
        return ticketPanel;
    }

    // 상영 한 건의 정보를 ScheduleInfo에 담는다 (좌석 화면, 결제 화면에 넘길 값)
    private ScheduleInfo createInfo(ResultSet rs) throws SQLException {
        ScheduleInfo info = new ScheduleInfo();
        info.scheduleId = rs.getInt("schedule_id");
        info.screenId   = rs.getInt("screen_id");
        info.title      = rs.getString("title");
        info.screenName = rs.getString("screen_num");
        String d = rs.getString("show_date");
        info.showDate   = (d != null && d.length() >= 10) ? d.substring(0, 10) : "";
        info.startTime  = rs.getString("show_start_time");
        info.endTime    = rs.getString("show_end_time");
        return info;
    }

    // 시간 버튼 (예: 0900~1100)
    private Button createTimeButton(ResultSet rs) throws SQLException {
        Button btn = new Button(rs.getString("show_start_time") + "~" + rs.getString("show_end_time"));
        btn.addActionListener(this);
        return btn;
    }

    // 슬롯 한 칸 = 시간 버튼 + 남은 좌석(빨강) + 러닝타임
    private Panel createSlot(ResultSet rs, Button btn) throws SQLException {
        Panel slot = new Panel(new GridLayout(3, 1));
        slot.add(btn);

        Panel seatInfo = new Panel(new FlowLayout(FlowLayout.CENTER, 0, 0));
        Label remainLabel = new Label(String.valueOf(rs.getInt("remain_seats")));
        remainLabel.setForeground(Color.RED);
        Label totalLabel = new Label("/ " + rs.getInt("total_seats") + " (석)");
        seatInfo.add(remainLabel);
        seatInfo.add(totalLabel);
        slot.add(seatInfo);

        slot.add(new Label(rs.getInt("runtime") + "분", Label.CENTER));
        return slot;
    }

    @Override
    public void actionPerformed(ActionEvent e) {
        Object obj = e.getSource();

        // 뒤로가기, 처음으로 → 영화 선택 화면
        if (obj == bt_ss_back || obj == bt_ss_home) {
            app.showMovieSelect();
            return;
        }

        // 시간 버튼 → i번째 상영 정보를 좌석 화면으로 전달
        for (int i = 0; i < bt_ss_list.size(); i++) {
            if (obj == bt_ss_list.get(i)) {
                app.showSeat(infoList.get(i));
                return;
            }
        }
    }
}