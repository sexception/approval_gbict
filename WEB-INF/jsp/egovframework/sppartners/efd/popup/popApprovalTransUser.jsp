<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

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
<title>이관</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<script type="text/javascript">
	/* ********************************************************
	 * 트리 초기화
	 ******************************************************** */
	 $(function() {
			var url = "<c:url value='/sppartners/adb/selectAdbTreeListString.do'/>";
			var param = 'treeId=INTERNAL';
			jQuery.post(url, param, function(data) {
				jQuery('#jstree ul').append(data);
				jQuery('#jstree').jstree({
					core : {
						check_callback : true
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
					plugins : [ 'types' ]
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
	 * 이관 저장 처리
	 ******************************************************** */
	function fncApprovalTransUserRegist() {
		var frm = jQuery('form[name="cnsulVO"]');
		var $tree = jQuery('#jstree').jstree(true);
		var selectedId = $tree.get_selected();
		var nodeType = $tree.get_type(selectedId);
		
		if( selectedId.length == 0 ) {
			alert("이관 할 사용자를 선택 해주세요.");
			return false;
		}
		
		if ( nodeType == 'user' || nodeType == 'user_' ) {
			frm.find('input[name="applcntId"]').val(selectedId);
		} else {
			alert("대상을 먼저 선택해 주세요.");
		}
		
		var url = frm.attr('action');
		var params = frm.serialize();
		jQuery.post(url, params, function(data) {
			window.opener.location.href = "<c:url value='/efd/draft/DraftingList.do?cnsulSttus=04'/>";
			alert("이관 되었습니다.");
			self.close();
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
	<form name="cnsulVO" action="<c:url value='/efd/TransUser.do'/>" method="post">
		<input type="hidden" name="cnsulId" value="${param.cnsulId }" />
		<%-- <input type="hidden" name="transusrId" value="${param.transusrId }" /> 사용하지 않음 applcntId가 변경 --%>
		<input type="hidden" name="applcntId" />
	</form>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>이관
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
							<div id="jstree" style="height: 300px; width: 285px;">
								<ul data-jstree='{"opened":true,"selected":true}'></ul>
							</div>
						</div></td>
				</tr>
				<tr>
					<th>이관 시 해당문서를 열람할 수 없습니다.<br> 그래도 이관하시겠습니까?</th>
				</tr>
				<tr>
					<td class="alignR"><button type="button" class="btn" onClick="fncApprovalTransUserRegist();">이관하기</button></td>
				</tr>
			</tbody>
		</table>
	</div>
</body>
</html>