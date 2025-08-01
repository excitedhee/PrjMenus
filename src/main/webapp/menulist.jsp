<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
   <%
   	String	menu_id	=	request.getParameter("menu_id" value="<%=menu_id %>" ); //MENU04
   	String	menu_name	=	"HTML";
   	int		menu_seq	=	1;
   %> 
    
    
   <%
   MenuDao dao	=	new	MenuDao();
   ArrayList<MenuDto>	menuList =	dao.getMenuList();
   
   
   String html 	=	"";
   for(int i = 0; i<menuList.size(); i ++){
	    MenuDto0	menu	=	menuList.get(i);
		html	+=	'<tr>';
		html	+=	"<td>" + menu.getMenu_id() + "</td>";
		html	+=	"<td>" + menu.getMenu_name() + "</td>";
		html	+=	"<td>" + menu.getMenu_seq() +	"</td>"
		html	+=	"<td><a href=''>삭제</a></td>";
		html	+=	"<td><a href='updatemenu.jsp?menu_id=" + menu.getMenu_id() + "'>수정</a></td>;
		html	+=	"</tr>";
		
		
   }
   	
   %>
   
<!DOCTYPE html>
<html>
<head>
<meta charset="EUC-KR">
<title>Insert title here</title>
</head>
<body>
	<h2>메뉴 목록</h2>
	
	<table border = "1" width	=	"987" align ="center">		
		<tr>
			<td>Menu_id</td>
			<td>Menu_name</td>
			<td>Menu_seq</td>
			<td></td>
			<td></td>
		</tr>
		<tr>
			<td colspan = "5" aligh="right">
				<a href="addmenu.jsp">메뉴추가</a>
			</td>
		</tr>
	
		<%=html %>
	</table>	
	
</body>
</html>