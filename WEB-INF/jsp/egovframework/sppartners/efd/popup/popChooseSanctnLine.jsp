<%-- 화면 상단 --%>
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
<base target="_self">
<title>결재선지정</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/style.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/context.js' /> "></script>
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<script type="text/javascript">
	var ctx = "${pageContext.request.contextPath}";
	/* ********************************************************
	 * 조직도 트리 초기화
	 ******************************************************** */
	//var select_data = "";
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
				/* "checkbox" : {
			      "keep_selected_style" : false
			    },
				plugins : [ 'types',"checkbox"] */
			}).on("select_node.jstree", function(event, data) {
			}).on('ready.jstree', function(e, data) {
				$('#jstree').jstree('select_node', '${param.uniqId}');
			});
			$('#jstree').on('loaded.jstree', function() {
				$('#jstree').jstree(true).open_all();
			});
		});
		fncEventSpprtr();
	});

	/* ********************************************************
	 * 협조체크 핸들러
	 ******************************************************** */
	function fncEventSpprtr() {
		jQuery('input[name="spprtr"]').click(function() {
			if( jQuery(this).is(':checked') ) {
				jQuery(this).closest('tr').find('input[name="sanctnerLnList.sanctnTy"]').val('SPPRTR');
			} else {
				jQuery(this).closest('tr').find('input[name="sanctnerLnList.sanctnTy"]').val('SANCTNER');
			}
		});
	}

	/* ********************************************************
	 * 저장 함수
	 ******************************************************** */
	function fncSave() {
		var tmpSan = jQuery('#sanctner').find('input[name="spprtr"]').not(':checked').length;
		var tmpSpp = jQuery('#sanctner').find('input[name="spprtr"]:checked').length;
		var z = "${param.deleteAt}";

		if( z == "Z" ) {
			if( tmpSan > 4 ) {
				alert('결재자는 4명까지 지정할 수 있습니다.');
				return false;
			}
		} else {
			if( tmpSan > 3 ) {
				alert('결재자는 3명까지 지정할 수 있습니다.');
				return false;
			}
		}

		if( tmpSpp > 7 ) {
			alert('협조자는 7명까지 지정할 수 있습니다.');
			return false;
		}

		if ((parseInt(tmpSan) + parseInt(tmpSpp)) <= 0) {
			alert('결재자가 1명 이상 선택하여 주십시오.');
			return false;
		}

		if (confirm("결재선을 저장하시겠습니까?")) {
			var frm = jQuery('form[name="frmSanctn"]');

			fncSetSanctnOrdr('sanctner');
			//fncSetSanctnOrdr('spprtr');
			fncSetSanctnOrdr('cc');
			fncSetSanctnOrdr('rcver');

			frm.find('input[name="bkmkAt"]').val('N');

			frm.find('input[name="sanctnerLnList.sanctnerId"]').each(function(i) {
				fncRename(this, i);
			});
			frm.find('input[name="sanctnerLnList.sanctnOrdr"]').each(function(i) {
				fncRename(this, i);
			});
			frm.find('input[name="sanctnerLnList.sanctnTy"]').each(function(i) {
				fncRename(this, i);
			});
			frm.find('input[name="sanctnerLnList.userNm"]').each(function(i) {
				fncRename(this, i);
			});

			var url = frm.attr('action');
			var params = frm.serialize();
			jQuery.post(url, params, function(data) {
				// window.open 함수 시
				//window.opener.fncPopChooseSanctnLineCallback(data);
				//self.close();

				window.returnValue = data;
				window.close();
			});
		}
	}

	/* ********************************************************
	 * 즐겨찾기 선택
	 ******************************************************** */
	function fncSelectBkmk(sanctnId) {
		jQuery.ajax({
			url : '<c:url value="/efd/SelectSanctnerLnList.do"/>',
			data : {
				sanctnId : sanctnId
			},
			type : 'post',
			dataType : 'json'
		}).done(function(data) {
			// 기존 결재자 삭제
			fncInit();

			for (var i = 0; i < data.length; i++) {
				var ordr = data[i].sanctnOrdr.split('_')[1];
				var dom = "<tr>"
						+ '<td><input type="checkbox" name="chk" class="" />'
						+ '<input type="hidden" name="sanctnerLnList.sanctnTy" value="'+data[i].sanctnTy+'" />'
						+ '<input type="hidden" name="order" value="'+ordr+'" />'
						+ '<input type="hidden" name="sanctnerLnList.sanctnerId" value="'+data[i].sanctnerId+'" />'
						+ '<input type="hidden" name="sanctnerLnList.userNm" value="'+data[i].loginVO.name+'" />'
						+ '</td>'
						+ '<td>' + data[i].loginVO.name + '</td>'
						+ '<td>' + data[i].loginVO.orgnztNm + '</td>'
						+ '<td>' + data[i].loginVO.rspofcNm	+ '</td>'
						+ '<td>' + data[i].loginVO.ofcpsNm	+ '</td>';

				if (data[i].sanctnTy == "SANCTNER" || data[i].sanctnTy == "SPPRTR") {
					if( data[i].sanctnTy == "SPPRTR" ) {
						dom += '<td>' + '<input type="checkbox" name="spprtr" checked/>' + '</td>';
					} else {
						dom += '<td>' + '<input type="checkbox" name="spprtr" />' + '</td>';
					}
					dom += '</tr>'
					jQuery('#sanctner tbody').append(dom);
				}
				if (data[i].sanctnTy == "CC") {
					dom += '</tr>'
					jQuery('#cc tbody').append(dom);
				}
				if (data[i].sanctnTy == "RCVER") {
					dom += '</tr>'
					jQuery('#rcver tbody').append(dom);
				}
			}

			fncEventSpprtr();
		}).fail(function(obj, status, errorMsg) {
			alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
		});
	}

	/* ********************************************************
	 * 즐겨찾기 삭제
	 ******************************************************** */
	function fncDeleteBkmk(obj, sanctnId) {
		jQuery.ajax({
			url : '<c:url value="/efd/SanctnDelete.do"/>',
			data : {
				sanctnId : sanctnId,
				deleteAt : 'Y'
			},
			type : 'post',
			dataType : 'text'
		}).done(function(data) {
			jQuery(obj).closest('tr').remove();
			alert('삭제되었습니다.');
		}).fail(function(obj, status, errorMsg) {
			alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
		});
	}

	/* ********************************************************
	 * 저장 전 결재순서 셋팅
	 ******************************************************** */
	function fncSetSanctnOrdr(tbl) {
		// 기존 객체 삭제
		jQuery('#' + tbl).find('input[name="sanctnerLnList.sanctnOrdr"]').remove();

		for (var i = 1; i <= 100; i++) {
			var ordr = 1;
			jQuery('#' + tbl).find('input[name="order"]').each(function() {
				var vOrder = jQuery(this).val();
				if (vOrder == i) {
					var dom = '<input type="hidden" name="sanctnerLnList.sanctnOrdr" value="'+ordr+'_'+vOrder+'" />';
					jQuery(this).closest('tr').append(dom);
					ordr++;
				}
			});
		}
	}
	/* ********************************************************
	 * 즐겨찾기 저장
	 ******************************************************** */
	function fncSaveBkmk() {
		var tmpSan = jQuery('#sanctner').find('input[name="spprtr"]').not(':checked').length;
		var tmpSpp = jQuery('#sanctner').find('input[name="spprtr"]:checked').length;

		if( tmpSan > 3 ) {
			alert('결재자는 3명까지 지정할 수 있습니다.');
			return false;
		}
		if( tmpSpp > 7 ) {
			alert('협조자는 7명까지 지정할 수 있습니다.');
			return false;
		}

		var frm = jQuery('form[name="frmSanctn"]');
		var bkmkSj = jQuery('#bkmkSj').val();
		if (bkmkSj == "") {
			alert('즐겨찾기명을 입력 해 주세요.');
			jQuery('#bkmkSj').focus();
		} else {
			if (confirm("현재의 결재선이 즐겨찾기로 저장됩니다.\n 저장하시겠습니까?")) {
				fncSetSanctnOrdr('sanctner');
				fncSetSanctnOrdr('cc');
				fncSetSanctnOrdr('rcver');

				frm.find('input[name="bkmkSj"]').val(bkmkSj);
				frm.find('input[name="bkmkAt"]').val('Y');

				frm.find('input[name="sanctnerLnList.sanctnerId"]').each(function(i) {
					fncRename(this, i);
				});
				frm.find('input[name="sanctnerLnList.sanctnOrdr"]').each(function(i) {
					fncRename(this, i);
				});
				frm.find('input[name="sanctnerLnList.sanctnTy"]').each(function(i) {
					fncRename(this, i);
				});
				frm.find('input[name="sanctnerLnList.userNm"]').each(function(i) {
					fncRename(this, i);
				});
				//frm.submit();
				var url = frm.attr('action');
				var params = frm.serialize();
				jQuery.post(url, params, function(data) {
					/* var tbody = jQuery('#bkmk').find('tbody');
					var dom = "<tr>"
							+ '<td>'+bkmkSj+'</td>'
							+ '<td class="alignR">'
							+ '<button type="button" class="btn" onClick="fncSelectBkmk(\''+data+'\');">선택</button>'
							+ '<button type="button" class="btn" onClick="fncDeleteBkmk(this, \''+data+'\')">삭제</button>'
							+ '</td>'
							+ '</tr>';
					jQuery(dom).appendTo(tbody); */
					//location.href="<c:url value='/popup/popChooseSanctnLine.do?sanctnId='/>"+data;
					document.frmRe.action = "<c:url value='/popup/popChooseSanctnLine.do?sanctnId='/>"+data;
					document.frmRe.submit();
				});
			}
		}
	}

	/* ********************************************************
	 * 조직도에서 사용자 추가(결재자, 협조자, 참조자, 수신자)
	 ******************************************************** */
	function fncAddSanctner(tableId, sanctnTy) {
		var $tree = jQuery('#jstree').jstree(true);
		var selectedId = $tree.get_selected();
		var nodeType = $tree.get_type(selectedId);

		// 기존 사용자 중복 체크
		var flag = true;
		var checkbox1 = jQuery('input[name="chk"]');
		checkbox1.each(function() {
			var sanctnerId = jQuery(this).closest('tr').find('input[name="sanctnerLnList.sanctnerId"]').val();
			if( sanctnerId == selectedId ) {
				flag = false;
			}
		});
		// 순서 결정
		var sanctnCnt = 1;
		if( sanctnTy == 'SANCTNER' ) {
			var checkbox2 = jQuery('#sanctner').find('input[name="chk"]');
			checkbox2.each(function() {
				sanctnCnt++;
			});
		}
		if( flag ) {
			var url = ctx+"/sppartners/adb/selectAdbTree.do";
			var param = 'treeId=INTERNAL&nodeType=' + nodeType + '&nodeId='
					+ selectedId;
			jQuery.post(url, param,	function(data) {
				if (nodeType == "user" || nodeType == "user_") {
					var table = jQuery('#'+tableId).find('tbody');
					var dom = "<tr>"
							+ '<td><input type="checkbox" name="chk" class="" />'
							+ '<input type="hidden" name="sanctnerLnList.sanctnTy" value="'+sanctnTy+'" />'
							+ '<input type="hidden" name="sanctnerLnList.sanctnerId" value="'+data.esntlId+'" />'
							+ '<input type="hidden" name="sanctnerLnList.userNm" value="'+data.userNm+'" />'
							+ '<input type="hidden" name="order" value="'+sanctnCnt+'" />'
							+ '</td>'
							+ '<td>' + data.userNm + '</td>'
							+ '<td>' + data.orgnztNm + '</td>'
							+ '<td>' + data.rspofcNm + '</td>'
							+ '<td>' + data.ofcpsNm + '</td>';
					if( sanctnTy == 'SANCTNER' ) {
						dom += '<td>' + '<input type="checkbox" name="spprtr" />' + '</td>';

					}
					dom += '</tr>';
					jQuery(dom).appendTo(table);
					fncEventSpprtr();
				} else {
					alert("대상을 먼저 선택해 주세요.");
				}
			});
		} else {
			alert('이미 등록되어 있습니다.');
		}
	}

	/* ********************************************************
	 * 사용자 순서를 재정의한다.
	 ******************************************************** */
	function fncLineReCnt() {
		var sanctnCnt = 1;
		var checkbox = jQuery('#sanctner').find('input[name="chk"]');
		checkbox.each(function() {
			//console.log(jQuery(this).closest('tr').find('td:eq(1)').html());
			jQuery(this).closest('tr').find('input[name="order"]').val(sanctnCnt);
			sanctnCnt++;
		});
	}

	/* ********************************************************
	 * 선택한 사용자 삭제
	 ******************************************************** */
	function fncRemove() {
		var checkbox = jQuery('input[name="chk"]:checked');
		if (checkbox.length == 0) {
			alert("대상을 먼저 선택해 주세요.");
		} else {
			if(confirm("삭제 하시겠습니까?")) {
				checkbox.each(function() {
					jQuery(this).closest('tr').remove();
				});

				fncLineReCnt();
			}
		}
	}

	/* ********************************************************
	 * 결재선 초기화
	 ******************************************************** */
	function fncInit() {
		var checkbox = jQuery('input[name="chk"]');
		checkbox.each(function() {
			jQuery(this).closest('tr').remove();
		});
	}

	/* ********************************************************
	 * 올리기 함수
	 ******************************************************** */
	function fncUp() {
		var checkbox = jQuery('input[name="chk"]:checked');
		checkbox.each(function() {
			var len = jQuery(this).closest('tbody').find('tr').length;
			if (len > 1) {
				jQuery(this).closest('tr').prev().before(
						jQuery(this).closest('tr'));
			}
		});
		fncLineReCnt();
	}

	/* ********************************************************
	 * 내리기 함수
	 ******************************************************** */
	function fncDown() {
		var checkbox = jQuery('input[name="chk"]:checked');
		jQuery(checkbox.get().reverse()).each(function() {
			var len = jQuery(this).closest('tbody').find('tr').length;
			if (len > 1) {
				jQuery(this).closest('tr').next().after(
						jQuery(this).closest('tr'));
			}
		});
		fncLineReCnt();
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
<style>

</style>
</head>
<body>
<form name="frmRe"></form>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>결재선지정
		</h3>
		<div class="space20"></div>
			<!-- 작성문서정보 -->
			<div class="jstreePopup fl" style="width:260px !important; position:relative;">
				<h1>조직도</h1>
				<div id="jstree">
					<ul data-jstree='{"opened":true,"selected":true}'></ul>
				</div>
				<div class="clear"></div>
				<div>
					<table class="tableview">
						<colgroup>
							<col class="widthauto">
							<col class="width60">
						</colgroup>
						<tbody>
							<tr>
								<td style="border-bottom:none;"><input type="text" id="bkmkSj" class="inputText width100p" placeholder="즐겨찾기명을 입력해주세요." /></td>
								<td class="alignR" style="border-bottom:none;"><button type="button" class="btn_search width50 bgcolor14" onclick="fncSaveBkmk();">저장</button></td>
							</tr>
						</tbody>
					</table>
					<div style="overflow-y:auto; height:168px !important;">
					<table class="tablewrite" id="bkmk">
						<colgroup>
							<col class="widthauto">
							<col class="width130">
						</colgroup>
						<tbody>
						<c:if test="${empty bkmkList }">
							<tr>
								<td colspan="2">등록된 즐겨찾기 결재선이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="bkmk" items="${bkmkList }">
							<tr>
								<td>${bkmk.bkmkSj }</td>
								<td class="alignR">
									<button type="button" class="btn_search width50 bgcolor14" onClick="fncSelectBkmk('${bkmk.sanctnId}');">선택</button>
									<button type="button" class="btn_search width50 bgcolor14" onClick="fncDeleteBkmk(this, '${bkmk.sanctnId}')">삭제</button>
								</td>
							</tr>
						</c:forEach>
						</tbody>
					</table>
					</div>
				</div>
			</div>
<!-- 			<div style="position: fixed; top: 38px; height: 45px; right: 10px;"> -->
			<div style="position: absolute; left:290px; padding-top:2px;float:left;">
				<form name="frmSanctn" method="post" action="<c:url value='/efd/SanctnRegist.do'/>">
				<input type="hidden" name="bkmkSj" value="" />
				<input type="hidden" name="bkmkAt" value="N" />
				<button type="button" class="btn_search width100 bgcolor13" onclick="fncAddSanctner('sanctner', 'SANCTNER');">결재자추가</button>
				<button type="button" class="btn_search width100 bgcolor13" onclick="fncAddSanctner('cc', 'CC');">참조자추가</button>
				<button type="button" class="btn_search width100 bgcolor13" onclick="fncAddSanctner('rcver', 'RCVER');">수신자추가</button>
				<div>
					<div class="space10"></div>
					<div class="popup12contents" style="height:566px !important;">
						<div>
							<table class="tablewrite fr alignC" id="sanctner">
								<colgroup>
									<col class="width50">
									<col class="width70">
									<col class="widthauto">
									<col class="widthauto">
									<col class="widthauto">
									<col class="width70">
								</colgroup>
								<thead>
									<tr>
										<th colspan="6">결재자</th>
									</tr>
									<tr>
										<th>선택</th>
										<th>성명</th>
										<th>부서</th>
										<th>직책</th>
										<th>직위</th>
										<th>협조</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="sanctnerLn" items="${sanctnVO.sanctnerLnList }">
										<c:if test="${sanctnerLn.sanctnTy eq 'SANCTNER' or sanctnerLn.sanctnTy eq 'SPPRTR' }">
											<tr>
												<td>
													<input type="checkbox" name="chk" class="" />
													<input type="hidden" name="sanctnerLnList.sanctnTy" value="${sanctnerLn.sanctnTy }" />
													<input type="hidden" name="sanctnerLnList.sanctnerId" value="${sanctnerLn.sanctnerId }" />
													<input type="hidden" name="sanctnerLnList.userNm" value="${sanctnerLn.loginVO.name }" />
													<input type="hidden" name="order" value="${fn:split(sanctnerLn.sanctnOrdr, '_')[1]}" />
												</td>
												<td>${sanctnerLn.loginVO.name }</td>
												<td>${sanctnerLn.loginVO.orgnztNm }</td>
												<td>${sanctnerLn.loginVO.rspofcNm }</td>
												<td>${sanctnerLn.loginVO.ofcpsNm }</td>
												<td><input type="checkbox" name="spprtr" class="" <c:if test="${sanctnerLn.sanctnTy eq 'SPPRTR' }">checked</c:if>/></td>
											</tr>
										</c:if>
									</c:forEach>
								</tbody>
							</table>
						</div>
						<div class="space20"></div>
						<div>
							<table class="tablewrite fr alignC" id="cc">
								<colgroup>
									<col class="width50">
									<col class="width70">
									<col class="widthauto">
									<col class="widthauto">
									<col class="widthauto">
								</colgroup>
								<thead>
									<tr>
										<th colspan="5">참조자</th>
									</tr>
									<tr>
										<th>선택</th>
										<th>성명</th>
										<th>부서</th>
										<th>직책</th>
										<th>직위</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="sanctnerLn" items="${sanctnVO.sanctnerLnList }">
										<c:if test="${sanctnerLn.sanctnTy eq 'CC' }">
											<tr>
												<td>
													<input type="checkbox" name="chk" class="" />
													<input type="hidden" name="sanctnerLnList.sanctnTy" value="${sanctnerLn.sanctnTy }" />
													<input type="hidden" name="sanctnerLnList.sanctnerId" value="${sanctnerLn.sanctnerId }" />
													<input type="hidden" name="sanctnerLnList.userNm" value="${sanctnerLn.loginVO.name }" />
													<input type="hidden" name="order" value="${fn:split(sanctnerLn.sanctnOrdr, '_')[1]}" />
												</td>
												<td>${sanctnerLn.loginVO.name }</td>
												<td>${sanctnerLn.loginVO.orgnztNm }</td>
												<td>${sanctnerLn.loginVO.rspofcNm }</td>
												<td>${sanctnerLn.loginVO.ofcpsNm }</td>
											</tr>
										</c:if>
									</c:forEach>
								</tbody>
							</table>
						</div>
						<div class="space20"></div>
						<div>
							<table class="tablewrite fr alignC" id="rcver">
								<colgroup>
									<col class="width50">
									<col class="width70">
									<col class="widthauto">
									<col class="widthauto">
									<col class="widthauto">
								</colgroup>
								<thead>
									<tr>
										<th colspan="5">수신자</th>
									</tr>
									<tr>
										<th>선택</th>
										<th>성명</th>
										<th>부서</th>
										<th>직책</th>
										<th>직위</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="sanctnerLn" items="${sanctnVO.sanctnerLnList }">
										<c:if test="${sanctnerLn.sanctnTy eq 'RCVER' }">
											<tr>
												<td>
													<input type="checkbox" name="chk" class="" />
													<input type="hidden" name="sanctnerLnList.sanctnTy" value="${sanctnerLn.sanctnTy }" />
													<input type="hidden" name="sanctnerLnList.sanctnerId" value="${sanctnerLn.sanctnerId }" />
													<input type="hidden" name="sanctnerLnList.userNm" value="${sanctnerLn.loginVO.name }" />
													<input type="hidden" name="order" value="${fn:split(sanctnerLn.sanctnOrdr, '_')[1]}" />
												</td>
												<td>${sanctnerLn.loginVO.name }</td>
												<td>${sanctnerLn.loginVO.orgnztNm }</td>
												<td>${sanctnerLn.loginVO.rspofcNm }</td>
												<td>${sanctnerLn.loginVO.ofcpsNm }</td>
											</tr>
										</c:if>
									</c:forEach>
								</tbody>
							</table>
						</div>
					</div>
				</div>
				</form>
			</div>
			<!-- 하단메뉴 -->
			<div class="bottombtngroup_pop"
				style="position: fixed; bottom: 0px; right:0px;">
				<div class="fr">
					<button type="button" class="btn_search width80 bgcolor13" onclick="fncUp();">▲ 올리기</button>
					<button type="button" class="btn_search width80 bgcolor13" onclick="fncDown();">▼ 내리기</button>
					<button type="button" class="btn_search width50 bgcolor13" onclick="fncRemove();">삭제</button>
					<button type="button" class="btn_search width120 bgcolor13" onclick="fncInit();">결재선초기화</button>
					<button type="button" class="btn_search width50 bgcolor13" onClick="fncSave();">저장</button>
				</div>
			</div>
	</div>
</body>
</html>