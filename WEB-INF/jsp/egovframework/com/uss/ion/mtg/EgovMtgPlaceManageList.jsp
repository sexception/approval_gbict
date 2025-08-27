<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의실관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>" method="post">
		<div class="fl">
			<input type="text" class="inputText fl width200" name="searchKeyword" onkeydown="javascript:fncSearchEnter();" value="<c:out value="${mtgPlaceManageVO.searchKeyword }"/>" placeholder="검색어 입력"/>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSelectMtgPlaceManageList('1'); return false;"><spring:message code="button.inquire" /></button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncInsertMtgPlace(); return false;"><spring:message code="button.create" /></button>
		</div>
		<input type="hidden" name="mtgPlaceId">
		<input type="hidden" name="pageUnit" value="${mtgPlaceManageVO.pageUnit }" />
		<input type="hidden" name="pageIndex" value="<c:if test="${empty mtgPlaceManageVO.pageIndex }">1</c:if><c:if test="${!empty mtgPlaceManageVO.pageIndex }"><c:out value='${mtgPlaceManageVO.pageIndex}'/></c:if>">
		<input type="hidden" name="searchCondition" value="1">
		</form>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
			<div class="page">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${mtgPlaceManageVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${mtgPlaceManageVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${mtgPlaceManageVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${mtgPlaceManageVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${mtgPlaceManageVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50"/>
				<col class="widthauto"/>
				<col class="width150"/>
				<col class="width100"/>
				<col class="width150"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>회의실</th>
					<th>개방시간</th>
					<th>수용인원</th>
					<th>위치</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="mtgPlaceManage" items="${mtgPlaceManageList}" varStatus="status">
				<tr>
					<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
					<td class="alignL">
					<form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceManage.do'/>">
						<input type="hidden" name="mtgPlaceId"  value="<c:out value="${mtgPlaceManage.mtgPlaceId}"/>">
						<a href="#" onclick="fncSelectMtgPlaceManage('<c:out value="${mtgPlaceManage.mtgPlaceId}"/>'); return false;"><c:out value="${mtgPlaceManage.mtgPlaceNm}"/></a>
					</form>
					</td>
					<td><c:out value="${mtgPlaceManage.opnBeginTm}"/> ~ <c:out value="${mtgPlaceManage.opnEndTm}"/></td>
					<td><c:out value="${mtgPlaceManage.aceptncPosblNmpr}"/>명</td>
					<td><c:out value="${mtgPlaceManage.mtgPlaceTemp3}"/> <c:out value="${mtgPlaceManage.lcDetail}"/></td> 
				</tr>
				</c:forEach>
				<c:if test="${empty mtgPlaceManageList}">
					<tr>
						<td colspan="5">데이터가 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>

	<!-- //페이징 시작-->
	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
	<!-- //페이징 끝-->

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">

/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
   	document.listForm.submit();
}

/*설명 : 회의실  목록 조회 */
function fncSelectMtgPlaceManageList(pageNo){
    document.listForm.searchCondition.value = "1";
    document.listForm.pageIndex.value = pageNo;
    document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
    document.listForm.submit();
}

/*설명 : 회의실 상세조회 */
function fncSelectMtgPlaceManage(mtgPlaceId) {
    document.listForm.mtgPlaceId.value = mtgPlaceId;
    document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManage.do'/>";
    document.listForm.submit();   
}
/*설명 : 회의실 신규등록 화면 호출 */
function fncInsertMtgPlace() {
	if(document.listForm.pageIndex.value == "") {
		document.listForm.pageIndex.value = 1;
	} 
    document.listForm.action = "<c:url value='/uss/ion/mtg/insertViewMtgPlace.do'/>";
    document.listForm.submit(); 
}
/*설명 : 회의실 목록 페이지 조회 */
function linkPage(pageNo){
    document.listForm.searchCondition.value = "1";
    document.listForm.pageIndex.value = pageNo;
    document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
    document.listForm.submit();
}
/*설명 : 회의실 목록 조회 enter키 처리 */
function press() {
    if (event.keyCode==13) {
    	fncSelectMtgPlaceManageList('1');
    }
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
