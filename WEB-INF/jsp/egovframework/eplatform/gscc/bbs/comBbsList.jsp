<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<http use-expressions="true"> 
<spring:message code="bbs119" var="bbs119" /> 
<spring:message code="bbs115" var="bbs115" /> 

<script type="text/javascript">

function fn_egov_select_noticeList(pageNo) {
		document.frm.pageIndex.value = pageNo;
		document.frm.action = "<c:url value='/eplatform/gscc/BoardControll.do'/>";
		document.frm.submit();
	}

	function fn_egov_inqire_notice(nttId, bbsId) {
		if (bbsId == "")
			return false; //20150508
		document.frm.nttId.value = nttId;
		document.frm.bbsId.value = bbsId;

		if (bbsId == '<spring:message code="bbs119"/>') {
			document.frm.action = "<c:url value='/eplatform/gscc/context/GoGbictBbsChkPwd.do'/>";
			document.frm.submit();
		} else {
			document.frm.action = "<c:url value='/eplatform/gscc/BoardControllView.do'/>";
			document.frm.submit();
		}

		<c:if test="${empty isAuthenticated}">
		document.frm.action = "<c:url value='/eplatform/gscc/BoardControllView.do'/>";
		document.frm.submit();
		</c:if>
		<c:if test="${isAuthenticated == true}">
		document.frm.action = "<c:url value='/eplatform/gscc/BoardControllView.do'/>";
		document.frm.submit();
		</c:if>
	}

	function writeContent() {

		document.subForm.action = "<c:url value='/eplatform/gscc/BoardControllWrite.do'/>";
		document.subForm.submit();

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
		<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>" />
		<input type="hidden" name="nttId" value="0" />
		<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
		<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
		<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
		<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>" />
		<input name="currentFileCnt" type="hidden" value="<c:out value='${searchVO.currentFileCnt}'/>" />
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
	</form>
	<!-- //게시판 상단 검색 -->
	<div class="space10"></div>
	<!-- 테이블 리스트 -->
	<table class="tablelist">
		<colgroup>
			<col class="width60">
			<col class="width350">
			<col class="width150">
			<col class="width120">
			<col class="width60">
		</colgroup>
		<thead>
			<tr>
				<th>번호</th>
				<th>제목</th>
				<th>작성자</th>
				<th>작성일</th>
				<th>조회수</th>
			</tr>
		</thead>
		<c:forEach var="result" items="${resultList}" varStatus="status">
			<c:if test="${result.bbsId ne bbs115}">
				<tr>
					<!-- <td class="notice"></td> -->
					<td>
						<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
					</td>
					<td class="textleft">
						<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><c:if test="${result.bbsId eq bbs119}">
								<i class="fa fa-lock" aria-hidden="true"></i>&nbsp;</c:if> <c:out value="${result.nttSj}" /></a>
						<c:if test="${result.currentFileCnt > 0}">
							<i class="fa fa-file-o" aria-hidden="true"></i>
						</c:if>
						<c:if test="${result.bbsId eq bbs119}">
							<span class="reply">[${result.cnt}]</span>
						</c:if>
					</td>
					<td>
						<c:out value="${result.frstRegisterNm}" />
					</td>
					<td>
						<c:out value="${result.frstRegisterPnttm}" />
					</td>
					<td>
						<c:out value="${result.inqireCo}" />
					</td>
				</tr>
			</c:if>
			<c:if test="${result.bbsId eq bbs115}">
				<div class="markets">
					<ul>
						<c:forEach var="result" items="${resultList}" varStatus="status">
							<li><a href="javascript:fn_egov_inqire_notice('<c:out value="${result.nttId}"/>');"> <c:import url="/cmm/fms/selectImageFilePhotoView.do" charEncoding="utf-8">
										<c:param name="atchFileId" value="${result.atchFileId}" />
									</c:import> <br> <span class="marketname">[<c:out value="${result.nttSj}" />상가]
								</span> <br> <c:out value="${result.nttSj}" />
							</a></li>
						</c:forEach>
					</ul>
				</div>
				<div class="space10"></div>
			</c:if>
		</c:forEach>
		</tbody>
	</table>
	<form name="subForm" method="post">
		<input type="hidden" name="bbsId" value="<c:out value='${brdMstrVO.bbsId}'/>" />
		<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
		<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
		<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
		<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>" />
	</form>
	<!-- //페이수 최대 5개 -->
	<div class="pageNum">
		<ul class="pagination pagination-sm">
			<ui:pagination paginationInfo="${paginationInfo}" type="image" jsFunction="fn_egov_select_noticeList" />
		</ul>
	</div>
	<!-- 관리자일 경우만 보여짐 -->
	<c:if test="${isAuthenticated eq 'true'}">
		<div class="btngroup fright">
			<button type="button" class="btn01 bgcolor01" onClick="javascript:writeContent()">등록</button>
		</div>
	</c:if>

</div>