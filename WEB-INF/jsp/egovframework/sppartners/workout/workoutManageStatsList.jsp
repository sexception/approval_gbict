<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>외근 통계 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/sppartners/workout/selectWorkoutStatsList.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${workoutVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${workoutVO.pageIndex}">
			<input type="hidden" name="workoutId" value="">
		<div class="fl">
			<select class="selectText width100" name="searchYear">
				<option value="0" >년도</option>
				<option value="${nowYear}" <c:if test="${workoutVO.searchYear eq nowYear }">selected</c:if>>${nowYear}년</option>
				<option value="${nowYear-1}"  <c:if test="${workoutVO.searchYear eq nowYear-1 }">selected</c:if>>${nowYear-1}년</option>
				<option value="${nowYear-2}"  <c:if test="${workoutVO.searchYear eq nowYear-2 }">selected</c:if>>${nowYear-2}년</option>
				<option value="${nowYear-3}"  <c:if test="${workoutVO.searchYear eq nowYear-3 }">selected</c:if>>${nowYear-3}년</option>
				<option value="${nowYear-4}"  <c:if test="${workoutVO.searchYear eq nowYear-4 }">selected</c:if>>${nowYear-4}년</option>
				<option value="${nowYear-5}"  <c:if test="${workoutVO.searchYear eq nowYear-5 }">selected</c:if>>${nowYear-5}년</option>
			</select>
			<select class="selectText width100" name="searchMonth">
				<option value="0">월</option>
				<option value="01" <c:if test="${workoutVO.searchMonth eq '01' }">selected</c:if>>1월</option>
				<option value="02" <c:if test="${workoutVO.searchMonth eq '02' }">selected</c:if>>2월</option>
				<option value="03" <c:if test="${workoutVO.searchMonth eq '03' }">selected</c:if>>3월</option>
				<option value="04" <c:if test="${workoutVO.searchMonth eq '04' }">selected</c:if>>4월</option>
				<option value="05" <c:if test="${workoutVO.searchMonth eq '05' }">selected</c:if>>5월</option>
				<option value="06" <c:if test="${workoutVO.searchMonth eq '06' }">selected</c:if>>6월</option>
				<option value="07" <c:if test="${workoutVO.searchMonth eq '07' }">selected</c:if>>7월</option>
				<option value="08" <c:if test="${workoutVO.searchMonth eq '08' }">selected</c:if>>8월</option>
				<option value="09" <c:if test="${workoutVO.searchMonth eq '09' }">selected</c:if>>9월</option>
				<option value="10" <c:if test="${workoutVO.searchMonth eq '10' }">selected</c:if>>10월</option>
				<option value="11" <c:if test="${workoutVO.searchMonth eq '11' }">selected</c:if>>11월</option>
				<option value="12" <c:if test="${workoutVO.searchMonth eq '12' }">selected</c:if>>12월</option>
			</select>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width100 bgcolor13 xls">엑셀파일저장</button>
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
				<col class="width50"/>
				<col class="width50"/>
				<col class="width100"/>
				<col class="width80"/>
				<col class="width100"/>
				<col class="width50"/>
				<col class="width80"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>소속</th>
					<th>출장자</th>
					<th>일시</th>
					<th>출장지</th>
					<th>출장내용</th>
					<th>출장비</th>
					<th>예산명</th>
				</tr>
				<c:forEach var="resultListInfo" items="${resultList }" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/>
						</td>
						<td>
							${resultListInfo.orgnztNm }
						</td>
						<td>
							${resultListInfo.userNm }
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${resultListInfo.workoutDay }" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/> /
							${resultListInfo.workoutDayBgnde }시 ~ ${resultListInfo.workoutDayEndde }시
						</td>
						<td>
							${resultListInfo.workoutLc}
						</td>
						<td>
							<span style="width:450px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left; display: block;">
							${resultListInfo.workoutDc}
							</span>
						</td>
						<td>
							<c:choose>
								<c:when test="${resultListInfo.workoutCarPoolYn eq 'N'}">
									<c:if test="${resultListInfo.workoutDayEndde - resultListInfo.workoutDayBgnde eq 1}">10.000원</c:if>
									<c:if test="${resultListInfo.workoutDayEndde - resultListInfo.workoutDayBgnde ne 1}">20.000원</c:if>
								</c:when>
								<c:when test="${resultListInfo.workoutCarPoolYn eq 'Y'}">
									0원
								</c:when>
							</c:choose>
						</td>
						<td>
							${resultListInfo.workoutBudget}
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty resultList}">
					<tr>
						<td colspan="8">데이터가 없습니다.</td>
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
	/* 엑셀파일저장 버튼 클릭 */
	$('.xls').click(function() {
	    $('.xls').prop('disabled', true);
	    $('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/excel.do"/>');
	    $('[name=listForm]').submit();
	    setTimeout(function() {
	       $('.xls').prop('disabled', false);
	    }, 6000);
	});

	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		location.href('<c:url value="/sppartners/workout/selectWorkoutStatsList.do?"/>' +  $('[name=listForm]').serialize());
	});

})();

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutStatsList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutStatsList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />