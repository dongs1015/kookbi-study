package movie;

import java.awt.*;
import java.sql.*;
import java.awt.event.*;
import java.util.*;

public class Movie extends Frame implements ActionListener{
	
	
	Panel p_main, p_main_1, p_under;
	Button bt_back, bt_home;
	
	ArrayList<Button> bt_movie = new ArrayList<>();
	
	// movie schedule
	Panel p_top, p_midium, p_back, p_flow, p_midium1,p_top1;
	Label l_screen_id1, l_screen_id2;
	Button bt_schedule1,bt_schedule2,bt_schedule3,
	bt_schedule4,bt_schedule5,bt_schedule6;
	
	public Movie() {
		
		p_main = new Panel(new BorderLayout());
		p_main_1 = new Panel(new GridLayout(3, 5, 10, 10));
		p_under = new Panel(new BorderLayout(10 , 10));
		
		
		this.add(p_main);       // 첫화면
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url = "jdbc:oracle:thin:@localhost:1521:xe";
			String user ="scott";
			String pwd = "1234";
			Connection conn =DriverManager.getConnection(url, user, pwd);
			String sql = "select title from movie";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				Button b = new Button(rs.getString("title"));
				bt_movie.add(b);
				p_main_1.add(b);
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
	
		p_main.add(p_main_1); // 중간
		
		bt_back = new Button("뒤로가기"); // 하단
		p_main.add(p_under, "South");
		p_under.add(bt_back, "West");
	
	}
	
	public void movie_Schedule() {
		p_main=new Panel(new BorderLayout());
		p_flow=new Panel(new GridLayout(2,1,10,10));
		p_top=new Panel(new BorderLayout(10,10));
		p_top1= new Panel(new GridLayout(1,3,10,10));
		p_midium = new Panel(new BorderLayout(10,10));
		p_midium1= new Panel(new GridLayout(1,3,10,10));
		p_back= new Panel(new BorderLayout(10, 10));
		
		p_main.add(p_flow);
		p_flow.add(p_top);
		p_flow.add(p_midium);
		p_main.add(p_back, "South");
		p_top.add(p_top1);
		p_midium.add(p_midium1);
		
		l_screen_id1 = new Label("2D관", Label.LEFT);
		l_screen_id2 = new Label("3D관", Label.LEFT);
		
		bt_schedule1 = new Button("남은");
		bt_schedule2 = new Button("시작");
		bt_schedule3 = new Button("시간");
		bt_schedule4 = new Button("끝나는");
		bt_schedule5 = new Button("시작");
		bt_schedule6 = new Button("시간");
		bt_back = new Button("뒤로가기");
		bt_home = new Button("처음으로");
		
		//상단
		p_top.add(l_screen_id1,"North");
		p_top1.add(bt_schedule1, "West");
		p_top1.add(bt_schedule2, "Center");
		p_top1.add(bt_schedule3, "East");
		
		//중단
		p_midium.add(l_screen_id2,"North");
		p_midium1.add(bt_schedule4, "West");
		p_midium1.add(bt_schedule5, "Center");
		p_midium1.add(bt_schedule6, "East");
		
		//하단
		p_back.add(bt_back, "West");
		p_back.add(bt_home, "East");
		
		bt_schedule1.addActionListener(this);
		
	}
	
	@Override
	public void actionPerformed(ActionEvent e) {
		Object obj = e.getSource();
		
		for(int i= 0; i<bt_movie.size(); i++) {
		if(obj == bt_movie.get(i)) {
			this.remove(p_main);
			movie_Schedule();
			this.add(p_main);
			this.validate();}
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
