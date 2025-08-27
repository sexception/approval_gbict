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
<title>개인(명함) 공유</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link href="<c:url value='/js/jstree/themes/default/style.css'/>" rel="stylesheet" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
</head>
<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>주소록 공유</h3>
		<div class="space20"></div>
		<table class="tableview">
			<colgroup>
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>조직도</th>
				</tr>
				<tr>
					<td>공유할 대상을 지정해 주세요.</td>
				</tr>
				<tr>
					<td>
						<div class="jstreePopup">
							<div id="render" style="height:350px; width:285px;"></div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="alignC"><button type="button" class="btn cnrs">공유하기</button></td>
				</tr>
			</tbody>
		</table>
	</div>
<%@ include file="/html/egovframework/com/sppartners/adb/template_jstree.html" %>
<script type="text/javascript">
(function() {
	var url = "<c:url value='/sppartners/adb/selectAdbTreeListString.do'/>";
	var param = 'treeId=INTERNAL';
	$.post(url, param, function(data) {
		$('#render').html($.templates("#jstree").render({'jstree' : data}));
		$('#jstree').jstree({
			core : {
				check_callback: true
			},
			types : {
				'default' : {icon : 'jstree-default-small jstree-folder'},
				'user_' : {icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"},
				'dept' : {icon : 'jstree-default-small jstree-folder'},
				'user' : {icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"}
			},
			checkbox : {
				"keep_selected_style" : false
			},
			plugins : ['types', 'checkbox']
		});
	});
	// 확인 버튼 클릭
	$('.cnrs').on('click', function() {
		if (!confirm('공유하시겠습니까?')) {
			return false;
		}

		var $tree = $('#jstree').jstree(true);
		var selectedIds = $tree.get_selected();
		$.each(selectedIds, function(n, nodeId) {
			var nodeType = $tree.get_type(nodeId);
			if ('user' == nodeType) {
				var param = 'ncrdId=' + '${ncrdId}';
				param += '&ncrdTrgterId=' + nodeId;
				$.post("<c:url value='/sppartners/adb/cnrsAdbNcrd.do'/>", param, function(data) {
				});
			}
		});
		alert('공유 하였습니다.');
		/* if ('user' == nodeType) {
			var param = 'ncrdId=' + '${ncrdId}';
			param += '&ncrdTrgterId=' + selectedId;
			$.post("<c:url value='/sppartners/adb/cnrsAdbNcrd.do'/>", param, function(data) {
				alert('공유하였습니다.');
			});
		} else {
			alert('공유할 수 없습니다.');
		} */
	});
	// 취소 버튼 클릭
	$('.close').on('click', function() {
		window.close();
	});
})();
</script>
</body>
</html>