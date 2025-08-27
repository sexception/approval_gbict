<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>전달</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<script type="text/javascript">
	/* ********************************************************
	 * 트리 초기화
	 ******************************************************** */
	$(function() {
		var url = '<c:url value="/sppartners/org/popup.do"/>';
		jQuery.post(url, '', function(data) {
			var treeList = data.treeList;
			$.each(treeList, function(i, value) {
				if (value.id == 'root') {
					value.parent = '#';
				} else if (value.parent == '') {
					value.parent = '#';
				}
			});
			jQuery('#jstree').jstree({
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
			      "keep_selected_style" : false,
			      'data' : treeList
			    },
				plugins : [ 'types',"checkbox"]
			}).on("select_node.jstree", function(event, data) {
				// node가 select될때 처리될 event를 적어줍니다.
			}).on('ready.jstree', function(e, data) {
				// 로딩이 끝났을때 처리될 event
				/* var agentId = jQuery('input[name="agentId"]').val();
				if( agentId != "" ) {
					$('#jstree').jstree('select_node', agentId);
				} */
			});
			$('#jstree').on('loaded.jstree', function() {
				$('#jstree').jstree(true).open_all();
			});
		});
	});
	/* ********************************************************
	 * 공유 저장 처리
	 ******************************************************** */
	 function fncApprovalShareRegist() {
		var frm = jQuery('form[name="cnsulCnrs"]');
		var $tree = jQuery('#jstree').jstree(true);
		var selectedId = $tree.get_selected();
		
		if( selectedId.length == 0 ) {
			alert("공유 할 사용자를 선택 해주세요.");
			return false;
		}
		for (var i = 0; i < selectedId.length; i++) {
			if ($tree.get_type(selectedId[i]) == 'user' || $tree.get_type(selectedId[i]) == 'user_') {
				var dom = '<input type="hidden" name="cnsulCnrsList.dlvrrId" value="' + selectedId[i] + '" />'
				frm.append(dom);
			}
		}
		
		frm.find('input[name="cnsulCnrsList.dlvrrId"]').each(function(i){
			fncRename(this, i);
		});
		var url = frm.attr('action');
		var params = frm.serialize();
		jQuery.post(url, params, function(data) {
			// window.open 함수 시
// 			window.opener.location.reload(true);
// 			alert("공유 되었습니다.");
// 			self.close();
			
			window.returnValue = data;
			window.close();
		});
	}
	/* ********************************************************
	* object의 name 속성을 재정의한다.(배열로 만들기 위함)
	 ******************************************************** */
	function fncRename(obj, i) {
		var names = jQuery(obj).attr('name').split('.');
		var rname = names[0] + '[' + i + '].' + names[1];
		jQuery(obj).attr('name', rname);
	}
</script>
</head>

<body>
<form name="cnsulCnrs" action="<c:url value='/efd/CnsulCnrsRegist.do'/>" method="post">
	<input type="hidden" name="cnsulId" value="${param.cnsulId }" />
</form>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>전달
		</h3>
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
					<td><div class="jstreePopup ">
							<div id="jstree" style="height: 350px; width: 285px;">
								<ul data-jstree='{"opened":true,"selected":true}'></ul>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="alignR"><button type="button" class="btn" onClick="fncApprovalShareRegist();">전달</button></td>
				</tr>
			</tbody>
		</table>
	</div>
</body>
</html>