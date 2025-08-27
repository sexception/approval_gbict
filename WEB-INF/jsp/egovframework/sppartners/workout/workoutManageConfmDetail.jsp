<%@page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@page import="java.util.List"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO loginVO = (LoginVO) session.getAttribute("loginVO");
	pageContext.setAttribute("author", loginVO.getAuthor());
	pageContext.setAttribute("uniqId", loginVO.getUniqId());
	List<AdbCts> adbCtsList = loginVO.getAdbCtsList();
	StringBuffer sb = new StringBuffer();
	for (AdbCts adbCts : adbCtsList) {
		sb.append(adbCts.getCtsEsntlId()).append(",");
	}
	pageContext.setAttribute("adbCtsList", sb.toString());
%>

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>

<!-- 컨텐츠영역 -->
<form id ="workout" name="workout" method="post" action="<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<input type="hidden" name="workoutId" value="${resultList[0].workoutId }"/>
<input type="hidden" name="workoutUserId" value="${workoutUserId }"/>
<input type="hidden" name="workoutDay" value="${resultList[0].workoutDay }">
<input type="hidden" name="workoutDayBgnde" value="${resultList[0].workoutDayBgnde }">
<input type="hidden" name="workoutDayEndde" value="${resultList[0].workoutDayEndde }">
<input type="hidden" name="workoutDc" value="${resultList[0].workoutDc }">
<input type="hidden" name="esntlId" value="${resultList[0].esntlId }">
<input type="hidden" name="workoutLc" value="${resultList[0].workoutLc }">
<input type="hidden" name="beforePage" value="${beforePage}">
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>외근 관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 cancel">목록</button>
		</div>
		<div class="fr">
<%-- 			<c:if test="${resultListInfo.sanctnerId eq user.uniqId}">
				<button type="button" class="btn confm">승인</button>
				<button type="button" class="btn return">반려</button>
			</c:if> --%>
 			<c:if test="${(loginId eq resultList[0].frstRegisterId && totCnt < 1) || author.indexOf('A') > -1}">
				<button type="button" class="btn_search width50 bgcolor13 update">수정</button>
				<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
			</c:if>
		</div>
	</div>
	<div class="subcontents" style="padding:10px;">
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>대상자
		</h3>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>대상자</th>
					<td>
						<table>
							<c:forEach var="resultListInfo" items="${resultList}" varStatus="status">
								<tr>
									<td>
										${resultListInfo.userNm }
									</td>
									<td>
										<c:if test="${!empty resultListInfo.workoutCarPoolYn && resultListInfo.workoutCarPoolYn=='Y'}">동승</c:if>
									</td>
									<td>
										<c:if test="${resultListInfo.sanctnSttus eq 02}"><div class="btn_s_c width90 bgcolor05">결재대기</div></c:if>
										<c:if test="${resultListInfo.sanctnSttus eq 03}"><div class="btn_s_c width90 bgcolor09">반려</div></c:if>
										<c:if test="${resultListInfo.sanctnSttus eq 04}"><div class="btn_s_c width90 bgcolor10">최종승인</div></c:if>
									</td>
									<td>
										<c:if test="${resultListInfo.sanctnSttus eq 02}">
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
								</tr>
							</c:forEach>
						</table>
					</td>
				</tr>
			</tbody>
		</table>
		※등록 후 한 명이라도 승인이 되었을 시 나머지에 대해서 수정이 불가능 합니다. 
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>세부일정
		</h3>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>날짜</th>
					<td>
						<c:set var="workoutDay" value="${resultList[0].workoutDay}"/>
						${fn:substring(workoutDay,0,4)}-${fn:substring(workoutDay,4,6)}-${fn:substring(workoutDay,6,8)}
					</td>
					<th>시간</th>
					<td>
						${resultList[0].workoutDayBgnde}시
						~
						${resultList[0].workoutDayEndde}시
					</td>
				</tr>
				<tr>
					<th>출장지</th>
					<td>
						${resultList[0].workoutLc }
					</td>
					<th>예산명</th>
					<td>
						${resultList[0].workoutBudget}
					</td>
				</tr>
				<tr>
					<th>사유</th>
					<td colspan="3">
						${resultList[0].workoutDc}
					</td>
				</tr>
			</tbody>
		</table>
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
	/* 수정 버튼 클릭 */
	jQuery('.update').click(function() {
		jQuery('#workout').attr('action', "<c:url value='/sppartners/workout/updateViewWorkoutManage.do'/>");
		jQuery('#workout').submit();
	});
	
	/* 삭제 버튼 클릭 */
	jQuery('.delete').click(function() {
		if(confirm("삭제하시겠습니까?")){
			jQuery('#workout').attr('action', "<c:url value='/sppartners/workout/deleteWorkoutManage.do'/>");
			jQuery('#workout').submit();
		}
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
					$('[name=workout]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutConfm.do"/>');
					$('[name=workout]').submit();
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
					$('[name=workout]').attr('action', '<c:url value="/sppartners/workout/updateWorkoutReturn.do"/>');
					$('[name=workout]').submit();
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
	});
	
	/* 작성취소 버튼 클릭 */
	jQuery('.cancel').click(function() {
		if(document.workout.beforePage.value == "my"){
			location.href = "<c:url value='/sppartners/workout/selectWorkoutMyConfmList.do'/>";
		}else{
			location.href = "<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>";
		}
	});
</script>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />