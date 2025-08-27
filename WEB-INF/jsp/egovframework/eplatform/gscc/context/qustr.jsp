<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring"%>
<%@ taglib uri="http://egovframework.gov/ctl/ui" prefix="ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />  

<script type="text/javaScript" language="javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function linkPage(pageNo) {
		document.listForm.pageIndex.value = pageNo;
		document.listForm.action = "<c:url value='/eplatform/gscc/context/qustr.do'/>";
		document.listForm.submit();
	}

	/* ********************************************************
	 * 검색 함수
	 ******************************************************** */
	function fn_egov_search_QustnrManage() {
		var vFrom = document.listForm;

		vFrom.action = "<c:url value='/eplatform/gscc/context/qustr.do'/>";
		vFrom.submit();

	}

	/* ********************************************************
	 * 선택한 설문지정보 -> 설문문항 바로가기
	 ******************************************************** */
	function fn_egov_regist_QustnrRespondInfoManage(qestnrId, qestnrTmplatId, qestFlag) {
		 if(!qestFlag) 
		 {
			alert("설문기간이 지났습니다.");
			return;
		 }
		document.getElementById("qestnrId").value = qestnrId;
		document.getElementById("qestnrTmplatId").value = qestnrTmplatId;
		document.listForm.action = "<c:url value='/eplatform/gscc/context/qustrRegist.do'/>";
		document.listForm.submit();
	}

	/* ********************************************************
	 * 선택한 전체 통계보기
	 ******************************************************** */
	function fn_egov_statistics_QustnrRespondInfoManage(qestnrId, qestnrTmplatId) {

		document.getElementById("qestnrId").value = qestnrId;
		document.getElementById("qestnrTmplatId").value = qestnrTmplatId;
		document.listForm.action = "<c:url value='/uss/olp/qnn/EgovQustnrRespondInfoManageStatistics.do'/>";
		document.listForm.submit();
	}
	function goQustrManager() {
		var w = 950;
		var h = 500;

		var LeftPosition = (screen.width - w) / 2;
		var TopPosition = (screen.height - h) / 2;

		window.open("<c:url value='/uss/olp/EgovMain.do' />", "설문조사 관리", "width=" + w + ", height=" + h + ",top=" + TopPosition + ", left=" + LeftPosition);
	}
</script>
<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/" />
<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/" />
<%-- <link type="text/css" rel="stylesheet" href="${CssUrl}com.css"> --%>
<%-- <link type="text/css" rel="stylesheet" href="${CssUrl}button.css"> --%>
<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>설문조사</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
			<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">설문조사</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<!-- 게시판 상단 검색 -->
					<form name="frm" action="<c:url value='/eplatform/gscc/context/qustr.do'/>" method="post">

						<div class="bsch fright">



							<select name="searchCondition" class="width100" title="검색조건선택">
								<option value='QUSTNR_SJ' <c:if test="${searchVO.searchCondition == 'QUSTNR_SJ'}">selected</c:if>>제목</option>
								<option value='FRST_REGISTER_ID' <c:if test="${searchVO.searchCondition == 'FRST_REGISTER_ID'}">selected</c:if>>작성자</option>
							</select>

							<input type="text" name="searchKeyword" class="width230" placeholder="검색어 입력" value='<c:out value="${searchVO.searchKeyword}"/>'>
							<button type="button" class="btn02 bgcolor01" onclick="javascript:document.frm.submit()">검색</button>
						</div>
					</form>
					<!-- //게시판 상단 검색 -->
					<div class="space10"></div>
					<!-- 테이블 리스트 -->
					<form name="listForm">
						<table class="tablelist">
							<colgroup>
								<col class="width60">
								<col class="width520">
								<col class="width200">
								<col class="width100">
								<col class="width120">
							</colgroup>
							<thead>
								<tr>
									<th>번호</th>
									<th>제목</th>
									<th>설문기간</th>
									<th>작성자</th>
									<th>작성일</th>
								</tr>
							</thead>
							<tbody>
								<c:set var="qestFlag" value="true" />
								<c:forEach items="${resultList}" var="resultInfo" varStatus="status">
									<tr>
										<td>
											<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
										<td class="textleft">
										
											<fmt:parseDate var="qestnrBeginDe" value="${resultInfo.qestnrBeginDe}" pattern="yyyy-MM-dd" />
											<fmt:parseDate var="qestnrEndDe" value="${resultInfo.qestnrEndDe}" pattern="yyyy-MM-dd" />
											<fmt:formatDate var="qestnrBeginDe" value="${qestnrBeginDe}" pattern="yyyy-MM-dd" />
											<fmt:formatDate var="qestnrEndDe" value="${qestnrEndDe}" pattern="yyyy-MM-dd" />
											
											<!-- 현재기준 설문기간 체크 -->
											<c:choose>
											    <c:when test="${qestnrBeginDe <= today and qestnrEndDe >= today}">
											        <c:set var="qestFlag" value="true" />
											    </c:when>
											    <c:otherwise>
											        <c:set var="qestFlag" value="false" />
											    </c:otherwise>
											</c:choose>
										
											<a href="#" onclick="fn_egov_regist_QustnrRespondInfoManage('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}', ${qestFlag}); return false;" title="${resultInfo.qestnrSj }"> 
												<c:choose>
													<c:when test="${fn:length(resultInfo.qestnrSj) > 32}">
														<c:out value="${fn:substring(resultInfo.qestnrSj,0,32)}" />....
        							   			</c:when>
													<c:otherwise>
														<c:out value="${resultInfo.qestnrSj}" />
													</c:otherwise>
												</c:choose>
											</a>
										</td>
										<td class="lt_text3" nowrap>${resultInfo.qestnrBeginDe}~${resultInfo.qestnrEndDe}</td>
										<!--td class="lt_text3" nowrap>
												<a href="#LINK" onClick="fn_egov_statistics_QustnrRespondInfoManage('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}')">보기</a>
											</td-->
										<td class="lt_text3" nowrap>${resultInfo.frstRegisterNm}</td>
										<td class="lt_text3" nowrap>${resultInfo.frstRegisterPnttm}</td>
										<!--<td class="lt_text3" nowrap>${fn:substring(resultInfo.frstRegisterPnttm, 0, 10)}</td>-->
									</tr>
								</c:forEach>
							</tbody>
						</table>
						<input name="qestnrId" id="qestnrId" type="hidden" value="">
						<input name="qestnrTmplatId" id="qestnrTmplatId" type="hidden" value="">
						<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>">
					</form>
					<!-- //페이수 최대 5개 -->
					<div class="pageNum">
						<ul class="pagination pagination-sm">
							<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
						</ul>
					</div>
					<!-- 관리자일 경우만 보여짐 -->
					<c:if test="${isAuthenticated eq true}">
						<div class="btngroup fright">
							<button type="button" class="btn01 bgcolor01" onClick="goQustrManager()">등록</button>
						</div>
					</c:if>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />