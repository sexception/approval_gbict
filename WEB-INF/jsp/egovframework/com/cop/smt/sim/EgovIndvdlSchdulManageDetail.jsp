<!doctype html>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%pageContext.setAttribute("crlf", "\r\n"); %>
<%
String sLinkType = request.getParameter("linkType") == null ? "" : (String)request.getParameter("linkType");

LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

pageContext.setAttribute("author", user.getAuthor());
%>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>일정상세보기</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">

<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">


/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_IndvdlSchdulManage(){

}


/* ********************************************************
 * 일지관리 이동
 ******************************************************** */
// function fn_egov_diary_IndvdlSchdulManage(){
// 	var vFrom = document.IndvdlSchdulManageForm;
// 	vFrom.cmd.value = '';
// 	vFrom.action = "<c:url value='/cop/smt/dsm/EgovDiaryManageList.do' />";;
// 	vFrom.submit();
// }
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_IndvdlSchdulManage(){
 	<%-- 일정목록 이동 --%> 
// 	<c:if test="${sLinkType eq ''}">
// 		location.href = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageList.do' />";
// 	</c:if>

 	<%-- 전체일정목록 이동 --%> 
// 	<c:if test="${sLinkType eq 'asm'}">
// 		location.href = "<c:url value='/cop/smt/sam/EgovAllSchdulManageList.do' />";
// 	</c:if>
	window.close();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_modify_IndvdlSchdulManage(){
	var vFrom = document.IndvdlSchdulManageForm;
	vFrom.target = 'selfWin';
	window.name = 'selfWin';
	vFrom.cmd.value = '';
	vFrom.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageModify.do' />";
	vFrom.submit();
}
/* ********************************************************
 * 삭제처리
 ******************************************************** */
function fn_egov_delete_IndvdlSchdulManage(){
	var vFrom = document.IndvdlSchdulManageForm;
	if(confirm("삭제 하시겠습니까?")){
/* 		vFrom.cmd.value = 'del';
		vFrom.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do' />";
		vFrom.submit(); */
		vFrom.cmd.value = 'del';
		var url = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do'/>";
		var params = jQuery(vFrom).serialize();
		jQuery.post(url, params, function(data) {
		var retVal = "closeY";
		setReturnValue(retVal);
		window.returnValue = retVal;
  		window.close();	
		});
	}else{
		vFrom.cmd.value = '';
	}
// 	opener.parent.location="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageList.do' />";
// 	window.close();
}
</script>
</head>

<body>
<div class="popupwrap">
	<form name="IndvdlSchdulManageForm" id="IndvdlSchdulManageFormh" action="<c:url value=''/>" method="post">
	<input name="schdulId" type="hidden" value="${resultList[0].schdulId}">
	<input name="linkType" type="hidden" value="${sLinkType}">
	<input name="cmd" type="hidden" value="<c:out value=''/>"/>
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>일정상세보기</h3>
	<div class="space20"></div>
	<table class="tableview">
		<colgroup>
			<col class="width100">
			<col class="widthauto">
			<col class="width100">
			<col class="widthauto">
		</colgroup>
		<tbody>
		<tr>
			<th>일정구분</th>
			<td>
				<c:forEach items="${schdulSe}" var="schdulSeInfo" varStatus="status">
					<c:if test="${schdulSeInfo.code eq resultList[0].schdulSe}">
						<c:out value="${fn:replace(schdulSeInfo.codeNm , crlf , '<br/>')}" escapeXml="false" />
					</c:if>
				</c:forEach>
			</td>
			<th>공유범위</th>
			<td>
				<c:forEach items="${schdulKindCode}" var="schdulKindCode" varStatus="status">
					<c:if test="${schdulKindCode.code eq resultList[0].schdulKindCode}">
						<c:out value="${fn:replace(schdulKindCode.codeNm , crlf , '<br/>')}" escapeXml="false" />
					</c:if>
				</c:forEach>
			</td>
		</tr>
		<tr>
			<th>중요도</th>
			<td colspan="3">
				<c:forEach items="${schdulIpcrCode}" var="schdulSeInfo" varStatus="status">
					<c:if test="${schdulSeInfo.code eq resultList[0].schdulIpcrCode}">
						<c:out value="${fn:replace(schdulSeInfo.codeNm , crlf , '<br/>')}" escapeXml="false" />
					</c:if>
				</c:forEach>
			</td>
		</tr>
		<tr>
			<th>일정명</th>
			<td colspan="3">
				<c:out value="${fn:replace(resultList[0].schdulNm , crlf , '<br/>')}" escapeXml="false" />
			</td>
		</tr>
		<tr>
			<th>장소</th>
			<td colspan="3">
				<c:out value="${fn:replace(resultList[0].schdulPlace , crlf , '<br/>')}" escapeXml="false" />
			</td>
		</tr>
		<tr style="height:200px;">
			<th>내용</th>
			<td colspan="3">
				<c:out value="${fn:replace(resultList[0].schdulCn , crlf , '<br/>')}" escapeXml="false" />
			</td>
		</tr>
		<tr>
			<th>날짜</th>
			<td colspan="3">
				${fn:substring(resultList[0].schdulBgnde, 0, 4)}-${fn:substring(resultList[0].schdulBgnde, 4, 6)}-${fn:substring(resultList[0].schdulBgnde, 6, 8)} ~
				${fn:substring(resultList[0].schdulEndde, 0, 4)}-${fn:substring(resultList[0].schdulEndde, 4, 6)}-${fn:substring(resultList[0].schdulEndde, 6, 8)}
			</td>
		</tr>
		<tr>
			<th>시간</th>
			<td colspan="3">
				${fn:substring(resultList[0].schdulBgnde, 8, 10)}:${fn:substring(resultList[0].schdulBgnde, 10, 12)} ~
				${fn:substring(resultList[0].schdulEndde, 8, 10)}:${fn:substring(resultList[0].schdulEndde, 10, 12)}
			</td>
		</tr>
		</tbody>
	</table>
	
	<div class="popupbtngroup">
		<div class="fr">
			<c:if test="${resultList[0].userId eq loginId || author.indexOf('A') > -1}">
				<button type="button" class="btn" onClick="JavaScript:fn_egov_modify_IndvdlSchdulManage();">수정</button>
				<button type="button" class="btn" onClick="JavaScript:fn_egov_delete_IndvdlSchdulManage();">삭제</button>
			</c:if> 
		</div>
	</div>
	</form>
</div>
</body>
</html>