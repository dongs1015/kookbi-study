package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;

public class MovieSelect extends Panel{
	
	Connection conn = DB.get();
	Movie app;
	Button bt_ms_back, bt_ms_home;
	
	
	public MovieSelect(Movie app) {
		this.app = app;
		setLayout(new BorderLayout());
		Panel p_ms = new Panel(new BorderLayout());
		Panel p_ms_1 = new Panel(new GridLayout (3, 5, 10, 10));
		Panel p_ms_under = new Panel(new BorderLayout(10, 10));
		add(p_ms);
		
		try {
			PreparedStatement ps = conn.prepareStatement("select movie_id, title from movie");
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				 int movie_id = rs.getInt("movie_id");
				    String title = rs.getString("title");

				    ImageCanvas poster = new ImageCanvas("/images/" + movie_id + ".jpg");
				    poster.addMouseListener(new MouseAdapter() {
				        @Override
				        public void mouseClicked(MouseEvent e) {
				            app.showSchedule(movie_id);   // 포스터를 클릭하면 바로 이동
				        }
				    });

				    Panel slot = new Panel(new BorderLayout());
				    slot.add(poster, "Center");                        // 위: 포스터
				    Label titleLabel = new Label(title, Label.CENTER);	// 아래: 제목
				    titleLabel.setFont(new Font("맑은 고딕", Font.BOLD, 16));
				    slot.add(titleLabel, "South"); 
				    p_ms_1.add(slot);
				}
			rs.close();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		//하단
		p_ms.add(p_ms_1);
		bt_ms_back = new Button("뒤로가기");
		bt_ms_home = new Button("처음으로");
		p_ms.add(p_ms_under,"South");
		p_ms_under.add(bt_ms_back, "West");
		p_ms_under.add(bt_ms_home, "East");
		
	}
}