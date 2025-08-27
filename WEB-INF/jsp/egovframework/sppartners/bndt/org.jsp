<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
	<base target="_self"/>
	<title>외근 대상자 등록</title>

	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">

	<link href="<c:url value='/js/jstree/themes/default/style.css'/>" rel="stylesheet" type="text/css">
	<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jstree/jstree.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
</head>
<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>당직 대상자 선택</h3>
	</div>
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
					<div id="jstree" class="space20" style="width:300px; height:300px; margin:10px;">
						<ul data-jstree='{"opened":true,"selected":true}'></ul>
					</div>
				</td>
			</tr>
		</tbody>
		<tfoot>
			<tr>
				<td align="right">
					<button type="button" class="btn save">저장</button>
				</td>
			</tr>
		</tfoot>
	</table>

<script>
$(document).ready(function() {
	/* 조직도 트리 생성 */
	var url = '<c:url value="/sppartners/org/popup.do"/>';
	$.post(url, '', function(data) {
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
				'user_' : {
					icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"
				},
				'user' : {
					icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"
				},
				'dept' : {
					icon : 'jstree-default-small jstree-folder'
				},
				'default' : {
					icon : 'jstree-default-small jstree-folder'
				}
			},
			"checkbox" : {
				"keep_selected_style" : false
			},
			plugins : [ 'types']
		});
		$('#jstree').on('loaded.jstree', function() {
			$('#jstree').jstree(true).open_all();
		});
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		var $tree = $('#jstree').jstree(true);
		var id = $tree.get_selected();
		var name = $tree.get_text (id);

		 var agent = navigator.userAgent.toLowerCase();
		if (agent.indexOf("chrome") != -1) {
			$('[name=dtycmmndUserId]', opener.document).val(id);
			$('[name=dtycmmndUserNm]', opener.document).val(name);
		} else {
			$('[name=dtycmmndUserId]', dialogArguments.document).val(id);
			$('[name=dtycmmndUserNm]', dialogArguments.document).val(name);
		}
		window.close();
	});
});
</script>
</body>
</html>