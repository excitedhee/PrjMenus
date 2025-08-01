<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%
	// addmenu.jsp가 보내준 data를 받는다
	String	menu_id			=  request.getParameter("menu_id");
	String	menu_name		=  request.getParameter("menu_name");
	String	menu_seq_in		=  request.getParameter("menu_seq");
	
	int		menu_seq		=  Integer.parseInt(menu_seq_in);
	
	//저장한다
	MenuDao		menuDao		=	new	MenuDao();	// import : ctrl+shift+m
	menuDao.addMenu(menu_id, menu_name, menu_seq);
	
	// 목록으로 돌아간다
	String		loc			=	"menulist.jsp";
	response.sendRediredct(loc); //페이지 이동
	//response.sendRedirect(loc);
	
%>
