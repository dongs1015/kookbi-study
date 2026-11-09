package movie;

import java.awt.*;
import java.awt.event.*;
import java.sql.*;

public class MovieSelect extends Panel {

	Connection conn = DB.get();
	Movie app;
	Button bt_ms_back, bt_ms_home;

	public MovieSelect(Movie app) {
		this.app = app;
		setLayout(new BorderLayout());

		Panel p_ms = new Panel(new BorderLayout());
		p_ms.add(buildMovieGrid());               // 가운데: 영화 포스터들
		p_ms.add(buildBottom(), "South");         // 아래: 뒤로가기/처음으로
		add(p_ms);
	}

	// DB에서 영화 목록을 읽어 칸을 만든다
	private Panel buildMovieGrid() {
		Panel grid = new Panel(new GridLayout(3, 5, 10, 10));
		try {
			PreparedStatement ps = conn.prepareStatement("select movie_id, title from movie");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				grid.add(createSlot(rs.getInt("movie_id"), rs.getString("title")));
			}
			rs.close();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return grid;
	}

	// 영화 한 칸 = 포스터 + 제목
	private Panel createSlot(int movie_id, String title) {
		Panel slot = new Panel(new BorderLayout());
		slot.add(createPoster(movie_id), "Center");

		Label titleLabel = new Label(title, Label.CENTER);
		titleLabel.setFont(new Font("맑은 고딕", Font.BOLD, 16));
		slot.add(titleLabel, "South");
		return slot;
	}

	// 포스터 이미지 + 클릭하면 상영 선택 화면으로 이동 요청
	private ImageCanvas createPoster(int movie_id) {
		ImageCanvas poster = new ImageCanvas("/images/" + movie_id + ".jpg");
		poster.addMouseListener(new MouseAdapter() {
			@Override
			public void mouseClicked(MouseEvent e) {
				app.showSchedule(movie_id);
			}
		});
		return poster;
	}

	// 하단 버튼
	private Panel buildBottom() {
		Panel under = new Panel(new BorderLayout(10, 10));
		bt_ms_back = new Button("뒤로가기");
		bt_ms_home = new Button("처음으로");
		under.add(bt_ms_back, "West");
		under.add(bt_ms_home, "East");
		return under;
	}
}