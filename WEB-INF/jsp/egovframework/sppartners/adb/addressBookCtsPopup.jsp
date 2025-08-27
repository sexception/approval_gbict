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
<title>겸직</title>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">

<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
</head>
<body>
	<div id="render" class="popupwrap" style="overflow: auto; height: 570px;"></div>

<%@ include file="/html/egovframework/com/sppartners/adb/template_adbCts.html"%>
<script type="text/javascript">
(function() {
	var $render = $('#render');
	
	var esntlId = '${adbUser.esntlId}';

	selectAdbCtsList();

	$render.on('click', '.create', function(data) {
		var param = 'orgnztId=' + $('#orgntList').val();
		param += '&rspofcId=' + $('#rspofcList').val();
		param += '&esntlId=' + esntlId;
		$.post("<c:url value='/sppartners/adb/insertAdbCts.do'/>", param, function(data) {
			selectAdbCtsList();
// 			opener.location.reload();
		});
	});

	$render.on('click', '.delete', function(data) {
		var param = 'orgnztId=' + $(this).attr('orgnztId');
		param += '&rspofcId=' + $(this).attr('rspofcId');
		param += '&ctsEsntlId=' + $(this).attr('ctsEsntlId');
		param += '&esntlId=' + esntlId;
		$.post("<c:url value='/sppartners/adb/deleteAdbCts.do'/>", param, function(data) {
			selectAdbCtsList();
			//opener.location.reload();
		});
	});

	$render.on('click', '.cancel', function(data) {
		var agent = navigator.userAgent.toLowerCase();
		if (agent.indexOf("chrome") != -1) {
			opener.callbackReload();
			window.close();
		}
		else{
			dialogArguments.callbackReload();
			window.close();
		}
	});

	function selectAdbCtsList() {
		$.post("<c:url value='/sppartners/adb/selectAdbCtsList.do'/>", 'esntlId=' + esntlId, function(data) {
			$.post("<c:url value='/sppartners/adb/selectOrgnztInfo.do'/>", '', function(orgnztInfo) {
				data.orgntList = orgnztInfo.orgntList;
				data.rspofcList = orgnztInfo.rspofcList;
				$render.html($.templates("#adbCtsListTmpl").render(data));
			});
		});
	}
})();
</script>
</body>
</html>