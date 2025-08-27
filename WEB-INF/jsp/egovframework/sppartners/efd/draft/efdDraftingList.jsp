<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>">

<!-- <link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>"> -->
<script type="text/javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo){
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/efd/draft/DraftingList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리 
	 ******************************************************** */
	function fncSearch(){
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/draft/DraftingList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 기안작성 버튼.
	 ******************************************************** */
	function DraftingRegistView(){
		document.frmRegistView.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fncDetail(id){
		document.frmList.action = "<c:url value='/efd/draft/DraftingView.do'/>";
		document.frmList.cnsulId.value = id;
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.frmList.pageUnit.value = unit;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/draft/DraftingList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 등록화면 처리 
	 ******************************************************** */
	function fncRegist(){
		document.frmList.action = "<c:url value='/efd/draft/DraftingRegistView.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	* 결재이력 모달 팝업창
	******************************************************** */
	function fncPopApprovalHistory(cnsulId, cmd) {
		var pUrl = "<c:url value='/popup/popApprovalHistory.do'/>";
		pUrl += "?cnsulId=" + cnsulId;
		if( cmd != '' ) {
			pUrl += "&cmd=" + cmd;
		}
		window.open(pUrl, 'proceedingHistory', 'scrollbars=yes,menubar=no,left=200,top=200,width=700,height=380, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 후열처리 콜백함수 
	 ******************************************************** */
	function fncPostApproval(cnsulId, sanctnHistId, sanctnerId, sanctnOrdr){
		var frm = jQuery('form[name="frmList"]');
		frm.attr('action', "<c:url value='/efd/approval/WaitingView.do'/>");
		frm.find('input[name="cmd"]').val("P");
		frm.find('input[name="cnsulId"]').val(cnsulId);
		frm.find('input[name="sanctnHist.sanctnHistId"]').val(sanctnHistId);
		frm.find('input[name="sanctnHist.sanctnerId"]').val(sanctnerId);
		frm.find('input[name="sanctnHist.sanctnOrdr"]').val(sanctnOrdr);
		frm.submit();
	}
	/* ********************************************************
	 * 이전 상세화면 처리 
	 ******************************************************** */
	function fncPreDetail(id){
		/* document.frmList.action = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		document.frmList.documentId.value = id;
	   	document.frmList.submit(); */
		var pUrl = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		if (id != null) {
			pUrl += '?documentId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
</script>

<!-- 기안작성 영역  -->
<form name="frmRegistView" action="<c:url value='/efd/draft/DraftingRegistView.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="20" />
	<input type="hidden" name="pageIndex" value="1" />
	<input type="hidden" name="cnsulSttus" value="02"/>
</form>

<!-- 컨텐츠영역 -->
<form name="frmList" action="<c:url value='/efd/draft/DraftingList.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="cnsulId" />
	<input type="hidden" name="sanctnHist.sanctnHistId" />
	<input type="hidden" name="sanctnHist.sanctnerId" />
	<input type="hidden" name="sanctnHist.sanctnOrdr" />
	<input type="hidden" name="cmd" />
	<input type="hidden" name="cnsulSttus" value="${cnsulVO.cnsulSttus }"/>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>기안문서</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<!-- <div class="fl">
			<button type="button" class="btn" onClick="fncRegist();">등록</button>
		</div> -->
		<div class="fl">
			<select class="selectText fl width150" name="docFormId">
				<option value="">문서양식 전체</option>
				<c:forEach var="docForm" items="${docFormList }">
					<option value="${docForm.docFormId}" <c:if test="${docForm.docFormId eq cnsulVO.docFormId }"> selected</c:if>>${docForm.formSj }</option>
				</c:forEach>
			</select>
			<!--  <select class="selectText width100" name="searchCondition">-->
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${cnsulVO.searchCondition eq 0 }"> selected</c:if>>전체</option>
				<option value="1" <c:if test="${cnsulVO.searchCondition eq 1 }"> selected</c:if>>제목</option>
				<option value="2" <c:if test="${cnsulVO.searchCondition eq 2 }"> selected</c:if>>작성자</option>
			</select> 
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${cnsulVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width80 bgcolor13" onclick="DraftingRegistView();">기안작성</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${cnsulVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${cnsulVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${cnsulVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${cnsulVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${cnsulVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list table_list_n" style="table-layout:fixed">
			<colgroup>
				<col class="width50">
				<col class="width100">
				<col class="width130">
				<col class="widthauto">
				<col class="width120">
				<col class="width70">
				<col class="width150">
				<%-- <col class="width80"> --%>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>결재상태</th>
					<th>문서양식</th>
					<th>제목</th>
					<th>상신일</th>
					<th>작성자</th>
					<th>부서</th>
					<!-- <th>결재이력</th> -->
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${draftList }" varStatus="status">
					<c:choose>
						<c:when test="${fn:substring(item.cnsulId, 0, 1) eq 'C'}">
							<tr class="slidelist">
								<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
								<td>
									<c:set var="confmCnt" value="0"/>
									<c:forEach var="history" items="${item.historyList }">
										<c:if test="${not empty history.SANCTNER_ID and not empty history.CONFM_TY_NM}">
											<c:set var="confmCnt" value="${confmCnt +1 }"/>
										</c:if>
									</c:forEach>
									<c:choose>
										<c:when test="${confmCnt eq 0 }"><div class="btn_s_c width90 bgcolor07">결재대기</div></c:when>
										<c:when test="${item.cnsulSttus eq 02 }"><div class="btn_s_c width90 bgcolor06">진행중</div></c:when>
										<c:when test="${item.cnsulSttus eq 03 }"><div class="btn_s_c width90 bgcolor09">반려</div></c:when>
										<c:when test="${item.cnsulSttus eq 05 }"><div class="btn_s_c width90 bgcolor05">상신대기(수신)</div></c:when>
										<c:when test="${item.cnsulSttus eq 06 }"><div class="btn_s_c width90 bgcolor05">상신진행(수신)</div></c:when>
										<c:otherwise><div class="btn_s_c width90 bgcolor10">최종승인</div></c:otherwise>
									</c:choose>
								</td>
								<td>${item.docFormVO.formSj }</td>
								<td class="alignL"><a href="#" onclick="fncDetail('${item.cnsulId }')">${item.cnsulSj }</a></td>
								<td>
									<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
									<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
								</td>
								<td>${item.loginVO.name }</td>
								<c:if test="${not empty item.applcntdeptName}">
									<td>${item.applcntdeptName }</td>
								</c:if>
								<c:if test="${empty item.applcntdeptName}">
									<td>${item.loginVO.orgnztNm }</td>
								</c:if>
							</tr>
							<tr class="slidehidden">
					            <td colspan="7">
					            <div class="approvalbox">
									<p><span>문서 :</span>${item.docFormVO.formSj }</p>
					                <p style=" overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;"><span>제목 :</span>${item.cnsulSj }</p>
					                <p><span>작성 :</span>${item.loginVO.name }</p>
								</div>
					            <c:forEach var="history" items="${item.historyList }">
					            	<c:if test="${history.SANCTN_TY_NM ne '기안자' and history.SANCTN_TY_NM ne '참조자' }">
										<div class="arrow"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i></div>
										<div class="approvalbox">
											<p>[${history.SANCTN_TY_NM }]${history.USER_NM }&nbsp;</p>
											<p>
												${history.CONFM_TY_NM } ${history.AGENT_USER_NM }
												<c:if test="${item.cnsulSttus eq 02 and history.ISPOST eq 'TRUE' }">
													<button type="button" class="btn" onclick="fncPostApproval('${history.CNSUL_ID }', '${history.SANCTN_HIST_ID }', '${history.SANCTNER_ID }', '${history.SANCTN_ORDR }');">후열</button>
												</c:if>
												&nbsp;
											</p>
											<p>
												<c:if test="${not empty history.CONFM_TY_NM }">
													<fmt:parseDate var="dateString" value="${history.SANCTN_DT }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
													<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd HH:mm"/>
												</c:if>&nbsp;
											</p>
										</div>
					            	</c:if>
					            </c:forEach>
								</td>
							</tr>
						</c:when>
						<c:otherwise>
							<tr>
								<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
								<td><div class="btn_s_c bgcolor07">최종승인</div></td>
								<td>${item.docFormVO.formSj }</td>
								<td class="alignL"><a href="#" onclick="fncPreDetail('${item.cnsulId}')">${item.cnsulSj }</a></td>
								<td>
									<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
									<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
								</td>
								<td>${item.loginVO.name }</td>
								<c:if test="${not empty item.applcntdeptName}">
									<td>${item.applcntdeptName }</td>
								</c:if>
								<c:if test="${empty item.applcntdeptName}">
									<td>${item.loginVO.orgnztNm }</td>
								</c:if>
							</tr>
						</c:otherwise>
					</c:choose>
				</c:forEach>
				
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty draftList}">
					<tr> 
						<td colspan="7">
							<spring:message code="common.nodata.msg" />
						</td>
					</tr>   	          				 			   
				</c:if>
			</tbody>
		</table>
		

		
	</div>
	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />