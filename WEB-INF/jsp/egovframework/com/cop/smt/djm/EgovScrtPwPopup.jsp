<%--
  Class Name : EgovDeptListPopup.jsp
  Description : 부서 목록 조회
  Modification Information
 
      수정일         수정자                   수정내용
    -------    --------    ---------------------------
     2010.07.06    장철호          최초 생성
 
    author   : 공통서비스 개발팀 장철호
    since    : 2010.07.06
   
--%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>비밀번호 입력</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
function goList() {
	var scrtPw = $('input[type=password]').val();
	if (scrtPw == null || scrtPw == '') {
		alert('비밀번호를 입력하여 주십시오.');
		return false;
	}
	var param = 'scrtPw=' + scrtPw;
	param += '&deptJobId=' + '${deptJobVO.deptJobId}';
	$.post('<c:url value="/cop/smt/djm/selectScrtPw.do"/>', param, function(data) {
		if (data.result == 'success') {
// 			opener.fn_egov_inqire_deptjob('${deptJobVO.deptJobId}');
// 			window.close();
			var agent = navigator.userAgent.toLowerCase();
			if (agent.indexOf("chrome") != -1) {
				opener.fn_egov_inqire_deptjob('${deptJobVO.deptJobId}');
				window.close();
			}
			else{
				dialogArguments.fn_egov_inqire_deptjob('${deptJobVO.deptJobId}');
				window.close();
			}
		} else {
			alert('비밀번호가 틀렸습니다.');
		}
	});
}
</script>
</head>

<body>
<div class="popupwrap">
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>비밀번호 입력</h3>
	<div class="space20"></div>
	<table class="tableview">
		<colgroup>
			<col class="widthauto">
		</colgroup>
		<thead>
		<tr>
			<th>비밀번호입력</th>
		</tr>
		</thead>
		<tbody>
		<tr>
			<td><input type="password" class="width100p inputText"></td>
		</tr>
		<tr>
			<td class="alignR"><button type="button" class="btn" onClick="goList()">확인</button></td>
		</tr>
		</tbody>
	</table>
</div>
</body>
</html>