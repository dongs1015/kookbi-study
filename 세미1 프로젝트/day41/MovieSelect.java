package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.ArrayList;

public class MovieSelect extends Panel implements ActionListener {
	
	Connection conn = DB.get();
	Movie movie;
	int schedule_id = 0;
	int screen_id = 0;
	String movieTitle="", screenName="";

	Panel p_ms, p_ms_1, p_ms_under;
	Button bt_ms_back;
	ArrayList<Button> bt_ms = new ArrayList<>();
	
	
	public MovieSelect(Movie movie) {
		this.movie = movie;
		
		this.setLayout(new BorderLayout());
		p_ms = new Panel(new BorderLayout());
		p_ms_1 = new Panel(new GridLayout (3, 5, 10, 10));
		p_ms_under = new Panel(new BorderLayout(10, 10));
		this.add(p_ms);
		
		try {
			PreparedStatement ps = conn.prepareStatement("select movie_id, title from movie");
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
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		//하단
		p_ms.add(p_ms_1);
		bt_ms_back = new Button("뒤로가기");
		p_ms.add(p_ms_under,"South");
		p_ms_under.add(bt_ms_back, "West");
		
	}

	@Override
	public void actionPerformed(ActionEvent e) {
		Object obj = e.getSource();
		
		for(int i = 0; i <bt_ms.size(); i++) {
			if(obj == bt_ms.get(i)) {
				int movie_id = Integer.parseInt(e.getActionCommand());
				movie.showSchedule(movie_id);
				return;
			}
		}
		
	}
}