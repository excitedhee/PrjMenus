<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="EUC-KR">
<title>Insert title here</title>
</head>
<body>
	<h2>메뉴 추가</h2>
	//SUBMIT은 데이터를 addactin 엑 전달
	<form action="addaction.jsp" method = "GET">
	//form은 html 양식이다 action은 url을 연결해준다 method에는 get과 POST가 있다 전자는 정보 조회 후자는 생성 및 변경
	<table>
		<tr>
			<td>메뉴 아이디</td>
			<td><input	type = "text" name ="" /><br></td>
		</tr>
		<tr>
			<td>메뉴 이름</td>
			<td><input	type = "text" name ="" /><br></td>
		</tr>
		<tr>
			<td>메뉴 순번</td>
			<td><input	type = "text" name ="" /><br></td>
		</tr>
		<tr>
			<td colspan="2">
				<input	type="submit" value="등록">
			</td>
		</tr>
		
	</table>
	
				
	</form>
</body>
</html>