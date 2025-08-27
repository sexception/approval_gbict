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
<title>사용자선택</title>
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
	 * 사용자선택 처리
	 ******************************************************** */
	function fncUserSelect() {
		var frm = jQuery('form[name="cnsulVO"]');
		var $tree = jQuery('#jstree').jstree(true);
		var selectedId = $tree.get_selected();
		var nodeType = $tree.get_type(selectedId);
		
		if( selectedId.length == 0 ) {
			alert("사용자를 선택 해주세요.");
			return false;
		}
		
		var url = "<c:url value='/sppartners/adb/selectAdbTree.do'/>";
		var param = 'treeId=INTERNAL&nodeType=' + nodeType + '&nodeId='
				+ selectedId;
		jQuery.post(url, param,	function(data) {
			//console.log(data);
			if (nodeType == "user" || nodeType == "user_") {
				/* var table = jQuery('#'+tableId).find('tbody');
				var dom = "<tr>"
						+ '<td><input type="checkbox" class="" />'
						+ '<input type="hidden" name="sanctnerLnList.sanctnTy" value="'+sanctnTy+'" />'
						+ '<input type="hidden" name="sanctnerLnList.sanctnerId" value="'+data.esntlId+'" />'
						+ '</td>'
						+ '<td><select class="width50 selectText">';
				for (var i = 1; i <= 5; i++) {
					dom += '<option>' + i + '</option>';
				}
				dom += '</select></td>' + '<td>' + data.userNm
						+ '</td>' + '<td>' + data.orgnztNm
						+ '</td>' + '<td>' + data.rspofcNm + '</td>' + '</tr>';
				jQuery(dom).appendTo(table); */
				var item = new Object();
				item.userNm = data.userNm;			// 사용자명
				item.orgnztNm = data.orgnztNm;		// 부서명
				item.rspofcNm = data.rspofcNm;		// 직책명
				item.esntlId = data.esntlId			// uniqId
				
				var json = JSON.stringify(item);	// Object 객체 Json으로 변환
				window.opener.showModalDialogCallback(json);
				self.close();
			} else {
				alert("대상을 먼저 선택해 주세요.");
			}
		});
		
		/* var array = new Array();
		var item = new Object();
		item.dbValue = code;		// 코드ID값 : DB저장용
		item.hwpValue = codeNm;		// 코드명값 : 한글 표시용
		array.push(item);
		
		var json = JSON.stringify(array);	// Object 객체 Json으로 변환
		parent.showModalDialogCallback(json);
		self.close(); */
		
	}
	jQuery(function() {
		window.dialogWidth = (document.body.scrollWidth + 50) + 'px';
		window.dialogHeight = (document.body.scrollHeight + 20) + 'px';
	});
</script>
</head>

<body>
	<form name="cnsulVO" action="<c:url value='/efd/TransUser.do'/>" method="post">
		<input type="hidden" name="cnsulId" value="${param.cnsulId }" />
		<input type="hidden" name="transusrId" value="${param.transusrId }" />
		<input type="hidden" name="applcntId" />
	</form>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>사용자선택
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
					<td class="alignR"><button type="button" class="btn" onClick="fncUserSelect();">선택</button></td>
				</tr>
			</tbody>
		</table>
	</div>
</body>
</html>