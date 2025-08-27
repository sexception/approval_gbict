<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/schedule.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<div class="submenu">
	<h2>일정</h2>
	<ul>
<%-- 		<li><a href="<c:url value='/sppartners/org/main.do'/>">조직도</a></li> --%>
			<!-- 구 조직도 삭제 -->
<%-- 		<c:if test="${author.indexOf('A') > -1}"> --%>
<%-- 			<li><a href="<c:url value='/sppartners/adb/selectAdbTreeList.do'/>">(구)조직도</a></li> --%>
<%-- 		</c:if> --%>
		<li><h3>일정</h3>
			<ul>
				<li id="schdulMonth"><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do'/>">- 월간일정</a></li>
				<li id="schdulWeek"><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageWeekList.do'/>">- 주간일정</a></li>
				<li id="schdulDaily"><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do'/>">- 일별일정</a></li>
			</ul>
		</li>
		<li><h3>회의관리</h3>
			<ul>
				<!--<c:if test="${author eq 'A' or author eq 'C'}"/> -->
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('C') > -1}">
					<li><a href="<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>">- 회의실관리<span class="badge mtgManage">0</span></a></li>
				</c:if>
				<li><a href="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>">- 회의관리</a></li>
			</ul>
		</li>
	</ul>
</div>
<script>
// 월간 일정 클릭
$('#schdulMonth').click(function() {
	//$('#SchdulView', parent.document).attr('src', "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do'/>");
});
// 주간 일정 클릭
$('#schdulWeek').click(function() {
	//$('#SchdulView', parent.document).attr('src', "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageWeekList.do'/>");
	
});
// 일간 일정 클릭
$('#schdulDaily').click(function() {
	//$('#SchdulView', parent.document).attr('src', "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do'/>");
});
</script>