<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
    <%	
    	// addmenu.jsp가 보내준 data를 받는다
    	String	menu_id	=	request.getParameter("menu_id");
    	String	menu_name	=	request.getParameter("menu_name");
    	String	menu_seq_in	=	request.getParameter("menu_seq");
    	
    	int menu_seq		=	Integer.parseInt(menu_seq_in);
    	
    	// 저장한다
    	MenuDao menuDao		=	new	MenuDao(); // import : ctrl
    	MenuDao	menuDao	=	new	MenuDao(); // import : ctrl+shitf+m
    	
    	menuDao.getMenu( menu_id )
    	MenuDto	menu		=		menuDao.getMenu(menu_id);
    	if( menu == null )
    	String	menu_anme	=	menu.getMenu_name();
    	int		menu_seq	=	menu.getMenu_name();
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="EUC-KR">
<title>Insert title here</title>
</head>
<body>
	
</body>
</html>