package menus;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.mysql.cj.xdevapi.PreparableStatement;

//Dao	: Data Access Object
//CRUD  작업 : Create(Insert)	 , Read(Select), Update(Update), Delete(Delete)
public class MenusDao {
	// 데이터 추가
	public	void	addMenu(String menu_id, String	menu_name,	int menu_seq )	{
		
		DBConn				db			  =		new	DBConn();	
		Connection			conn		  =		db.getConnection();
		String				sql			  =		"";
		sql								 +=		"INSERT	INTO	MENUS	VALUES(?, ?, ?)";
		PreparedStatement	pstmt 		  =		conn.prepareStatement( sql );
		
		rs								  =		pstmt.executeQuery();
		
		
		MenuDto				menuDto		  =		new	MenuDto();
		menuDto.setMenu_id(menu_id);
		menuDto.setMenu_name(menu_name);
		menuDto.setMenu_seq(0);
		
		
		menuDto[] menuList				  =		new	MenuDto{};
		
		
		// INSERT INTO MENUS VALVES('MENU01', 'HTML',		1);
	}
	// 데이저 조회(목록)
	public	void	getMenuList()	{
		DBConn	db	=	new		DBConn();
		Connection	Conn	=	db.getConnection();
		String		sql		=	"";
		sql			+=	"SELECT * FROM	MENUS";
		PreparableStatement	pstmt	=	null;
		try {
			if(pstmt != null) pstmt.close(); 
			if(conn != null) conn.close(); 
		}catch(SQLException e) {
			e.printStackTrace();
		}
		
	}
	// 데이터 조회(메뉴한게)
	public void	getMenu(String	menu_id) {
		DBConn	db	=	new	DBConn();
		Connection	conn	=	db.getConnection();
		String		sql		=	"";
		sql		+=	"SELECT MENU_ID, MENU_NAME, MENU_SEQ FROM MENUS"
		sql		+=	"WHERE MENU_ID = ?"
		PreparedStatement	pstmt	=	conn.prepareStatement( sql );
		ResultSet			rs		=	null;
		
		MenuDTo				menu	=	null;
		
		rs		=	pstmt.executeQuery();
		if(rs.next())	{
			String	menu_is	= rs.getString("menu_id");
			String	menu_name	=	rs.getString("menu_named")
			String	menu_id		=	
		}else {|}
		try {}
	    pstmt.setString(1, menu_id );
		
		pstmt.close();
	}
	
	// 데이터 수정
	
	// 데이터 삭제
}
