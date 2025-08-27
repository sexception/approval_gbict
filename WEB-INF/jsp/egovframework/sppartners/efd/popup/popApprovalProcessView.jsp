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
<title>승인</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>

<script type="text/javascript">
	function fncSave() {
		var retrunResn = jQuery('textarea[name="retrunResn"]').text();

		if( retrunResn == '' ) {
			fncSaveApproval();
		} else if ( confirm("승인 하시겠습니까?") ) {
			fncSaveApproval();
		}
	}

	function fncSaveApproval() {
		var retrunResn = jQuery('textarea[name="retrunResn"]').text();
		var PResn = jQuery('select[name="PResn"]').val();

		if( PResn == '기타' ) {
			PResn = jQuery('input[name="PResnEtc"]').val();
		}

		var item = new Object();
		item.retrunResn = retrunResn;			// 의견입력
		item.PResn = PResn;						// 후열 목적

		var json = JSON.stringify(item);		// Object 객체 Json으로 변환
		// window.open 함수 시
// 		window.opener.fncPopApprovalProcessViewCallback(json);
// 		self.close();

		window.returnValue = json;
		window.close();
	}

	function fncSelResn(obj) {
		var sel = jQuery(obj);
		if( sel.val() == '기타' ) {
			jQuery('input[name="PResnEtc"]').removeAttr('style');
		} else {
			jQuery('input[name="PResnEtc"]').attr('style', 'display:none;');
		}
	}
</script>
</head>

<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>결재승인
		</h3>
		<div class="space20"></div>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<c:if test="${param.cmd eq 'P' }">
					<tr>
						<th>후열 목적</th>
						<td>
							<select name="PResn" class="selectText width100" onchange="fncSelResn(this);">
								<option>병가</option>
								<option>출장</option>
								<option>휴가</option>
								<option>기타</option>
							</select>
							<input type="text" name="PResnEtc" class="inputText width100" style="display:none;"/>
						</td>
					</tr>
				</c:if>
				<tr>
					<th>의견 입력</th>
					<td><textarea name="retrunResn" class="textArea width100p height150"></textarea></td>
				</tr>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="fncSave();">승인</button>
				<!-- <button type="button" class="btn" onClick="self.close();">취소</button> -->
			</div>
		</div>
	</div>
</body>
</html>