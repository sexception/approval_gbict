<%@page import="egovframework.com.cmm.LoginVO"%>
<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.util.Date"%>
<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%
	Calendar cal = Calendar.getInstance();

	pageContext.setAttribute("calYear", cal.get(Calendar.YEAR));
	pageContext.setAttribute("calMonth", cal.get(Calendar.MONTH));
	pageContext.setAttribute("calDay", cal.get(Calendar.DATE));
	pageContext.setAttribute("calDayOfMonth", cal.get(Calendar.DAY_OF_MONTH));

	LoginVO loginUser = (LoginVO) EgovUserDetailsHelper
			.getAuthenticatedUser();

	pageContext.setAttribute("uniqId", loginUser.getUniqId());
	pageContext.setAttribute("fileId", loginUser.getFileId());

	String userId = loginUser.getId();
	if ( userId.equals("webmaster") || userId.equals("admin") ) {
		userId = "webmaster";
	}
	String webmailUrl = EgovProperties.getProperty("webmail.login") + "?user_account=" + userId;
	pageContext.setAttribute("webmailUrl", webmailUrl);
%>
<spring:message code="bbs119" var="bbs119" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/main.css' />">
<script type="text/javascript">
	$(function() {
		$("#Dash").Dashboard({
			columns : 3
		});
	});

	//공지사항 상세조회
	function fn_egov_inqire_notice(nttId, bbsId) {
		if (bbsId == "")
			return false;
		document.frm.nttId.value = nttId;
		document.frm.bbsId.value = bbsId;

		document.frm.action = "<c:url value='/pohangTp/community/BoardControllView.do'/>";
		document.frm.submit();
	}

	//설문조사 상세조회
	function fn_egov_regist_QustnrRespondInfoManage(qestnrId, qestnrTmplatId){
		 var vFrom = document.listForm;
		 vFrom.qestnrId.value = qestnrId;
		 vFrom.qestnrTmplatId.value = qestnrTmplatId;
		 vFrom.action = "<c:url value='/uss/olp/qnn/EgovQustnrRespondInfoManageRegist.do'/>";
		 vFrom.submit();
	}

	function go_adb(){
		document.frm.action = "<c:url value='/sppartners/org/main.do'/>";
		document.frm.submit();
	}
</script>

<form name="frm" action="<c:url value='/pohangTp/community/BoardControll.do'/>" method="post">
	<input type="hidden" name="bbsId" />
	<input type="hidden" name="nttId" value="0" />
</form>

<form name="listForm" action="<c:url value='/uss/olp/qmc/EgovQustnrManageList.do'/>" method="post">
	<input name="qestnrId" type="hidden" value="">
	<input name="qestnrTmplatId" type="hidden" value="">
</form>

<div class="submenu hidden"></div>
<!-- 컨텐츠영역 -->
<div class="contents_wrap mainbg">
	<!-- <div class="subtitle">
		<div class="lbtn hidden"></div>
		<h2>통합 메인</h2>
		<div class="rbtn"></div>
	</div>-->
	<div class="contents">
		<div id="Dash">
			<!-- 회원 -->
			<div class="BoxContents latestknowledgeblock info1">
				<h1 class="BoxTitle info_title">사용자정보</h1>
				<div class="BoxBody">
					<div class="memberview profile">
							<div class="photo">
					<c:if test="${not empty fileId}">
						<img width="120px" src="<c:url value='/imageview.do'/>?fileId=${fileId}">
					</c:if>
					<c:if test="${empty fileId}">
						<img src="<c:url value='/images/pohangTp/main/nophoto.png'/>" alt="">
					</c:if>
					</div>
						<div class="profile_info">
							<p class="name"></p>
							<p class="log">
								<!-- 최근접속 : 2016-06-08 17:16:34 -->
							</p>
							<hr>
							<dl>
								<dt>부서명 :</dt>
								<dd id='orgnztNm'></dd>
								<dt>직급 :</dt>
								<dd id="ofcpsNm"></dd>
								<dt>직책 :</dt>
								<dd id="rspofcNm"></dd>
								<dt>이메일 :</dt>
								<dd id="emailAdres"></dd>
								<dt>연락처 :</dt>
								<dd id="offmTelno"></dd>
							</dl>
							<!-- 직원 검색 -->
							<div class="member_sch">
								<label for="member_sch"></label>
								<input type="text" class="inputText width200" placeholder="직원 검색" id="member_sch" style="cursor:hand;">
								<button class="btn_search width100 bgcolor13" type="button" onclick="javascript:go_adb();">조직도</button>
							</div>
						</div>
					</div>
				</div>
			</div>
			<!-- //회원 -->
			<!-- new -->

			<div class="BoxContents latestknowledgeblock info2">
				<h1 class="BoxTitle info_title">결재함</h1>
				<div class="BoxBody">
				<div class="newbtnbox">
<%-- 				<a href="<c:url value='${webmailUrl }'/>" target="_blank"><div class="newbox01"><span class="boxtitle">새로운 메일</span><span class="boxnum"></span> --%>
<!-- 				</div></a> -->
				<a href="<c:url value='/efd/approval/WaitingList.do'/>"><div class="newbox02"><span class="boxtitle">결재할 문서</span><span class="boxnum">0</span></div></a>
				<a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>"><div class="newbox03"><span class="boxtitle">진행중 문서</span><span class="boxnum">0</span></div></a>
				<a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=2'/>"><div class="newbox04"><span class="boxtitle">업무요청</span><span class="boxnum"></span></div></a>
				<a href="<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>"><div class="newbox05"><span class="boxtitle">휴가</span><span class="boxnum">0</span></div></a>
				<a href="<c:url value='/sppartners/workout/selectWorkoutMyConfmList.do'/>"><div class="newbox06"><span class="boxtitle">외근</span><span class="boxnum">0</span></div></a>
				<a href="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>"><div class="newbox07"><span class="boxtitle">회의실</span><span class="boxnum">0</span></div></a>
				</div>
					<!--div class="newbtnbox">
						<a href="<c:url value='/pohangTp/webmail/webmail.do'/>">
							<div class="latestmail bgcolor02">
								<h2>새로운 메일</h2>
								<span class="badge_b"></span>
							</div>
						</a> <a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>">
							<div class="progressdoc bgcolor03">
								<h2>진행중 문서</h2>
								<span class="badge_b">0</span>
							</div>
						</a> <a href="<c:url value='/efd/approval/WaitingList.do'/>">
							<div class="approvaldoc bgcolor04">
								<h2>결재할 문서</h2>
								<span class="badge_b">0</span>
							</div>
						</a> <a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=2'/>">
							<div class="returndoc bgcolor05">
								<h2>업무요청</h2>
								<span class="badge_b">0</span>
							</div>
						</a>
					</div-->
				</div>
			</div>
			<!-- //new -->
			<!-- 전자문서 최근 게시물 -->
			<div class="BoxContents latestdocblock info3">
				<h1 class="BoxTitle info_title">상신함</h1>
				<a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>"
					class="morebtn" data-toggle="tooltip" data-placement="bottom"
					title="상신함 더보기" style="text-align: left; ">+</a>

				<div class="BoxBody">
					<ul class="mlatestlist mainApprovalList"></ul>
				</div>
			</div>
			<!-- //전자문서 최근 게시물 -->
			<!-- 공지사항 최근 게시물 -->
 			 <div class="BoxContents latestnoticeblock info4">
				<h1 class="BoxTitle info_title">공지사항</h1>
				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000120'/> " class="morebtn" data-html="true" data-toggle="tooltip" data-placement="bottom" title="공지사항<br>더보기">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist">
						<c:forEach items="${resultNoticList220}" var="result" varStatus="status" end="6">
							<li><a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><span class="mlatestlist_title"> <c:out
											value="${result.nttSj}" /></span> <span class="mlatestlist_name"><c:out value="${result.frstRegisterNm}" /></span><span class="mlatestlist_date"><c:out
											value='${result.frstRegisterPnttm }' /></span></a></li>
						</c:forEach>
						<c:if test="${empty resultNoticList220}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</ul>
				</div>
			</div>
			<!-- //공지사항 최근 게시물 -->
			<!-- 메인 달력 -->
			<div class="BoxContents calendarblock info5">
				<h1 class="BoxTitle info_title">
					<div class="maincalendar">
						<div class="calender_s_herder">
							<a href="#" id="previousMonth"><img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전달"></a> <a href="#" id="presentMonth"><strong class="cal_strong"></strong></a> <a href="#"

								id="nextMonth"><img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음달"></a>
							<!-- 오늘 날짜 출력 -->
							<div class="calender_s_today"><c:out value='${calDay }'/></div>
						</div>
					</div>
				</h1>
				<div class="BoxBody">
					<!-- p_schedule 개인스케줄, s_schedule 공유스케줄 -->
					<table class="calender_s" style="table-layout:fixed;">
						<thead>
							<tr>
								<th>SUN</th>
								<th>MON</th>
								<th>TUE</th>
								<th>WED</th>
								<th>THU</th>
								<th>FRI</th>
								<th>SAT</th>
							</tr>
						</thead>
						<tbody></tbody>
					</table>
				</div>
			</div>
			<!-- //메인 달력 -->
			<div class="BoxContents calendartabblock">
				<h1 class="BoxTitle">
					<div class="calendartab">
						<ul id="myTab" class="nav-tabs" role="tablist">
							<li role="presentation" class="active"><a href="#s_schedule" id="s_s_tab" role="tab" data-toggle="tab" aria-controls="s_schedule" aria-expanded="true">공개된 일정</a></li>
							<li role="presentation"><a href="#p_schedule" id="p_s_tab" role="tab" data-toggle="tab" aria-controls="p_schedule" aria-expanded="true">나의 일정</a></li>
						</ul>
					</div>
				</h1>
				<div class="BoxBody">
					<div id="myTabContent" class="tab-content">
						<!-- 공개된 일정 -->
						<div role="tabpanel" class="tab-pane fade in active" id="s_schedule" aria-labelledBy="s_s_tab">
							<p class="select_day"><c:out value='${calYear }'/>.<c:out value='${calMonth+1 }'/>.<c:out value='${calDayOfMonth }'/></p>
							<table class="s_day">
								<tbody></tbody>
							</table>
						</div>
						<!-- //공개된 일정 -->
						<!-- 개인 일정 -->
						<div role="tabpanel" class="tab-pane fade" id="p_schedule" aria-labelledBy="p_s_tab">
							<p class="select_day"><c:out value='${calYear }'/>.<c:out value='${calMonth+1 }'/>.<c:out value='${calDayOfMonth }'/></p>
							<table class="p_day">
								<tbody></tbody>
							</table>
						</div>
						<!-- //개인 일정 -->
					</div>
				</div>
			</div>
			<!-- 지식관리 최근 게시물 -->
			<div class="BoxContents latestknowledgeblock info6">
				<h1 class="BoxTitle info_title">지식함</h1>
				<a href="#" class="morebtn egovComDamPersonal" data-toggle="tooltip"
					data-placement="bottom" title="지식함 더보기">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist egovComDamPersonalList">
					</ul>
				</div>
			</div>
			<!-- //지식관리 최근 게시물 -->
			<!-- 업무보고 -->
			<%-- <div class="BoxContents latestknowledgeblock">
				<h1 class="BoxTitle">업무보고</h1>
				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000121'/>" class="morebtn" data-html="true" data-toggle="tooltip" data-placement="bottom" title="업무보고<br>더보기" style="text-align: left;">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist">
						<c:forEach items="${resultList121}" var="result" varStatus="status" end="6">
							<li><a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><span class="mlatestlist_title"> <c:out
											value="${result.nttSj}" /></span> <span class="mlatestlist_name"><c:out value="${result.frstRegisterNm}" /></span><span class="mlatestlist_date"><c:out
											value='${result.frstRegisterPnttm }' /></span></a></li>
						</c:forEach>
						<c:if test="${empty resultList121}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</ul>
				</div>
			</div> --%>
			<!-- //업무보고 -->
			<!-- 자유게시판 -->
			<%-- <div class="BoxContents latestknowledgeblock">
				<h1 class="BoxTitle">자유게시판</h1>
				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000123'/>" class="morebtn" data-html="true" data-toggle="tooltip" data-placement="bottom" title="자유게시판<br>더보기"
					style="text-align: left;">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist">
						<c:forEach items="${resultNoticList123}" var="result" varStatus="status" end="6">
							<li><a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><span class="mlatestlist_title"> <c:out
											value="${result.nttSj}" /></span> <span class="mlatestlist_name"><c:out value="${result.frstRegisterNm}" /></span><span class="mlatestlist_date"><c:out
											value='${result.frstRegisterPnttm }' /></span></a></li>
						</c:forEach>
						<c:if test="${empty resultNoticList123}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</ul>
				</div>
			</div> --%>
			<!-- //자유게시판 -->
			<!-- 설문조사 최근 게시물 -->
			<%-- <div class="BoxContents latestsurveyblock">
				<h1 class="BoxTitle">설문조사</h1>
				<a href="<c:url value='/uss/olp/qmc/EgovQustnrManageList.do'/>" class="morebtn" data-html="true" data-toggle="tooltip" data-placement="bottom" title="설문조사<br>더보기">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist">
						<c:forEach items="${resultList}" var="resultInfo" varStatus="status" end="6">
							<fmt:parseDate var="qestnrBeginDe" value="${resultInfo.qestnrBeginDe}" pattern="yyyy-MM-dd" />
							<fmt:parseDate var="qestnrEndDe" value="${resultInfo.qestnrEndDe}" pattern="yyyy-MM-dd" />
							<fmt:formatDate var="qestnrBeginDe" value="${qestnrBeginDe}" pattern="yyyy-MM-dd" />
							<fmt:formatDate var="qestnrEndDe" value="${qestnrEndDe}" pattern="yyyy-MM-dd" />
							<li><a href="#" onclick="fn_egov_regist_QustnrRespondInfoManage('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}'); return false;"> <!-- 현재기준 설문기간 체크 --> <c:choose>
										<c:when test="${qestnrBeginDe <= today and qestnrEndDe >= today}">
											<span class="btn_s bgcolor03">진행중</span>
										</c:when>
										<c:otherwise>
											<span class="btn_s bgcolor08">설문종료</span>
										</c:otherwise>
									</c:choose> <span class="mlatestlist_title"><c:out value="${resultInfo.qestnrSj}" /></span> <span class="mlatestlist_date">${resultInfo.qestnrBeginDe}~${resultInfo.qestnrEndDe}</span>
							</a></li>
						</c:forEach>
					</ul>
				</div>
			</div> --%>
			<!-- 설문조사 최근 게시물 -->
			<!-- 업무매뉴얼 -->
			<%-- <div class="BoxContents latestknowledgeblock">
				<h1 class="BoxTitle">노사협의회</h1>
				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000122'/>" class="morebtn" data-toggle="tooltip" data-html="true" data-placement="bottom" title="주간기술동향<br>더보기" style="text-align: left;">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist">
						<c:forEach items="${resultNoticList122}" var="result" varStatus="status" end="6">
							<li><a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><span class="mlatestlist_title"> <c:out
											value="${result.nttSj}" /></span> <span class="mlatestlist_name"><c:out value="${result.frstRegisterNm}" /></span><span class="mlatestlist_date"><c:out
											value='${result.frstRegisterPnttm }' /></span></a></li>
						</c:forEach>
						<c:if test="${empty resultNoticList122}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</ul>
				</div>
			</div> --%>
			<!-- //업무매뉴얼 -->
			<!-- 지식관리 최근 게시물 -->
			<!-- div class="BoxContents latestknowledgeblock">
				<h1 class="BoxTitle">지식관리</h1>
				<a href="#" class="morebtn egovComDamPersonal" data-toggle="tooltip"
					data-placement="top" title="지식관리 더보기">+</a>
				<div class="BoxBody">
					<ul class="mlatestlist egovComDamPersonalList">
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
						<li><a href="#"><span class="mlatestlist_title">제2회 CREATIVE 포항기술장터...</span><span class="mlatestlist_name">기업지원실</span><span class="mlatestlist_date">16.06.08</span></a></li>
					</ul>
				</div>
			</div -->
			<!-- //지식관리 최근 게시물 -->

		</div>
	</div>
</div>


<script type="text/javascript">
$(document).ready(function() {

	/* 직원 검색 */
	$('#member_sch').focus(function() {
		$.post('<c:url value="/sppartners/org/user/selectList.do"/>', '', function(data) {
			var userList = [];
			for (var i = 0, n = data.length; i < n; i++) {
				var user = data[i];
				var info = {data : user.esntlId, data2 : user.emplyrId , value : user.userNm + ' ' + user.orgnztNm + ' ' + user.rspofcNm};
				userList.push(info);
			}

			$('#member_sch').autocomplete({
				autoFocus: true,
				source: userList,
				select: function(event, ui) {
					// 사용자 정보 팝업
					var url = '<c:url value="/sppartners/adb/selectProfile.do?esntlId="/>' + ui.item.data + '&emplyrId=' + ui.item.data2;
					window.open(url, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=620,height=600 resizable=no,toolbar=no,location=no,status=no');
				},
				focus: function( event, ui ) {
					event.preventDefault();
				}
			});
		});
	});

	/* 사용자 정보 조회 */
	(function() {
		var param = 'esntlId='+"<c:out value='${uniqId}'/>";
		$.post('<c:url value="/sppartners/adb/selectProfileJson.do"/>', param, function(user) {
			if( user.loginlog == null ) {
				user.loginlog = '최근접속 : 이력 없음';
			}
			$('.log').text('최근접속 : ' + user.loginlog);
			//최근접속 : 2016-06-08 17:16:34
			$('#ofcpsNm').text(user.ofcpsNm);
			$('#rspofcNm').text(user.rspofcNm);
			$('.footer_rspofcNm').text(user.rspofcNm);
			$('#emailAdres').text(user.systemMail);
			$('#offmTelno').text(user.offmTelno);
			$('.name').text(user.userNm);
			$('.profile_info .name').text( '[' + user.rspofcNm + '] '+  user.userNm);
			$.post('<c:url value="/sppartners/adb/selectAdbDeptParentList.do"/>', 'orgnztId=' + user.orgnztId, function(dept) {
				var deptList = dept.parentDeptList;
				var result = '';
				for (var i = deptList.length - 1; i > -1; i--) {
					var d = deptList[i];
					result += d.orgnztNm + ' ';
				}
				$('#orgnztNm').text(result);
				$('#footer_orgnztNm').text(result);
			});
		});
	})();

	/* 일정 월별 조회 */
	(function() {

		// 이전 달 클릭
		$('#previousMonth').click(function() {
			var searchDate = $('#presentMonth strong').text().split('.');
			var sYear = searchDate[0];
			var sMonth = searchDate[1] - 2;
			if (sMonth < 0) {
				sYear = Number(sYear) - 1;
				sMonth = 11;
			}
			searchMonthList(sYear, sMonth);
		});

		// 다음 달 클릭
		$('#nextMonth').click(function() {
			var searchDate = $('#presentMonth strong').text().split('.');
			var sYear = searchDate[0];
			var sMonth = searchDate[1];
			if (sMonth > 11) {
				sYear = Number(sYear) + 1;
				sMonth = 0;
			}
			searchMonthList(sYear, sMonth);
		});

		// 월별 일정 조회 함수
		searchMonthList();
		function searchMonthList (year, month) {
			if (year == null || month == null) {
				var date = new Date();
				year = date.getFullYear();
				month = date.getMonth();
			}

			var param = 'year=' + year + '&month=' +  month;
			$.post('<c:url value="/cop/smt/sim/EgovIndvdlSchdulManageMonthListJson.do"/>', param, function(data) {

				// 현재 년월의 1일의 요일을 구한다.
				var firstDate = new Date(year, month, 1);
				var firstDay = firstDate.getDay();

				// 현재 년월의 마지막일을 구한다.
				var lastDay = [31,28,31,30,31,30,31,31,30,31,30,31];
				if (year % 4 == 0 && year % 100 != 0 || year % 400 === 0) {
					lastDay[1] = 29;
				}
				var lastDate = lastDay[Number(month)];

				// 현재 월에 필요한 행의 개수를 구한다.
				var row = Math.ceil((firstDay + lastDate) / 7);

				// 달력에 표기되는 일의 초기값
				var html = '';
				var dNum = 1;
				for (var i = 1; i <= row; i++) { // 행 만들기
					html += '<tr>';
					for (var j = 1; j <= 7; j++) { // 열 만들기
						if (i === 1 && j <= firstDay || dNum > lastDate) {
							// row 수에 따라 높이 조절.
							if (row == 5) {
								html += '<td> &nbsp; </td>';
							} else if (row == 6) {
								html += '<td style="height: 44px;"> &nbsp; </td>';
							}
						} else {
							var calDay = "${calDay }";
							var actived = "";
							if( calDay == dNum ) {
								actived = " actived";
							}
							var pUrl = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do?year="+year+"&month="+month+"&day="+dNum+"'/>";

							// row 수에 따라 높이 조절.
							if (row == 5) {
								html += '<td><div class="calender_s_day ' + actived + '"><a href="'+pUrl+'">' + dNum + '</a></div>';
							} else if (row == 6) {
								html += '<td style="height: 44px;"><div class="calender_s_day' + actived + '"><a href="'+pUrl+'">' + dNum + '</a></div>';
							}

							// 내용 넣기.
							var flag = 0;
							var schduleCnt = 0;
							$.each(data, function(k, val) {

								var bgnde = val.schdulBgnde.substring(4, 8);
								var endde = val.schdulEndde.substring(4, 8);

								// month + day 로 날짜 비교
								var useday = dNum;
								if (useday < 10) {
									useday = '0' + useday;
								}

								var usede = Number(month) + 1 + '' + useday;
								if (usede.length < 4) {
									usede = '0' + usede;
								}

								if (usede >= bgnde && usede <= endde) {
									if( schduleCnt < 5 ) {
										var schdulKindCode = val.schdulKindCode;
										if (schdulKindCode == '2') {
											html += '<span class="p_schedule"';
											html += 'title="작성자 : ' + val.userNm + '\n';
											html += '장소 : ' + val.schdulPlace + '\n';
											html += '내용 : ' + val.schdulCn;
											html += '">';
											html += '</span>';
										} else if (schdulKindCode == '1') {
											html += '<span class="s_schedule"';
											html += 'title="작성자 : ' + val.userNm + '\n';
											html += '장소 : ' + val.schdulPlace + '\n';
											html += '내용 : ' + val.schdulCn;
											html += '">';
											html += '</span>';
										} else if (schdulKindCode == '3') {
											html += '<span class="a_schedule"';
											if(val.schdulSe != 'R'){
												html += 'title="작성자 : ' + val.userNm + '\n';
											}else{
												html += 'title="제목 : ' + val.schdulNm + '\n';
											}
											html += '장소 : ' + val.schdulPlace + '\n';
											html += '내용 : ' + val.schdulCn;
											html += '">';
											html += '</span>';
										} else if (schdulKindCode == '4') {
											html += '<span class="w_schedule"';
											html += 'title="작성자 : ' + val.userNm + '\n';
											html += '장소 : ' + val.schdulPlace + '\n';
											html += '내용 : ' + val.schdulCn;
											html += '">';
											html += '</span>';
										}
										if (schdulKindCode != '9') {
											schduleCnt++;
										}
										if (schdulKindCode == '9') {
											if (flag != i) {
												html += '<img src=\'<c:url value="/images/egovframework/com/cop/smt/sim/birth01.png"/>\' alt="생일" title="'+val.schdulCn+'"/>';
												schduleCnt += 2;
											}
											flag = i;
										}
									}
								}
							});

							html += '</td>';
							dNum++;
						}
					}
					html += '</tr>';
				}
				$('.calender_s tbody').html(html);
				month = Number(month) + 1;
				if (month < 10) {
					month = '0' + month;
				}
				$('#presentMonth strong').text(year + '.' + month);
			});
		}
	})();

	/* 일정 일별 조회 */
	(function() {
		// 개인일정
		$.post('<c:url value="/cop/smt/sim/EgovIndvdlSchdulManageDailyListJson.do?schdulKindCode=2"/>', null, function(data) {
			var html = '';
			$.each(data, function(i, val) {
				if( val.schdulKindCode != 9 ) {
					var bgnde = val.schdulBgnde;
					var endde = val.schdulEndde;
					var schdulKindCode = val.schdulKindCode;
					html += '<tr>';
					html += '<td>';
					html += '<span class="stime">' + strToDate(bgnde) + '</span>';
					html += '<span class="etime">' + strToDate(endde) + '</span>';
					html += '</td>';
					html += '<td>';
					if (schdulKindCode == 9) {
						html += '<img src=\'<c:url value="/images/egovframework/com/cop/smt/sim/birth01.png"/>\' alt="생일"/>' + val.userNm;
					} else {
						html += val.schdulNm;
					}
					html += '</td>';
					html += '</tr>';
				}
			});
			$('.p_day tbody').html(html);
		});

		// 부서, 재단일정
		$.post('<c:url value="/cop/smt/sim/EgovIndvdlSchdulManageDailyListJson.do?schdulKindCode=1,3,4"/>', null, function(data) {
			var html = '';
			$.each(data, function(i, val) {
				var bgnde = val.schdulBgnde;
				var endde = val.schdulEndde;
				var schdulKindCode = val.schdulKindCode;
				html += '<tr>';
				/* html += '<td class="alignC">';
				html += val.userNm;
				html += '</td>'; */
				html += '<td>';
				html += '<span class="stime">' + strToDate(bgnde) + '</span>';
				html += '<span class="etime">' + strToDate(endde) + '</span>';
				html += '</td>';
				html += '<td>';
				if (schdulKindCode == 9) {
					html += '<img src=\'<c:url value="/images/egovframework/com/cop/smt/sim/birth01.png"/>\' alt="생일"/>' + val.userNm;
				} else if (schdulKindCode == 4) {
					html += val.schdulNm;
				} else {
					html += '<label title=' + val.codeNm + '>' + '[' + val.userNm + '] ' +  val.codeNm + '</label>';
				}
				html += '</td>';
				html += '</tr>';
			});
			$('.s_day tbody').html(html);
		});

		// 날짜 변환 함수
		function strToDate(param) {
			var year = param.substring(0, 4);
			var month = param.substring(4, 6);
			var day = param.substring(6, 8);
			var hour = param.substring(8, 10);
			var minute = param.substring(10, 12);
			return hour + ':' + minute;
		}
	})();

	/* 지식 정보 관리 조회 */
	(function() {
		$.post('<c:url value="/dam/per/EgovComDamPersonalListJson.do"/>', null, function(data) {
			var html = '';
			$.each(data, function(i, val) {
				html += '<li>';
				html += '<a href="#" knoId="' + val.knoId + '">';
				html += '<span class="mlatestlist_title" style="width: 450px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">' + val.knoNm;
				html += '</span>';
				html += '<span class="mlatestlist_name">' + val.userNm;
				html += '</span>';
				html += '<span class="mlatestlist_date">' + dateToStr(val.lastUpdusrPnttm);
				html += '</span>';
				html += '</a>';
				html += '</li>';
			});
			$('.egovComDamPersonalList').html(html);
		});

		// 지식관리 상세보기
		$('.egovComDamPersonalList').on('click', 'a', function() {
			var knoId = $(this).attr('knoId');
			location.href = '<c:url value="/dam/per/EgovComDamPersonal.do?pageIndex=1&knoId="/>' + knoId + '&knoListKind=1';
		});

		// 지식관리 더보기 버튼 클릭
		$('.egovComDamPersonal').click(function() {
			location.href = '<c:url value="/dam/per/EgovComDamPersonalList.do"/>';
		});

		// 날짜 변환 함수
		function dateToStr (param) {
			var date = new Date(param);
			var year = date.getFullYear() + '';
			var month = date.getMonth() + 1;
			if (month < 10) {
				month = '0' + month;
			}
			var day = date.getDay();
			if (day < 10) {
				day = '0' + day;
			}
			var hour = date.getHours();
			if (hour < 10) {
				hour = '0' + hour;
			}
			var minute = date.getMinutes();
			if (minute < 10) {
				minute = '0' + minute;
			}
			return year.substring(2, 4) + '.' + month + '.' + day;
		}
	})();

	/* 전자결재 카운트 */
	(function() {
		$.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '01'}, function(data) {
			$('.newbox03 .boxnum').html(data);
		});
		$.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '02'}, function(data) {
			$('.newbox02 .boxnum').html(data);
		});
		/* $.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '03'}, function(data) {
			$('.newbox4 .boxnum').html(data);
		}); */
	})();

	/* 전자결재 정보 */
	(function() {
		$.post("<c:url value='/efd/draft/MainApprovalList.do'/>", null, function(data) {
			var html = '';
			$.each(data, function(i, val) {
				if(i < 7){
				switch (val.cnsulSttus) {
				case '01':
					var cnsulSttusNm = '임시저장';
					var cnsulSttusCss = 'bgcolor04';
					var pUrl = "<c:url value='/efd/draft/DraftingModifyView.do'/>";
					break;
				case '02':
					var cnsulSttusNm = '진행중';
					var cnsulSttusCss = 'bgcolor06';
					var pUrl = "<c:url value='/efd/draft/DraftingView.do'/>";
					break;
				case '03':
					var cnsulSttusNm = '반려';
					var cnsulSttusCss = 'bgcolor09';
					var pUrl = "<c:url value='/efd/complete/DraftingView.do'/>";
					break;
				case '04':
					var cnsulSttusNm = '최종승인';
					var cnsulSttusCss = 'bgcolor10';
					var pUrl = "<c:url value='/efd/complete/DraftingView.do'/>";
					break;
				case '05':
					var cnsulSttusNm = '상신대기(수신)';
					var cnsulSttusCss = 'bgcolor05';
					var pUrl = "<c:url value='/efd/draft/DraftingView.do'/>";
					break;
				case '06':
					var cnsulSttusNm = '상신진행(수신)';
					var cnsulSttusCss = 'bgcolor05';
					var pUrl = "<c:url value='/efd/draft/DraftingView.do'/>";
					break;
				default:
					break;
				}

				html += '<li>';
				html += '<a href="#" onclick="location.href=\'' + pUrl + '?cnsulId=' + val.cnsulId + '&cnsulSttus=' + val.cnsulSttus + '\'" >';
				html += '<span class="btn_s_main width90 ' + cnsulSttusCss + '">' + cnsulSttusNm + '</span>';
				html += '<span class="mlatestlist_title" style="width: 50%; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">' + val.cnsulSj + '</span>';
				html += '<span class="mlatestlist_date">' + dateToStr(val.reqstDt) + '</span>';
				html += '</a>';
				html += '</li>';
				}
			});

			$('.mainApprovalList').html(html);
		});
		// 날짜 변환 함수
		function dateToStr (param) {
			var tmp = param.split(' ')[0];
			var year = tmp.split('-')[0];
			var month = tmp.split('-')[1];
			var day = tmp.split('-')[2];
			return year.substring(2, 4) + '.' + month + '.' + day;
		}
	})();

	/* 새메일 개 수 가져오기 */
	/* (function() {
		$.post('<c:url value="/pohangTp/webmail/newMailCount.do"/>', '', function(data) {
			$('.newbox01 .boxnum').text(data);
		});
	})(); */

	/* 업무 요청 */
	(function() {
		$.post("<c:url value='/cop/smt/djm/selectDeptJobCount.do?searchDeptId=2'/>", function(data) {
			$('.newbox04 .boxnum').text(data.totCnt);
		});
	})();

	/* 휴가승인 */
	(function() {
		$.post("<c:url value='/sppartners/vcatnCreat/vcatnConfmListCount.do'/>", function(data) {
			$('.newbox05 .boxnum').text(data.totCnt);
		});
	})();

	/* 외근승인 */
	(function() {
		$.post("<c:url value='/sppartners/workout/workoutConfmTotCntMain.do'/>", function(data) {
			$('.newbox06 .boxnum').text(data.totCnt);
		});
	})();

});

</script>

<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
