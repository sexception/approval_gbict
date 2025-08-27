<%-- 화면 상단 --%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!-- <link rel="stylesheet" type="text/css" href="/css/pohangTp/common.css">
<link rel="stylesheet" type="text/css" href="/css/board.css">
<link rel="stylesheet" type="text/css" href="/css/popup.css">
<link rel="stylesheet" type="text/css" href="/css/pohangTp/font-awesome.min.css">
<link rel="stylesheet" type="text/css" href="/css/sp_css/edocument.css"> -->
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
	/* ********************************************************
	 * 첨부파일 다운로드
	 ******************************************************** */
	function fn_egov_downFile(fileStreCours, streFileNm, orignlFileNm){
		window.open("<c:url value='/efd/pre/PreApprovalFileDown.do?fileStreCours="+fileStreCours+"&streFileNm="+streFileNm+"&orignlFileNm="+orignlFileNm+"'/>");
	}
	/* jQuery(function() {
		window.dialogWidth = (document.body.scrollWidth + 50) + 'px';
		window.dialogHeight = (document.body.scrollHeight + 20) + 'px';
	}); */
	jQuery(function() {
		jQuery('TR[height]').removeAttr('height');
	});
</script>

<div id="preView">
${result.contentHTML}
</div>

<table class="tablelist">
	<colgroup>
		<col class="width200">
		<col class="widthauto">
	</colgroup>
	<tbody>
		<c:forEach var="file" items="${result.attachfileList }">
		<tr>
			<th>첨부파일</th>
			<td><a href="#" onclick="fn_egov_downFile('${file.filePath}', '${file.fileGUID }', '${file.fileName }');">${file.fileName}</a></td>
		</tr>
		</c:forEach>
	</tbody>
</table>

	
