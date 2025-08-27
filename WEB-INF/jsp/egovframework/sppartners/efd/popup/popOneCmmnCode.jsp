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
<title>선택</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
	function fncSelect() {
		var parent = window.dialogArguments;
		if( jQuery('input[name="cmmnCode"]').is(':checked') == false ) {
			alert('항목을 선택 해 주세요.');
			return;
		} else {
			var array = new Array();
			var code = jQuery('input[name="cmmnCode"]:checked').val();
			var codeNm = jQuery('input[name="cmmnCode"]:checked').parent().next().html();
			var item = new Object();
			item.dbValue = code;		// 코드ID값 : DB저장용
			item.hwpValue = codeNm;		// 코드명값 : 한글 표시용
			array.push(item);
			
			var json = JSON.stringify(array);	// Object 객체 Json으로 변환
			parent.showModalDialogCallback(json);
			self.close();
		}
	}
	jQuery(function() {
		window.dialogWidth = (document.body.scrollWidth + 50) + 'px';
		window.dialogHeight = (document.body.scrollHeight + 20) + 'px';
	});
</script>
</head>
<body>
	<div class="popupwrap">
		<div class="space20"></div>
		<table class="tablelist">
			<colgroup>
				<col class="width100"></col>
				<col class="widthauto"></col>
			</colgroup>
			<thead>
				<tr>
					<th>선택</th>
					<th>${resultCode.codeIdNm }</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="code" items="${resultList }">
					<tr>
						<td><input type="radio" name="cmmnCode" value="${code.code }" <c:if test="${not empty param.v and code.code eq param.v }">checked</c:if>/></td>
						<td>${code.codeNm }</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="fncSelect();">선택</button>
				<button type="button" class="btn" onClick="self.close();">닫기</button>
			</div>
		</div>
	</div>
</body>
</html>