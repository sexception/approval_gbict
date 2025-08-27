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
<title>부서이동 내역</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
</head>
<body>
	<div style="overflow: auto; height:270px;">
		<div id="render"></div>
	</div>
<%@ include file="/html/egovframework/com/sppartners/adb/template_adbDeptMvmn.html"%>
<script type="text/javascript">
(function() {
	var $render = $('#render');
	var esntlId = '${adbDeptMvmn.esntlId}';
	$.post("<c:url value='/sppartners/adb/selectAdbDeptMvmn.do'/>", 'esntlId='+esntlId, function(data) {
		$render.html($.templates("#adbDeptMvmnListTmpl").render(data));
	});

	$render.on('click', '.cancel', function(data) {
		window.close();
	});
})();
</script>
</body>
</html>