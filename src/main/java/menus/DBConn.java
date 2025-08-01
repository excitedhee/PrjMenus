package menus;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConn {
	// 연결 문자열
	// 오라클 연결
	private		String  drive	=	"oracle.jdbc.OracleDriver";
	private		String	dburl	=	"jdbc:oracle:thin:@192.168.0.22:1521:xe";
	private		String	dbuid	=	"test";
	private		String	dbpwd	=	"1234";
	
	private		Connection	conn	=	null;
	
	public		Connection	getConnection() {
		try {String driver;
		Class.forName(driver);
		conn	=	DriverManager.getConnection(dburl, dbuid, dbpwd);	
		}catch(ClassNotFoundException e) {
			System.out.println("드라이버 설정을 확인하세요");
		}catch(SQLException e){
			System.out.println("db연결이 잘못되었습니다");
		}
		return conn;
		//preparestatement
	}
	함수를 부르면 제어가 해당 함수로 넘어가고, 함수 내부에서 일이 끝나면 return을 통해 값을 갖고 돌아와요. 마치 함수가 ‘완성된 결과’를 호출자에게 전달하는 거예요.” 
	reddit.com

	“return 없이 함수에서 어떤 값을 만들면, 그 값은 다른 곳에서 사용할 수 없고 함수 안에 갇혀있어요. return은 그 값을 밖으로 꺼내는 문이에요.
	
	// db 연결

}