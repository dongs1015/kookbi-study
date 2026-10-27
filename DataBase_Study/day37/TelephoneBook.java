package telephoneBook; // 교수님버전

import java.awt.*;
import java.awt.event.*;
import java.sql.*;

public class TelephoneBook extends Frame implements ActionListener{

	/**공통 컴포넌트*/
	MenuBar mb;
	Menu m_menu;
	MenuItem mi_tel_add, mi_tel_find,mi_tel_del, mi_tel_all, mi_close;
	Panel p_main;
	
	/**기본 화면 제목*/
	Label lb_main_title;
	
	/**등록관련 컴포넌트*/
	Label lb_add_title,lb_add_name,lb_add_age,lb_add_tel,lb_add_addr,lb_add_msg;
	TextField tf_add_name, tf_add_age, tf_add_tel, tf_add_addr;
	Button bt_add_result;
	
	/**검색관련 컴포넌트*/
	Label lb_find_title,lb_find_name;
	TextField tf_find_name;
	Button bt_find_result;
	TextArea ta_find_content;
	
	/**삭제 관련 컴포넌트*/
	Label lb_del_title, lb_del_idx, lb_del_msg;
	TextField tf_del_idx;
	Button bt_del_result;
	
	public TelephoneBook() {
		
		mb= new MenuBar();
		this.setMenuBar(mb);
		m_menu=new Menu("메뉴");
		mb.add(m_menu);
		mi_tel_add = new MenuItem("전화번호 등록");
		mi_tel_find = new MenuItem("전화번호 검색");
		mi_tel_del = new MenuItem("전화번호 삭제");
		mi_tel_all = new MenuItem("전화번호 모두보기");
		mi_close = new MenuItem("종료");
		m_menu.add(mi_tel_add);
		m_menu.add(mi_tel_find);
		m_menu.add(mi_tel_del);
		m_menu.add(mi_tel_all);
		m_menu.addSeparator();
		m_menu.add(mi_close);
		
		p_main= new Panel(new BorderLayout());
		lb_main_title = new Label("전화번호부 v1.0", Label.CENTER);
		p_main.add(lb_main_title);
		this.add(p_main);
		
		mi_tel_add.addActionListener(this);
		mi_tel_find.addActionListener(this);
		mi_tel_del.addActionListener(this);
		mi_tel_all.addActionListener(this);
		mi_close.addActionListener(this);
	}
	
	/**전화번호 등록관련 메서드*/
	public void makeTelAddView() {
		p_main=new Panel(new BorderLayout(10,10));
		
		//상단
		lb_add_title=new Label("전화번호 등록", Label.CENTER);
		p_main.add(lb_add_title, "North");
		
		//중단
		Panel p_temp1 = new Panel(new GridLayout(4,2,10,10));
		p_main.add(p_temp1, "Center");
		lb_add_name=new Label("이름:");
		lb_add_age=new Label("나이:");
		lb_add_tel=new Label("전화번호:");
		lb_add_addr=new Label("주소:");
		tf_add_name=new TextField();
		tf_add_age=new TextField();
		tf_add_tel=new TextField();
		tf_add_addr=new TextField();
		p_temp1.add(lb_add_name);
		p_temp1.add(tf_add_name);
		p_temp1.add(lb_add_age);
		p_temp1.add(tf_add_age);
		p_temp1.add(lb_add_tel);
		p_temp1.add(tf_add_tel);
		p_temp1.add(lb_add_addr);
		p_temp1.add(tf_add_addr);
		
		//하단
		Panel p_temp2 = new Panel(new BorderLayout());
		p_main.add(p_temp2,"South");
		lb_add_msg=new Label("메세지;", Label.LEFT);
		p_temp2.add(lb_add_msg,"West");
		bt_add_result=new Button("등록하기");
		p_temp2.add(bt_add_result, "East");
		
		bt_add_result.addActionListener(this);
	}
	/**검색화면 관련 메서드*/
	public void makeFindView() {
		p_main=new Panel(new BorderLayout(10, 10));
		//상단
		Panel p_temp1 = new Panel(new BorderLayout(10,10));
		p_main.add(p_temp1, "North");
		lb_find_title=new Label("전화번호 검색", Label.CENTER);
		lb_find_name=new Label("이름:");
		tf_find_name=new TextField();
		bt_find_result=new Button("검색");
		p_temp1.add(lb_find_title, "North");
		p_temp1.add(lb_find_name, "West");
		p_temp1.add(tf_find_name, "Center");
		p_temp1.add(bt_find_result, "East");
		
		//중단
		ta_find_content=new TextArea();
		p_main.add(ta_find_content,"Center");
		
		bt_find_result.addActionListener(this);
	}
	
	/**삭제관련 화면 메서드*/
	public void makeDelView() {
		p_main=new Panel(new BorderLayout(10,10));
		//상단
		Panel p_temp1 = new Panel(new BorderLayout(10,10));
		p_main.add(p_temp1,"North");
		lb_del_title=new Label("전화번호 삭제", Label.CENTER);
		p_temp1.add(lb_del_title, "North");
		lb_del_idx=new Label("인덱스번호");
		tf_del_idx=new TextField();
		bt_del_result=new Button("삭제");
		p_temp1.add(lb_del_idx, "West");
		p_temp1.add(tf_del_idx, "Center");
		p_temp1.add(bt_del_result, "East");
		
		//하단
		lb_del_msg = new Label("메세지:", Label.LEFT);
		p_main.add(lb_del_msg,"South");
		
		bt_del_result.addActionListener(this);
		
	}
	
	
	@Override
	public void actionPerformed(ActionEvent e) {
		Object obj=e.getSource();
		
		if(obj==mi_tel_add) {
			this.remove(p_main);
			makeTelAddView();
			this.add(p_main);
			this.validate();
		}else if(obj==bt_add_result) {
			try {
				Class.forName("oracle.jdbc.driver.OracleDriver");
				String url = "jdbc:oracle:thin:@localhost:1521:xe";
		        String user="scott";
		        String pwd="1234";
		        Connection conn = DriverManager.getConnection(url, user, pwd);
			
		        String name = tf_add_name.getText();
		        int age =Integer.parseInt(tf_add_age.getText());
		        String tel = tf_add_tel.getText();
		        String addr=tf_add_addr.getText();
		        
		        String sql="insert into student values(student_idx.nextval,?,?,?,?)";
		        PreparedStatement ps = conn.prepareStatement(sql);
		        ps.setString(1, name);
		        ps.setInt(2, age);
		        ps.setString(3, addr);
		        ps.setString(4, tel);
		        int count=ps.executeUpdate();
		        ps.close();
		        conn.close();
		        lb_add_msg.setText("메세지:전화번호등록 완료!");
		        
			} catch (ClassNotFoundException e1) {
				e1.printStackTrace();
			} catch (SQLException e1) {
				e1.printStackTrace();
			}
		}else if(obj==mi_tel_find) {
			this.remove(p_main);
			makeFindView();
			this.add(p_main);
			this.validate();
		}else if(obj==bt_find_result) {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url = "jdbc:oracle:thin:@localhost:1521:xe";
	        String user="scott";
	        String pwd="1234";
	        Connection conn = DriverManager.getConnection(url, user, pwd);
			String username = tf_find_name.getText();
			String sql="select * from student where name=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1,username);
			ResultSet rs = ps.executeQuery();
			
			String str="";
			if(rs.next()) {
				do {
					String name=rs.getString("name");
					int age=rs.getInt("age");
					String addr=rs.getString("addr");
					String tel = rs.getString("tel");
					str += name+"\t"+age+"\t"+addr+"\t"+tel +"\n";
				}while(rs.next());
			}else {
				str="검색된 이름이 없습니다.";
			}
			ta_find_content.setText(str);
	        rs.close();
	        ps.close();
	        conn.close();
	        
		} catch (ClassNotFoundException e1) {
			e1.printStackTrace();
		} catch (SQLException e1) {
			e1.printStackTrace();
		}
		}else if(obj ==mi_tel_del) {
			this.remove(p_main);
			makeDelView();
			this.add(p_main);
			this.validate();
		}else if(obj==bt_del_result) {
			try {
	        	 Class.forName("oracle.jdbc.driver.OracleDriver");
	             String url = "jdbc:oracle:thin:@localhost:1521:xe";
	             String user="scott";
	     		 String pwd="1234";
	             Connection conn = DriverManager.getConnection(url, user, pwd);
	             
	             int idx=Integer.parseInt(tf_del_idx.getText());
	             String sql="delete from student where idx=?";
	             PreparedStatement ps = conn.prepareStatement(sql);
	             ps.setInt(1, idx);
	             int count=ps.executeUpdate();
	             ps.close();
	             conn.close();
	             lb_del_msg.setText("메세지:"+count+"개의 정보를 삭제하였습니다.");
	             
			} catch (ClassNotFoundException e1) {
				e1.printStackTrace();
			} catch (SQLException e1) {
				e1.printStackTrace();
			}     
		}
	}
	
	@Override
	public Insets getInsets() {
		return new Insets(50, 20, 20, 20);
	}

	public static void main(String[] args) {
		
		TelephoneBook tb =new TelephoneBook();
		tb.setSize(400, 300);
		tb.setVisible(true);

	}

}
