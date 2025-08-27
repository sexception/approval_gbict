<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<div class="submenu">
	<h2>업무지원</h2>
	<ul>
		<li><h3>업무보고</h3>
			<ul>
				<li><a href="<c:url value='/rep/week/list.do'/>">- 주간보고</a></li>
			</ul>
		</li>
		<!-- badge 게시판 총 게시물 수 -->
		<li><h3>업무요청</h3>
			<ul>
				<li><a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=1'/>">- 요청업무<span class="badge deptJob1">0</span></a></li>
				<li><a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=2'/>">- 담당업무<span class="badge deptJob2">0</span></a></li>
				<li><a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=3'/>">- 즐겨찾기<span class="badge deptJob3">0</span></a></li>
			</ul>
		</li>
		<%-- <li><h3>회의관리</h3>
			<ul>
				<!--<c:if test="${author eq 'A' or author eq 'C'}"/> -->
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('C') > -1}">
					<li><a href="<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>">- 회의실관리<span class="badge mtgManage">0</span></a></li>
				</c:if>
				<li><a href="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>">- 회의관리</a></li>
			</ul>
		</li> --%>

		<li><h3>휴가관리</h3>
			<ul>
				<!--<c:if test="${author eq 'A' or author eq 'F'}"/> -->
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('F') > -1}">
				<li><a href="<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>">- 휴가생성관리<span class="badge vcatnCreat">0</span></a></li>
				</c:if>
				<%-- <li><a href="<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>">- (구)휴가등록관리<span class="badge vcatnUse">0</span></a></li>
				<li><a href="<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>">- (구)휴가승인관리<span class="badge vcatnConfm">0</span></a></li> --%>
				<li><a href="<c:url value='/sppartners/vacation/list.do'/>">- 휴가등록관리<span class="badge vacationUse">0</span></a></li>
			</ul>
		</li>
		<li><a href="<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>"><h3 class="h3border-sy">외근관리</h3></a></li>
<%-- 		<li>외근관리
			<ul>
				<li><a href="<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>">- 외근등록관리<span class="badge workoutManage">0</span></a></li>
				<li><a href="<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>">- 외근승인관리<span class="badge workoutConfm">0</span></a></li>
				<li><a href="<c:url value='/sppartners/workout/selectWorkoutStatsList.do'/>">- 외근통계관리<span class="badge workoutStats">0</span></a></li>
			</ul>
		</li> --%>
		<li><a href="<c:url value='/sppartners/bndt/list.do'/>"><h3 class="h3border-sy">당직관리</h3></a></li>
		<li><a href="<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>"><h3 class="h3border-sy">자산관리</h3></a>
			<%-- <ul>
				<li><a href="<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>">- 공용자산관리</a></li>
				<li><a href="<c:url value='/pohangTp/asset/workPlace.do'/>">- 자산정보관리</a></li>
				<li><a href="<c:url value='/pohangTp/asset/assetMain.do'/>">- 자산관리</a></li>
				<li><a href="<c:url value='/pohangTp/asset/inquiryMain.do'/>">- 재물조사</a></li>
			</ul> --%>
		</li>
		<li><a href="<c:url value='/sppartners/org/main.do'/>"><h3 class="h3border-sy">조직도</h3></a></li>
		<li><h3>신청</h3>
			<ul>
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('N') > -1}">
				<li><a href="<c:url value='/issue/IssueList.do?codeGb=SER'/>">- 등록(인감,등본)</a></li>
				</c:if>
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('P') > -1}">
				<li><a href="<c:url value='/issue/IssueList.do?codeGb=SOU'/>">- 등록(기념품)</a></li>
				</c:if>
				<li><a href="<c:url value='/issue/IssueRequestList.do?codeGb=SER'/>">- 신청(인감,등본)<span class="badge issueSer">0</span></a></li>
				<li><a href="<c:url value='/issue/IssueRequestList.do?codeGb=SOU'/>">- 신청(기념품)<span class="badge issueSou">0</span></a></li>
				<li><a href="<c:url value='/efd/receive/CertificateList.do'/>">- 신청(재직,경력)<span class="badge certificate">0</span></a></li>
			</ul>
		</li>
		<c:if test="${author.indexOf('A') > -1 or author.indexOf('P') > -1}">
		<li><h3>급여관리</h3>
			<ul>
				<li><a href="<c:url value='/sppartners/paySend/Emply.do'/>">- 직원관리</a></li>
				<li><a href="<c:url value='/sppartners/paySend/Regist.do'/>">- 급여관리(전송)</a></li>
			</ul>
		</li>
		</c:if>
	</ul>
</div>

<script>
$(document).ready(function() {
	// 요청업무 개 수
	$.post("<c:url value='/cop/smt/djm/selectDeptJobCount.do?searchDeptId=1'/>", function(data) {
		$('.deptJob1').text(data.totCnt);
	});

	// 담당업무 개 수
	$.post("<c:url value='/cop/smt/djm/selectDeptJobCount.do?searchDeptId=2'/>", function(data) {
		$('.deptJob2').text(data.totCnt);
	});

	// 즐겨찾기 개 수
	$.post("<c:url value='/cop/smt/djm/selectDeptJobCount.do?searchDeptId=3'/>", function(data) {
		$('.deptJob3').text(data.totCnt);
	});

	// 회의실관리 개 수
	$.post("<c:url value='/cop/smt/djm/selectMtgPlaceManageCount.do'/>", function(data) {
		$('.mtgManage').text(data.totCnt);
	});

	// 휴가생성관리 개 수
	$.post("<c:url value='/sppartners/vcatnCreat/vcatnCreatListCount.do'/>", function(data) {
		$('.vcatnCreat').text(data.totCnt);
	});

	// 휴가등록관리 개 수
	/* $.post("<c:url value='/sppartners/vcatnCreat/vcatnUseListCount.do'/>", function(data) {
		$('.vcatnUse').text(data.totCnt);
	}); */

	// 휴가등록관리 개 수
	$.post("<c:url value='/sppartners/vacation/vcatnUseListCount.do'/>", function(data) {
		$('.vacationUse').text(data.totCnt);
	});

	// 휴가승인관리 개 수
	$.post("<c:url value='/sppartners/vcatnCreat/vcatnConfmListCount.do'/>", function(data) {
		$('.vcatnConfm').text(data.totCnt);
	});

	// 외근등록관리 개 수
	$.post("<c:url value='/sppartners/workout/workoutManageCount.do'/>", function(data) {
		$('.workoutManage').text(data.totCnt);
	});

// 	// 외근승인관리 개 수
	$.post("<c:url value='/sppartners/workout/workoutConfmCount.do'/>", function(data) {
		$('.workoutConfm').text(data.totCnt);
	});

// 	// 외근통계관리 개 수
	$.post("<c:url value='/sppartners/workout/workoutStatsCount.do'/>", function(data) {
		$('.workoutStats').text(data.totCnt);
	});

	// 증명서 발급 개 수(재직, 경력)
	$.post("<c:url value='/efd/receive/CertificateCount.do'/>", function(data) {
		$('.certificate').text(data.totCnt);
	});

	// 증명서 발급 개수(인감, 등본)
	$.post("<c:url value='/issue/IssueRequestCount.do'/>", {codeGb: 'SER'}, function(data) {
		$('.issueSer').text(data.totCnt);
	});

	// 증명서 발급 개수(기념품)
	$.post("<c:url value='/issue/IssueRequestCount.do'/>", {codeGb: 'SOU'}, function(data) {
		$('.issueSou').text(data.totCnt);
	});
});
</script>

<script type="text/javascript">
$(function() {
	$(".slidehidden").hide();
	$(".tablelist .slidelist").click(function(event) {
		if( event.target.localName == 'a' || event.target.localName == 'i' || event.target.localName == 'input' || event.target.localName == 'button' ) return;
		$(this).next(".slidehidden").slideToggle({
			duration: 0
			, start: function(obj) {
				$('.slidehidden').not($(this)).hide();
			}
		});
	});
});

function fncSearchKey() {
	if(event.keyCode == 13) { fncSearch(); };
}
</script>