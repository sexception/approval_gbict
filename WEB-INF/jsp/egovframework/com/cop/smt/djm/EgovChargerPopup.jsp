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
<base target="_self"/>
<title>업무담당자 선택</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link href="<c:url value='/js/jstree/themes/default/style.css'/>" rel="stylesheet" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>

<style type="text/css">
#jstree {width:300px; height: 300px; margin: 10px;}
</style>
</head>
<body>
<div class="popupwrap">
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>업무담당자 선택</h3>
	<div class="space20"></div>

	<table class="tableview">
		<colgroup>
			<col class="width100p">
		</colgroup>
		<tbody>
			<tr>
				<th>조직도</th>
			</tr>
			<tr>
				<td>
					<div class="jstreePopup " style="height:300px;">
						<!-- <div id="render"  class="space20"></div> -->
						<div id="jstree"></div>
					<div class="clear"></div>
					</div>
				</td>
			</tr>
		</tbody>
		<tfoot>
			<tr>
				<td align="right"><button type="button" class="btn save">저장</button></td>
			</tr>
		</tfoot>
	</table>
</div>
<%-- <%@ include file="/html/egovframework/com/sppartners/adb/template_jstree.html" %> --%>
<script>
(function() {
	var url = '<c:url value="/sppartners/org/popup.do"/>';
	$.post(url, '', function(data) {
		//$('#render').html($.templates("#jstree").render({'jstree' : data}));
		var treeList = data.treeList;
		$.each(treeList, function(i, value) {
			if (value.id == 'root') {
				value.parent = '#';
			} else if (value.parent == '') {
				value.parent = '#';
			}
		});

		$('#jstree').jstree({
			core : {
				'check_callback' : true,
				'data' : treeList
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
		$('#jstree').on('loaded.jstree', function() {
			$('#jstree').jstree(true).open_all();
		});
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		var $tree = $('#jstree').jstree(true);
		var selectedIds = $tree.get_selected();
		var userIds = [];
		var userNms = [];
		$.each(selectedIds, function(n, nodeId) {
			var nodeType = $tree.get_type(nodeId);
			if ('user' == nodeType || 'user_' == nodeType) {
				userIds.push(nodeId);
				var parentNodeId = $tree.get_parent(nodeId);
				userNms.push($tree.get_text(nodeId) + '(' + $tree.get_text(parentNodeId) + ')' );
			}
		});
		var agent = navigator.userAgent.toLowerCase();
		if (agent.indexOf("chrome") != -1) {
			opener.document.deptJobVO.chargerId.value = userIds;
			opener.document.deptJobVO.chargerNm.value = userNms;
			window.close();
		} else {
			dialogArguments.document.deptJobVO.chargerId.value = userIds;
			dialogArguments.document.deptJobVO.chargerNm.value = userNms;
			window.close();
		}
	});
})();
</script>
</body>
</html>