<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<% request.setCharacterEncoding("UTF-8"); %> 

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />
<meta http-equiv="content-type" content="text/html; charset=utf-8">
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>외근 등록 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" id="listForm" action="<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${workoutVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${workoutVO.pageIndex}">
			<input type="hidden" name="workoutId" value="">
		<div class="fl">
			<select class="selectText width100" name="searchCondition">
				<option value="0" <c:if test="${workoutVO.searchCondition eq '0'}">selected</c:if>>전체</option>
				<option value="1" <c:if test="${workoutVO.searchCondition eq '1'}">selected</c:if>>출장내용</option>
				<option value="2" <c:if test="${workoutVO.searchCondition eq '2'}">selected</c:if>>등록자</option>
			</select>
			<input type="text" class="inputText width200" name="searchKeyword" placeholder="검색어 입력" onkeydown="javascript:fncSearchEnter();" value="${workoutVO.searchKeyword}"/>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
		</div>
		</form>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
		<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
		<div class="page"> 목록 
			<a href="#" onclick="fncPageUnit(20);" <c:if test="${workoutVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
			| <a href="#" onclick="fncPageUnit(40);" <c:if test="${workoutVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
			| <a href="#" onclick="fncPageUnit(60);" <c:if test="${workoutVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
			| <a href="#" onclick="fncPageUnit(80);" <c:if test="${workoutVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
			| <a href="#" onclick="fncPageUnit(100);" <c:if test="${workoutVO.pageUnit eq 100 }">class="actived"</c:if>>100</a> </div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width50"/>
				<col class="width300"/>
				<col class="width80"/>
				<col class="width80"/>
				<col class="width80"/>
				<col class="width80"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>출장내용</th>
					<th>등록자</th>
					<th>결재상태</th>
					<th>결재상태</th>
					<th>등록일</th>
				</tr>
				<c:forEach var="resultListInfo" items="${resultList }" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/>
						</td>
						<td>
							<a href="#" workoutId="${resultListInfo.workoutId}">
								<span style="width:450px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left; display: block;">
								${resultListInfo.workoutDc}
								</span>
							</a>
						</td>
						<td>
							${resultListInfo.userNm}
						</td>
	
						<td>
							<button type="button" workoutLc="${resultListInfo.workoutLc }" esntlId="${resultListInfo.esntlId}" workoutDc="${resultListInfo.workoutDc}" workoutDay="${resultListInfo.workoutDay }" workoutDayBgnde="${resultListInfo.workoutDayBgnde }" workoutDayEndde="${resultListInfo.workoutDayEndde }"  workoutUserId="${resultListInfo.workoutUserId}" workoutId="${resultListInfo.workoutId}" class="btn_search width50 bgcolor13 confm">승인</button>
							<button type="button" workoutUserId="${resultListInfo.workoutUserId}" workoutId="${resultListInfo.workoutId}" class="btn_search width50 bgcolor13 return">반려</button>
						</td>
						
						<td>
							<c:choose>
								<c:when test="${resultListInfo.sanctnSttus eq 02}">
									<div class="btn_s bgcolor04 ">결재대기</div>
								</c:when>
								<c:when test="${resultListInfo.sanctnSttus eq 03}">
									<div class="btn_s bgcolor06">반려</div>
								</c:when>
								<c:when test="${resultListInfo.sanctnSttus eq 04}">
									<div class="btn_s bgcolor07">최종승인</div>
								</c:when>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${resultListInfo.frstRegisterPnttm }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/>
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty resultList}">
					<tr>
						<td colspan="5">데이터가 없습니다.</td>
					</tr>
				</c:if>
			</thead>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_Num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {
	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		location.href = "<c:url value='/sppartners/workout/insertViewWorkoutManage.do'/>";
	});

	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		location.href('<c:url value="/sppartners/workout/selectWorkoutManageList.do?"/>' +  $('[name=listForm]').serialize());
	});

	/* 상세조회 */
	$('.tablelist').on('click', 'a', function() {
		var workoutId = $(this).attr('workoutId');
		$('[name=workoutId]').val(workoutId);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/selectViewWorkoutManage.do"/>');
		$('[name=listForm]').submit();
	});
})();
/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>";
	document.listForm.submit();
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>";
	document.listForm.submit();
}

/* 승인 버튼 클릭 */
$('.confm').click(function() {
	if(confirm("승인하시겠습니까?")){
		var workoutId = $(this).attr('workoutId');
		var workoutUserId = $(this).attr('workoutUserId');
		var workoutDay = $(this).attr('workoutDay');
		var workoutDayBgnde = $(this).attr('workoutDayBgnde');
		var workoutDayEndde = $(this).attr('workoutDayEndde');
		var workoutDc = $(this).attr('workoutDc');
		var esntlId = $(this).attr('esntlId');
		var workoutLc = $(this).attr('workoutLc');
		$('[name=workoutId]').val(workoutId);
		$('[name=workoutUserId]').val(workoutUserId);
		$('[name=workoutDay]').val(workoutDay);
		$('[name=workoutDayBgnde]').val(workoutDayBgnde);
		$('[name=workoutDayEndde]').val(workoutDayEndde);
		$('[name=workoutDc]').val(workoutDc);
		$('[name=esntlId]').val(esntlId);
		$('[name=workoutLc]').val(workoutLc);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutConfm.do"/>');
		$('[name=listForm]').submit();
	}
});

/* 반려 버튼 클릭 */
$('.return').click(function() {
	if(confirm("반려하시겠습니까?")){
		var workoutId = $(this).attr('workoutId');
		var workoutUserId = $(this).attr('workoutUserId');
		$('[name=workoutId]').val(workoutId);
		$('[name=workoutUserId]').val(workoutUserId);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutReturn.do"/>');
		$('[name=listForm]').submit();
	}
});
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />