package movie;

import java.awt.*;
import java.sql.*;
import java.awt.event.*;
import java.util.*;

public class Movie extends Frame implements ActionListener{
	
	// movie select
	Panel p_ms, p_ms_1, p_ms_under , p_mi;  // ms movie select 의 약자 , mi movie information 의 약자
	Button bt_ms_b;                // b back의 약자
	
	ArrayList<Button> bt_ms = new ArrayList<>();

	// movie schedule
	Panel  p_mi_b, p_mi_fl, p_mi_sc,p_mi_t, p_mi_slot; // fl flow의 약자 , sc select의 약자 , t time의 약자
	Button  bt_mi_b, bt_mi_h, bt_mi_1;     // h home의 약자 1은 액션리스너 넣을려고 만든애
	
	ArrayList<Button> bt_mi_list = new ArrayList<>();
	
	int screen_id = 0;
	
	public Movie() {
		
		p_ms = new Panel(new BorderLayout());
		p_ms_1= new Panel(new GridLayout(3, 5, 10, 10));
		p_ms_under = new Panel(new BorderLayout(10 , 10));
		
		this.add(p_ms);       // 첫화면
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url = "jdbc:oracle:thin:@localhost:1521:xe";
			String user ="scott";
			String pwd = "1234";
			Connection conn =DriverManager.getConnection(url, user, pwd);
			String sql = "select movie_id, title from movie";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				Button b = new Button(rs.getString("title"));
				b.setActionCommand(String.valueOf(rs.getInt("movie_id")));
				bt_ms.add(b);
				p_ms_1.add(b);
				b.addActionListener(this);
			}
			
			rs.close();
			ps.close();
			conn.close();
			
		} catch (ClassNotFoundException e1) {
			System.out.println("DB연결실패");
			e1.printStackTrace();
		} catch (SQLException e1) {
			System.out.println("등록실패");
		}
	
		p_ms.add(p_ms_1); // 중간
		
		bt_ms_b = new Button("뒤로가기"); // 하단
		p_ms.add(p_ms_under, "South");
		p_ms_under.add(bt_ms_b, "West");
	
	}
	
	public void movie_Schedule(int movie_id) {
		
		p_mi=new Panel(new BorderLayout());
		p_mi_fl=new Panel(new GridLayout(4,1,10,10));
		p_mi_b= new Panel(new BorderLayout(10, 10));
		bt_mi_list.clear();
		
		p_mi.add(p_mi_fl);
		p_mi.add(p_mi_b, "South");
		
		bt_mi_b = new Button("뒤로가기");
		bt_mi_h = new Button("처음으로");
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
		// 자바 연결
		String url = "jdbc:oracle:thin:@localhost:1521:xe";
		String user = "scott";
		String pwd = "1234";
		Connection conn = DriverManager.getConnection(url, user, pwd);
		// 비지니스로직 구현
		// 패널 생성및 위치
		
		String sql ="select sc.screen_id, sc.screen_num, sc.total_seats, " +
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
		
		PreparedStatement ps =conn.prepareStatement(sql);
		ps.setInt(1, movie_id);
		ResultSet rs = ps.executeQuery();

		int prevScreen = -1;        //진전행에서 처리한 관번호 
		while(rs.next()) {                        
		    int sid = rs.getInt("screen_id");              // 지금 읽은 행의 관 번호
		    if (sid != prevScreen) {                       // 관이 바뀔 때만
		    	p_mi_sc = new Panel(new BorderLayout());
		    	p_mi_sc.add(new Label(rs.getString("screen_num"), Label.LEFT), "North");

		    	p_mi_t = new Panel(new GridLayout(0,3,10,10)); 
		    	    p_mi_sc.add(p_mi_t,"Center");
		    	    p_mi_fl.add(p_mi_sc);
		    	    prevScreen = sid;      // 영화 일정 
		    }
    	    	 
    	    bt_mi_1 = new Button(rs.getString("show_start_time")
		            + " ~ " + rs.getString("show_end_time"));
    	    bt_mi_1.setActionCommand(String.valueOf(rs.getInt("schedule_id")));
    	    bt_mi_list.add(bt_mi_1);
    	    p_mi_slot = new Panel(new GridLayout(3, 1));      // 위: 버튼, 아래: 좌석
    	    p_mi_slot.add(bt_mi_1);
    	    p_mi_slot.add(new Label(rs.getInt("remain_seats") + "/" + rs.getInt("total_seats") +"(석)", Label.CENTER));
    	    p_mi_slot.add(new Label(rs.getInt("runtime")+ "분", Label.CENTER));
    	    p_mi_t.add(p_mi_slot);
		    bt_mi_1.addActionListener(this);
		       
		}											

		rs.close();
		ps.close();
		conn.close();
		
		} catch (ClassNotFoundException e) {
				e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		//하단
		p_mi_b.add(bt_mi_b, "West");
		p_mi_b.add(bt_mi_h, "East");
		
	}
	
	@Override
	public void actionPerformed(ActionEvent e) {
		Object obj = e.getSource();
		
		for(int i= 0; i<bt_ms.size(); i++) {
		if(obj == bt_ms.get(i)) {
			int movie_id = Integer.parseInt(e.getActionCommand());
			this.remove(p_ms);
			movie_Schedule(movie_id);
			this.add(p_mi);
			this.validate();}
		}
		
		for (Button b : bt_mi_list) { // bt_mi_list에 들어있는 버튼들 하나씩 b에 꺼내서 반복
		    if (obj == b) {
		        int schedule_id = Integer.parseInt(e.getActionCommand());
		        System.out.println("선택한 스케줄: " + schedule_id);   // 일단 확인용
		    }
		}
		
		
	}

	@Override
	public Insets getInsets() {
		return new Insets(50, 20, 20, 20);
	}

	public static void main(String[] args) {
		
		Movie mv = new Movie();
		mv.setSize(500,500);
		mv.setVisible(true);

	}
}
