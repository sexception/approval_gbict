<%@page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@page import="java.util.List"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO loginVO = (LoginVO) session.getAttribute("loginVO");
	List<AdbCts> adbCtsList = loginVO.getAdbCtsList();
	StringBuffer sb = new StringBuffer();
	for (AdbCts adbCts : adbCtsList) {
		sb.append(adbCts.getCtsEsntlId()).append(",");
	}
	pageContext.setAttribute("adbCtsList", sb.toString());
%>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>외근 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${workoutVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${workoutVO.pageIndex}">
			<input type="hidden" name="workoutId" value="">
			<input type="hidden" name="workoutUserId" value="">
			<input type="hidden" name="workoutDay" value="">
			<input type="hidden" name="workoutDayBgnde" value="">
			<input type="hidden" name="workoutDayEndde" value="">
			<input type="hidden" name="workoutDc" value="">
			<input type="hidden" name="esntlId" value="">
			<input type="hidden" name="workoutLc" value="">
		<div class="fl">
			<select class="selectText fl width150" name="searchYear">
				<option value="0" >년도</option>
				<option value="${nowYear}" <c:if test="${workoutVO.searchYear eq nowYear }">selected</c:if>>${nowYear}년</option>
				<option value="${nowYear-1}"  <c:if test="${workoutVO.searchYear eq nowYear-1 }">selected</c:if>>${nowYear-1}년</option>
				<option value="${nowYear-2}"  <c:if test="${workoutVO.searchYear eq nowYear-2 }">selected</c:if>>${nowYear-2}년</option>
				<option value="${nowYear-3}"  <c:if test="${workoutVO.searchYear eq nowYear-3 }">selected</c:if>>${nowYear-3}년</option>
				<option value="${nowYear-4}"  <c:if test="${workoutVO.searchYear eq nowYear-4 }">selected</c:if>>${nowYear-4}년</option>
				<option value="${nowYear-5}"  <c:if test="${workoutVO.searchYear eq nowYear-5 }">selected</c:if>>${nowYear-5}년</option>
			</select>
			<select class="selectText fl width150" name="searchMonth">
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
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${workoutVO.searchCondition eq '0'}">selected</c:if>>전체</option>
				<option value="1" <c:if test="${workoutVO.searchCondition eq '1'}">selected</c:if>>출장내용</option>
				<option value="2" <c:if test="${workoutVO.searchCondition eq '2'}">selected</c:if>>등록자</option>
			</select>
			<input type="text" class="inputText fl width200" name="searchKeyword" placeholder="검색어 입력" onkeydown="javascript:fncSearchEnter();" value="${workoutVO.searchKeyword}"/>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width120 bgcolor13 xls">엑셀파일저장</button>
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
		<table class="table_list">
			<colgroup>
				<col class="width50"/>
				<col class="widthauto"/>
				<col class="width80"/>
				<col class="width150"/>
				<col class="width100"/>
				<col class="width180"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>출장내용</th>
					<th>등록자</th>
					<th>결재상태</th>
					<th>결재상태</th>
					<th>기간</th>
				</tr>
				<c:forEach var="resultListInfo" items="${resultList }" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/>
						</td>
						<td> 
							<span style="overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left; display: block;">
							<a href="#" workoutUserId="${resultListInfo.workoutUserId}" workoutId="${resultListInfo.workoutId}">${resultListInfo.workoutDc}</a>
							</span>
						</td>
						<td>
							${resultListInfo.userNm }
						</td>
						<td>
							<c:if test="${resultListInfo.sanctnSttus eq 02}">
								<!-- resultListInfo.sanctnerId eq user.uniqId -->
								<button type="button" sanctnerId = "${resultListInfo.sanctnerId}"
													uniqId = "${user.uniqId}"
													sanctnerNm="${resultListInfo.sanctnerNm}" 
													workoutLc="${resultListInfo.workoutLc }" 
													esntlId="${resultListInfo.esntlId}" 
													workoutDc="${resultListInfo.workoutDc}" 
													workoutDay="${resultListInfo.workoutDay }" 
													workoutDayBgnde="${resultListInfo.workoutDayBgnde }" 
													workoutDayEndde="${resultListInfo.workoutDayEndde }"  
													workoutUserId="${resultListInfo.workoutUserId}" 
													workoutId="${resultListInfo.workoutId}" class="btn_search width50 bgcolor13 confm">승인</button>
								<button type="button" sanctnerId = "${resultListInfo.sanctnerId}"
													uniqId = "${user.uniqId}" 
													sanctnerNm="${resultListInfo.sanctnerNm}" 
													workoutUserId="${resultListInfo.workoutUserId}" 
													workoutId="${resultListInfo.workoutId}" class="btn_search width50 bgcolor13 return">반려</button>
							</c:if>
						</td>
						<td>
							<c:choose>
								<c:when test="${resultListInfo.sanctnSttus eq 02}">
									<div class="btn_s_c width90 bgcolor05">결재대기</div>
								</c:when>
								<c:when test="${resultListInfo.sanctnSttus eq 03}">
									<div class="btn_s_c width90 bgcolor09">반려</div>
								</c:when>
								<c:when test="${resultListInfo.sanctnSttus eq 04}">
									<div class="btn_s_c width90 bgcolor10">최종승인</div>
								</c:when>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${resultListInfo.workoutDay }" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/> /
							${resultListInfo.workoutDayBgnde }시 ~ ${resultListInfo.workoutDayEndde }시
<%-- 							<c:if test="${resultListInfo.frstRegisterPnttm != null}"> --%>
<%-- 								<fmt:parseDate var="dateString" value="${resultListInfo.frstRegisterPnttm }" pattern="yyyy-MM-dd HH:mm:ss.0"/> --%>
<%-- 								<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/> --%>
<%-- 							</c:if> --%>
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty resultList}">
					<tr>
						<td colspan="6">데이터가 없습니다.</td>
					</tr>
				</c:if>
			</thead>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_num">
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
	
	/* 승인 버튼 클릭 */
	$('.confm').click(function() {
		var uniqId = $(this).attr('uniqId');		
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
		
		$.post(ctx + '/sppartners/workout/selectApprovalCheck.do', 'workoutUserId=' + workoutUserId, function(data) {
			var challengerId = data.selectCheckList[0].challengerId;
			var sanctnerId = data.selectCheckList[0].sanctnerId;
			var adbCtsList = '${adbCtsList}';
			if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || sanctnerId == uniqId || adbCtsList.indexOf(sanctnerId) > -1){
				if(confirm("승인하시겠습니까?")){
					$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutConfm.do"/>');
					$('[name=listForm]').submit();
				}else {
					return false;
				}
			}else{
				if (data.selectCheckList[0].challengerNm == null) {
					alert("결재자 :: [" + data.selectCheckList[0].sanctnerNm + "] 승인이 가능합니다.");
				} else {
					alert("결재자 :: [" + data.selectCheckList[0].sanctnerNm + "] / 대결자 :: [" + data.selectCheckList[0].challengerNm + "] 승인이 가능합니다.");
				}
			}
		});
		
		
/* 		if(confirm("승인하시겠습니까?")){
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
		} */
	});
	
	/* 반려 버튼 클릭 */
	$('.return').click(function() {
		var uniqId = $(this).attr('uniqId');		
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
		
			$.post(ctx + '/sppartners/workout/selectApprovalCheck.do', 'workoutUserId=' + workoutUserId, function(data) {
				var challengerId = data.selectCheckList[0].challengerId;
				var sanctnerId = data.selectCheckList[0].sanctnerId;
				var adbCtsList = '${adbCtsList}';
				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || sanctnerId == uniqId || adbCtsList.indexOf(sanctnerId) > -1){
					if(confirm("반려하시겠습니까?")){
						$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutReturn.do"/>');
						$('[name=listForm]').submit();
					}else {
						return false;
					}
				}else{
					if (data.selectCheckList[0].challengerNm == null) {
						alert("결재자 :: [" + data.selectCheckList[0].sanctnerNm + "] 반려 가능합니다.");
					} else {
						alert("결재자 :: [" + data.selectCheckList[0].sanctnerNm + "] / 대결자 :: [" + data.selectCheckList[0].challengerNm + "] 반려 가능합니다.");
					}
				}
			});
		
		
		
/* 		if(confirm("반려하시겠습니까?")){
			var workoutId = $(this).attr('workoutId');
			var workoutUserId = $(this).attr('workoutUserId');
			$('[name=workoutId]').val(workoutId);
			$('[name=workoutUserId]').val(workoutUserId);
			$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutReturn.do"/>');
			$('[name=listForm]').submit();
		} */
	});
	
	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		location.href('<c:url value="/sppartners/workout/selectWorkoutConfmList.do?"/>' +  $('[name=listForm]').serialize());
	});

	/* 상세조회 */
	$('.table_list').on('click', 'a', function() {
		var workoutId = $(this).attr('workoutId');
		var workoutUserId = $(this).attr('workoutUserId');
		$('[name=workoutId]').val(workoutId);
		$('[name=workoutUserId]').val(workoutUserId);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/selectViewWorkoutManageConfm.do"/>');
		$('[name=listForm]').submit();
	});
	
	/* 엑셀파일저장 버튼 클릭 */
	$('.xls').click(function() {
	    $('.xls').prop('disabled', true);
	    $('[name=listForm]').attr('action', '<c:url value="/sppartners/workout/excel.do"/>');
	    $('[name=listForm]').submit();
	    setTimeout(function() {
	       $('.xls').prop('disabled', false);
	    }, 6000);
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
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>";
   	document.listForm.submit();
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />