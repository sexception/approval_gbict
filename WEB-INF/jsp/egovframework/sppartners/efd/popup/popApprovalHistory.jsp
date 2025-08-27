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
<title>결재이력</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
	/* ********************************************************
	 * 첨부파일 다운로드
	 ******************************************************** */
	function fn_egov_downFile(atchFileId, fileSn){
		window.open("<c:url value='/cmm/fms/PortalFileDown.do?atchFileId="+atchFileId+"&fileSn="+fileSn+"'/>");
	}
</script>
</head>

<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>결재이력
		</h3>
		<div class="space20"></div>
		<table class="tableview">
			<colgroup>
				<col class="width100">
				<col class="width150">
				<col class="width100">
				<col class="widthauto">
				<col class="width100">
				<c:if test="${not empty param.cmd and param.cmd eq 'proceeding' }">
					<col class="width100">
				</c:if>
			</colgroup>
			<thead>
				<tr>
					<th>구분</th>
					<th>성명 / 부서</th>
					<th>상태</th>
					<th>의견</th>
					<th>이력</th>
					<c:if test="${not empty param.cmd and param.cmd eq 'proceeding' }">
						<th>후열</th>
					</c:if>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }">
					<tr>
						<td>${item.SANCTN_TY_NM }</td>
						<td>${item.USER_NM } / ${item.ORGNZT_NM }
							<c:if test="${item.CONFM_TY_NM eq '대결' or item.CONFM_TY_NM eq '후열' }">
								<br>[${item.CONFM_TY_NM }] ${item.AGENT_USER_NM } / ${item.AGENT_ORGNZT_NM }
							</c:if>
							<%-- <c:choose>
								<c:when test="${item.CONFM_TY_NM eq '대결' or item.CONFM_TY_NM eq '후열' }">
									${item.USER_NM } / ${item.ORGNZT_NM }
								</c:when>
								<c:otherwise>
									[${item.CONFM_TY_NM }] ${item.AGENT_USER_NM } / ${item.AGENT_ORGNZT_NM }
								</c:otherwise>
							</c:choose> --%>
						</td>
						<td>${item.CONFM_TY_NM }</td>
						<td>${item.RETURN_RESN }</td>
						<td>
							<c:if test="${not empty item.HWP_FILE_SN }">
								<a href="#" onclick="fn_egov_downFile('${item.HWP_FILE_ID }','${item.HWP_FILE_SN }');">${item.HWP_FILE_NM }</a>
							</c:if>
						</td>
						<c:if test="${not empty param.cmd and param.cmd eq 'proceeding' }">
							<td>
								<c:if test="${item.ISPOST eq 'TRUE' }">
									<button type="button" class="btn" onclick="window.opener.fncPostApproval('${item.CNSUL_ID }', '${item.SANCTN_HIST_ID }', '${item.SANCTNER_ID }', '${item.SANCTN_ORDR }'); self.close();">후열</button>
								</c:if>
							</td>
						</c:if>
					</tr>
				</c:forEach>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="self.close();">닫기</button>
			</div>
		</div>
	</div>
</body>
</html>