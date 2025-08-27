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
	<title>당직 수행 등록</title>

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
		<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>당직 수행 등록</h3>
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
						<!-- <ul data-jstree='{"opened":true,"selected":true}'></ul> -->
					</div>
				</td>
			</tr>
		</tbody>
		<tfoot>
			<tr>
				<td align="right">
					당직자 : 
					<input type="hidden" name="excUserId" value="${bndt.dtycmmndUserId}">
					<input class="inputText width80 alignR" type="text" name="excUserNm" value="${bndt.dtycmmndUserNm}" readonly>
				</td>
			</tr>
			<tr>
				<td>
					비고 : 
					<input class="inputText width90p alignL" type="text" name="rm">
				</td>
			</tr>
			<tr>
				<td align="right">
					<button type="button" class="btn requst">요청</button>
				</td>
			</tr>
		</tfoot>
	</table>
<script>
var ctx = "${pageContext.request.contextPath}";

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

		/* 당직자 선택 */
		$('#jstree').on('select_node.jstree', function(e, data) {
			$('[name=excUserId]').val(data.node.id);
			$('[name=excUserNm]').val(data.node.text);
		});
	});

	/* 저장 버튼 클릭 */
	$('.requst').click(function() {
		var param = '';
		param += 'bndtId=' + '${bndt.bndtId}';
		param += '&excUserId=' + $('[name=excUserId]').val();
		param += '&rm=' + $('[name=rm]').val();
		$.post(ctx + '/sppartners/bndt/requst.do', param, function(data) {
			alert('요청하였습니다.');
			var agent = navigator.userAgent.toLowerCase();
			if (agent.indexOf("chrome") != -1) {
				opener.document.location.href = ctx + '/sppartners/bndt/list.do';
			} else {
				dialogArguments.document.location.href = ctx + '/sppartners/bndt/list.do';
			}
			window.close();
		});
	});
});
</script>
</body>
</html>