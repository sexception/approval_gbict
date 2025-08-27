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
<title>결재요청</title>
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
		if( jQuery('textarea[name="retrunResn"]').text() == '' ) {
			alert('의견을 작성 해 주세요.');
			jQuery('textarea[name="retrunResn"]').focus();
			return false;
		} else {
			if (confirm("결재요청 하시겠습니까?")) {
				var knwldgCnrsAt = jQuery('input[name="knwldgCnrsAt"]:checked').val();
				var privateAt = jQuery('input[name="privateAt"]:checked').val();
				var retrunResn = jQuery('textarea[name="retrunResn"]').text();
				var item = new Object();
				item.knwldgCnrsAt = knwldgCnrsAt;		// 지식공유여부
				item.privateAt = privateAt;				// 보안문서여부
				item.retrunResn = retrunResn;			// 의견입력
				
				var json = JSON.stringify(item);		// Object 객체 Json으로 변환
				// window.open 함수 시
				//window.opener.fncPopApprovalRegistViewCallback(json);
				//self.close();
				
				window.returnValue = json;
				window.close();
			}
		}
	}
</script>
</head>

<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>결재요청
		</h3>
		<div class="space20"></div>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>보안문서 여부</th>
					<td>
						<label>
							<input type="radio" name="privateAt" value="Y"/> 설정&nbsp;&nbsp;
						</label>
						<label> 
							<input type="radio" name="privateAt" value="N" checked/> 해제&nbsp;&nbsp;
						</label>
					</td>
				</tr>
				<tr>
					<th>지식공유 여부</th>
					<td>
						<label>
							<input type="radio" name="knwldgCnrsAt"	value="Y"/> 공개&nbsp;&nbsp;
						</label>
						<label> 
							<input type="radio" name="knwldgCnrsAt"	value="N" checked/> 비공개&nbsp;&nbsp;
						</label>
					</td>
				</tr>
				<tr>
					<th>의견 입력</th>
					<td><textarea name="retrunResn" class="textArea width100p height150">확인부탁드립니다.</textarea></td>
				</tr>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fncSave();">결재요청</button>
				<!-- <button type="button" class="btn" onClick="self.close();">취소</button> -->
			</div>
		</div>
	</div>
</body>
</html>