<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>비밀번호 변경</title>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
</head>
<body>

<div class="popupwrap">
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>비밀번호 변경</h3>
	<div class="space20"></div>

	<table class="tableview">
		<colgroup>
			<col class="width130">
			<col class="widthauto">
		</colgroup>
		<tr>
			<th>새 비밀번호</th>
			<td><input type="password" class="inputText width200" name="password" /></td>
		</tr>
		<tr>
			<th>새 비밀번호 확인</th>
			<td><input type="password" class="inputText width200" name="passwordCnfirm" /></td>
		</tr>
		<tr>
			<td class="alignC" colspan="2"><button type="button" class="btn change">변경</button></td>
		</tr>
	</table>
</div>

<script type="text/javascript">
(function() {
	$('.change').click(function() {
		var password = $('[name=password]').val();
		var passwordCnfirm = $('[name=passwordCnfirm]').val();
		if (password != passwordCnfirm) {
			alert('패스워드가 일치하지 않습니다.');
			return false;
		}

		var param = 'password=' + password;
		param += '&esntlId=' + '${user.esntlId}'
		param += '&emplyrId=' + '${user.emplyrId}'
		$.post("<c:url value='/sppartners/org/user/updatePassword.do'/>", param, function(data) {
			if (data.success == false) {
				alert('패스워드 변경에 실패하였습니다.');
			} else {
				alert('패스워드를 변경하였습니다.');
				self.close();
			}
		});
	});
})();
</script>
</body>
</html>