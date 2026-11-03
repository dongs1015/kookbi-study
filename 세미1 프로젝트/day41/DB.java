package movie;
import java.sql.*;

public class DB {
	    public static final String DRIVER = "oracle.jdbc.driver.OracleDriver";
	    public static final String URL = "jdbc:oracle:thin:@localhost:1521:xe";
	    public static final String USER = "scott";
	    public static final String PASSWORD ="1234";

	    private static Connection conn;

	    public static Connection get() {
	        try {
	            if(conn == null || conn.isClosed()) {
	                Class.forName(DRIVER);
	                conn = DriverManager.getConnection(URL, USER, PASSWORD);
	            }
	        }catch(ClassNotFoundException e) {
	            e.printStackTrace();
	        }catch(SQLException e) {
	            System.out.println("DB연결 실패");
	            e.printStackTrace();
	        }
	        return conn;
	    }
	}
