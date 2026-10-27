package jdbcTest2;

import java.sql.*;
import java.awt.*;
import java.awt.event.*;
import java.util.*;

public class PhoneNumber extends Frame implements ActionListener{
	
	// 공용
	MenuBar mb;
	Menu m_menu;
	MenuItem mi_add, mi_find, mi_del, mi_list, mi_exit;
	Panel p_main;
	Connection conn;
	
	//등록 관련
	Label lb_insert_title,lb_insert_name , lb_insert_age,
	lb_insert_addr,lb_insert_num,lb_insert_msg;
	TextField tf_insert_name, tf_insert_age, tf_insert_addr, tf_insert_num;
	Button bt_insert1;
	Panel p_insert1, p_insert2;
	
	//검색 관련
	Label lb_select_title,lb_select_name;
	TextField tf_select1;
	TextArea ta_select1;
	Button bt_select1;
	Panel p_select1,p_select2;
	
	//삭제 관련
	Label lb_delete_title, lb_delete_index;
	TextField tf_delete1, tf_delete2;
	Button bt_delete1;
	Panel p_delete1, p_delete2;
	
	//현황 보기
	Label lb_selectAll_title;
	TextArea ta_selectAll1;
	
	public PhoneNumber() {
		
		super("==전화번호부프로그램==");
		
		mb= new MenuBar();
		this.setMenuBar(mb);
		m_menu=new Menu("메뉴");
		mb.add(m_menu);
		
		mi_add = new MenuItem("전화번호 등록");
		mi_find = new MenuItem("전화번호 검색");
		mi_del = new MenuItem("전화번호 삭제");
		mi_list = new MenuItem("전화번호 모두보기");
		mi_exit = new MenuItem("종료");
		
		m_menu.add(mi_add);
		m_menu.add(mi_find);
		m_menu.add(mi_del);
		m_menu.add(mi_list);
		m_menu.addSeparator();
		m_menu.add(mi_exit);
		
		p_main = new Panel(new BorderLayout());  
	    this.add(p_main);
		
		mi_add.addActionListener(this);
		mi_find.addActionListener(this);
		mi_del.addActionListener(this);
		mi_list.addActionListener(this);
		mi_exit.addActionListener(this);
		
	}
	
	public void insertPhone() {
		
		p_main= new Panel(new BorderLayout());
		//상단
		lb_insert_title = new Label("전화번호 등록", Label.CENTER);
		p_main.add(lb_insert_title, "North");
		
		//중단
		Panel p_insert1=new Panel(new GridLayout(4,4,10,10));
		p_main.add(p_insert1, "Center"); 
		
		lb_insert_name = new Label ("이름"); // 만들고
		lb_insert_age = new Label ("나이");
		lb_insert_addr = new Label ("주소");
		lb_insert_num = new Label ("번호");
		tf_insert_name = new TextField();
		tf_insert_age = new TextField();
		tf_insert_addr = new TextField();
		tf_insert_num = new TextField();
		
		p_insert1.add(lb_insert_name);  // 자리에 넣기
		p_insert1.add(tf_insert_name);
		p_insert1.add(lb_insert_age);
		p_insert1.add(tf_insert_age);
		p_insert1.add(lb_insert_addr);
		p_insert1.add(tf_insert_addr);
		p_insert1.add(lb_insert_num);
		p_insert1.add(tf_insert_num);
		
		//하단
		p_insert2 = new Panel(new BorderLayout(10,10));
		p_main.add(p_insert2, "South");
		lb_insert_msg = new Label("메세지:", Label.LEFT);
		bt_insert1 = new Button("등록");
		p_insert2.add(lb_insert_msg);
		p_insert2.add(bt_insert1, "East");
		
		bt_insert1.addActionListener(this);
	}
	
	public void selectPhone() {
		p_main = new Panel(new BorderLayout());
		//상단
		lb_select_title=new Label("전화번호 등록", Label.CENTER);
		p_main.add(lb_select_title, "North");
		//중단
		p_select1 = new Panel(new BorderLayout(10, 10));
		p_select2 = new Panel(new BorderLayout(10, 10));
		p_main.add(p_select1,"Center");
		p_select1.add(p_select2,"North");
		
		lb_select_name = new Label("이름", Label.LEFT);
		tf_select1 = new TextField();
		bt_select1 = new Button("검색");
		
		p_select2.add(lb_select_name, "West");
		p_select2.add(tf_select1, "Center");
		p_select2.add(bt_select1, "East");
		
		//하단
		ta_select1 = new TextArea();
		ta_select1.setEditable(false);
		p_select1.add(ta_select1, "Center");
		
		bt_select1.addActionListener(this);
	}
	
	public void deletePhone() {
		p_main = new Panel(new BorderLayout());
		//상단
		lb_delete_title = new Label("전화번호 삭제", Label.CENTER);
		p_main.add(lb_delete_title, "North");
		
		//중단
		p_delete1 = new Panel(new BorderLayout());
		p_delete2 = new Panel(new BorderLayout(10, 10));
		p_main.add(p_delete1, "Center");
		p_delete1.add(p_delete2, "North");
		
		lb_delete_index = new Label("전번인덱스:", Label.LEFT );
		tf_delete1 = new TextField();
		bt_delete1 = new Button("삭제");
		
		p_delete2.add(lb_delete_index, "West");
		p_delete2.add(tf_delete1, "Center");
		p_delete2.add(bt_delete1, "East");
		
		//하단
		tf_delete2 = new TextField();
		p_delete1.add(tf_delete2, "South");

		bt_delete1.addActionListener(this);
	}
	
	public void selectAllPhone() {
		p_main= new Panel(new BorderLayout(10,10));
		
		lb_selectAll_title=new Label("전화번호 모두보기", Label.CENTER);
		p_main.add(lb_selectAll_title, "North");
		
		ta_selectAll1 = new TextArea();
		p_main.add(ta_selectAll1, "Center");		
	}
	
	@Override
	public Insets getInsets() {
		return new Insets(55,20,20,20);
	}
	
	@Override
	public void actionPerformed(ActionEvent e) {

		Object obj = e.getSource();
		
		if(obj==mi_add) {
			this.remove(p_main);   
			insertPhone();
			this.add(p_main);
			this.validate();
		}else if(obj==mi_find) {
			this.remove(p_main);   
			selectPhone();
			this.add(p_main);
			this.validate();
		}else if(obj==mi_del) {
			this.remove(p_main);   
			deletePhone();
			this.add(p_main);
			this.validate();
		}else if(obj==mi_list) {
			this.remove(p_main);   
			selectAllPhone();
			selectAllDB();
			this.add(p_main);
			this.validate();
		}else if(obj==mi_exit) {
			System.exit(0);
		}else if(obj==bt_insert1) {
			insertDB();
		}else if(obj==bt_select1) {
			selectDB();
		}else if(obj==bt_delete1) {
			deleteDB();
		}
		
	}

    public void insertDB() {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            String url = "jdbc:oracle:thin:@localhost:1521:xe";
            String user="scott";
    		String pwd="1234";
            conn = DriverManager.getConnection(url, user, pwd);
            
            
            String name = tf_insert_name.getText();
            int age = Integer.parseInt(tf_insert_age.getText());
            String addr = tf_insert_addr.getText();
            String num = tf_insert_num.getText();
            
            String sql = "insert into student values(student_idx.nextval,?,?,?,?)";
            PreparedStatement ps=conn.prepareStatement(sql);
            
            ps.setString(1, name);
            ps.setInt(2, age);
            ps.setString(3, addr);
            ps.setString(4, num);
            
            ps.executeUpdate();
            
            lb_insert_msg.setText("등록되었습니다.");
            
            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            lb_insert_msg.setText("메세지: 등록실패하였습니다.");
        }
       
    }

    public void selectDB() {
        try {
        		
        	 Class.forName("oracle.jdbc.driver.OracleDriver");
             String url = "jdbc:oracle:thin:@localhost:1521:xe";
             String user="scott";
     		 String pwd="1234";
             conn = DriverManager.getConnection(url, user, pwd);
             
             String name = tf_select1.getText();
             
             String sql = "select * from student";
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery();
             
             while(rs.next()) {
            	
            	String na=rs.getString("name");
     			int age = rs.getInt("age");
     			String addr=rs.getString("addr");
     			String tel = rs.getString("tel");
     		
     			if(na.equals(name)) {
     				ta_select1.setText(name + "\t"+age+"\t"+addr+"\t"+tel);
     			}
     			ps.close();
                conn.close();
             }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void deleteDB() {
        try {
        	 Class.forName("oracle.jdbc.driver.OracleDriver");
             String url = "jdbc:oracle:thin:@localhost:1521:xe";
             String user="scott";
     		 String pwd="1234";
             conn = DriverManager.getConnection(url, user, pwd);
            
             int idx = Integer.parseInt(tf_delete1.getText());
             
             String sql = "delete from student where Idx = ?";
             PreparedStatement ps = conn.prepareStatement(sql);
             ps.setInt(1, idx);
             int count = ps.executeUpdate();
             if(count > 0) {
            	    tf_delete2.setText("메세지:삭제완료!");
            	} else {
            	    tf_delete2.setText("메세지:해당 번호가 없습니다.");
            	}
             ps.close();
             conn.close();
             
        } catch (Exception e) {
        	 tf_delete2.setText("메세지:삭제실패하였습니다.");
            e.printStackTrace();
        }
    }
    
    public void selectAllDB() {
    	try {
       	 Class.forName("oracle.jdbc.driver.OracleDriver");
            String url = "jdbc:oracle:thin:@localhost:1521:xe";
            String user="scott";
    		String pwd="1234";
            conn = DriverManager.getConnection(url, user, pwd);
            
            String sql = "select * from student";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            String result = "";
            
            while(rs.next()) {
    			
    			String na=rs.getString("name");
    			int age = rs.getInt("age");
    			String addr=rs.getString("addr");
    			String tel = rs.getString("tel");
    			
    			result += na + "\t"+age+"\t"+addr+"\t"+tel +"\n";
            }
            ta_selectAll1.setText(result);
            ps.close();
            conn.close();
       } catch (Exception e) {
           e.printStackTrace();
       }
   
    }
    
 	public static void main(String[] args) throws Exception{

		PhoneNumber pn = new PhoneNumber();
		pn.setSize(400, 300);
		pn.setVisible(true);
		
	}

}
