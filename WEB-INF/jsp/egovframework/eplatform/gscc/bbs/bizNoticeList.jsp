<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<script type="text/javascript">

function fn_egov_select_noticeList(pageNo) {
	document.frm.pageIndex.value = pageNo;
	document.frm.action = "<c:url value='/eplatform/gscc/BoardControll.do'/>";
	document.frm.submit();
}

function fn_egov_inqire_notice(nttId, bbsId) {
	 if(bbsId == "") return false; //20150508
	document.subForm.nttId.value = nttId;
	document.subForm.bbsId.value = bbsId;
	document.subForm.action = "<c:url value='/eplatform/gscc/BoardControllView.do'/>";
	document.subForm.submit();
}

function writeContent()
{
	document.frm.action = "<c:url value='/eplatform/gscc/BoardControllWrite.do'/>";
	document.frm.submit();
}
</script>

<div class="subcontents">
		<!-- 전체 게시물 수와 쪽번호 -->
		<div class="fleft totalpage">
			총 : <span class="currentnum">${paginationInfo.totalRecordCount}</span>건, 쪽번호 : <span class="currentnum">${paginationInfo.currentPageNo}</span> / ${paginationInfo.totalPageCount}
		</div>
		<!-- //전체 게시물 수와 쪽번호 -->
		<!-- 게시판 상단 검색 -->
		<form name="frm" action="<c:url value='/eplatform/gscc/BoardControll.do'/>" method="post">
			<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
			<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>" />
			<input type="hidden" name="nttId" value="0" />
			<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
			<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
			<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
			<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>" />
			<div class="bsch fright">
				<select name="searchCnd" class="width100" title="검색조건선택">
					<option value="0" <c:if test="${searchVO.searchCnd == '0'}">selected="selected"</c:if>>전체</option>
					<option value="1" <c:if test="${searchVO.searchCnd == '1'}">selected="selected"</c:if>>제목</option>
					<option value="2" <c:if test="${searchVO.searchCnd == '2'}">selected="selected"</c:if>>작성자</option>
					<option value="3" <c:if test="${searchVO.searchCnd == '3'}">selected="selected"</c:if>>내용</option>
				</select> 
				<input type="text" name="searchWrd" class="width230" placeholder="검색어 입력" value='<c:out value="${searchVO.searchWrd}"/>'> 
				<button type="button" class="btn02 bgcolor01" onclick="fn_egov_select_noticeList('1'); return false;">검색</button>
			</div>
			<!-- //게시판 상단 검색 -->
			<div class="schline"></div>
			<!-- 게시판 별 검색 옵션 -->
			<div class="bsch2 fright">
				<select class="width100" name="searchStateTp">
					<option value="1" <c:if test="${searchVO.searchStateTp == '1'}">selected="selected"</c:if>>상태</option>
					<option value="2" <c:if test="${searchVO.searchStateTp == '2'}">selected="selected"</c:if>>전체</option>
					<option value="3" <c:if test="${searchVO.searchStateTp == '3'}">selected="selected"</c:if>>접수중</option>
					<option value="4" <c:if test="${searchVO.searchStateTp == '4'}">selected="selected"</c:if>>완료</option>
				</select>
				&nbsp;&nbsp; 사업기간
				<input type="text" class="width100" name="searchBgnDe" value="${searchVO.searchBgnDe}">&nbsp;
				<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.frm, document.frm.searchBgnDe);">
					<i id="calImg" class="fa fa-calendar-check-o"></i>
				</a>
			     ~
				<input type="text" class="width100" name="searchEndDe" value="${searchVO.searchEndDe}">&nbsp;
				<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.frm, document.frm.searchEndDe);">
			    	<i id="calImg" class="fa fa-calendar-check-o"></i>
		        </a> &nbsp;&nbsp;
				<button type="button" class="btn02 bgcolor01" onclick="fn_egov_select_noticeList('1'); return false;">사업기간검색</button>
			</div>
		</form>
		<!-- //게시판 별 검색 옵션 -->
		<div class="space10"></div>
		<!-- 상태값 진행중일 경우 class="state01" 완료일 경우 class="state02" -->
		<table class="tablelist">
			<colgroup>
				<col class="width80">
				<col class="width350">
				<col class="width90">
				<col class="width250">
				<col class="width150">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>제목</th>
					<th>상태</th>
					<th>사업기간</th>
					<th>작성자</th>
					<th>작성일</th>
				</tr>
			</thead>
			<tbody>
				<!-- 컬럼 반복 영역-->
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" /></td>
						<td class="textleft">
							<a href="#"  onclick="fn_egov_inqire_notice('${result.nttId}', '${result.bbsId}');"><c:out value="${result.nttSj}" /></a>
							<c:if test="${result.currentFileCnt > 0}">
								<i class="fa fa-file-o" aria-hidden="true"></i>
							</c:if>
						</td>
						<td>
							<c:if test="${result.stateTp eq '1'}"><span class="state01">접수중</span></c:if>
							<c:if test="${result.stateTp eq '2'}"><span class="state02">완료</span></c:if>
						</td>
						<td>
							<fmt:parseDate var="businessStartDt" value="${result.businessStartDt}" pattern="yyyyMMdd" />
							<fmt:parseDate var="businessEndDt" value="${result.businessEndDt}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${businessStartDt}" pattern="yyyy.MM.dd" />
							-
							<fmt:formatDate value="${businessEndDt}" pattern="yyyy.MM.dd" />
						</td>
						<td><c:out value="${result.frstRegisterNm}"/></td>
						<td><c:out value="${result.frstRegisterPnttm}"/></td>
						
					</tr>
				</c:forEach>
			</tbody>
		</table>        
        <form name="subForm" method="post" action="<c:url value='/cop/bbs${prefix}/selectBoardArticle.do'/>">
		<input type="hidden" name="bbsId" value="<c:out value='${result.bbsId}'/>" />
		<input type="hidden" name="nttId"  value="<c:out value="${result.nttId}"/>" />
		<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
		<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
		<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
		<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>"/>
	</form>
				<!-- //등록된 데이터가 없을 경우 -->
	<div class="pageNum">
		<ul class="pagination pagination-sm">
			<ui:pagination paginationInfo="${paginationInfo}" type="image" jsFunction="fn_egov_select_noticeList" />
		</ul> 
	</div>
	
	<!-- 관리자일 경우만 보여짐 -->
    <c:if test="${isAuthenticated eq true}"> 
	    <div class="btngroup fright">
	        <button type="button" class="btn01 bgcolor01" onClick="writeContent()">등록</button>
	  	 </div>
  	 </c:if>
</div>

