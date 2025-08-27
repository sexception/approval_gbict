<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>

<!-- 컨텐츠영역 -->
<form id ="workout" name="workout" method="post" action="<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<input type="hidden" name="workoutId" value="${resultList[0].workoutId }"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>외근 등록 관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 cancel">목록</button>
		</div>
		<div class="fr">
			<c:if test="${loginId eq resultList[0].frstRegisterId}">
				<c:set var="doneLoop" value="false"/>
				<c:forEach var="resultListInfo" items="${resultList}" varStatus="status">
					<c:if test="${resultListInfo.sanctnSttus eq 03 || resultListInfo.sanctnSttus eq 04}">
					</c:if>
					<c:if test="${resultListInfo.sanctnSttus eq 02}">
						<c:if test="${not doneLoop}"> 
							<button type="button" class="btn_search width50 bgcolor13 update">수정</button>
							<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
							<c:set var="doneLoop" value="true"/>
						</c:if> 
					</c:if>
				</c:forEach>
			</c:if>
		</div>
	</div>
	<div class="subcontents" style="padding:10px;">
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>대상자
		</h3>
		<table class="tablewrite">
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
										<c:if test="${resultListInfo.sanctnSttus eq 02}"><div class="btn_s bgcolor04 ">결재대기</div></c:if>
										<c:if test="${resultListInfo.sanctnSttus eq 03}"><div class="btn_s bgcolor06 ">반려</div></c:if>
										<c:if test="${resultListInfo.sanctnSttus eq 04}"><div class="btn_s bgcolor07 ">최종승인</div></c:if>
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
		<table class="tablewrite">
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
<!-- 	<div class="bottombtngroup"> -->
<!-- 		<div class="fl"> -->
<!-- 			<button type="button" class="btn cancel">목록</button> -->
<!-- 		</div> -->
<!-- 		<div class="fr"> -->
			<c:set var="doneLoop" value="false"/>
			<c:forEach var="resultListInfo" items="${resultList}" varStatus="status">
				<c:if test="${resultListInfo.sanctnSttus eq 03 || resultListInfo.sanctnSttus eq 04}">
				</c:if>
				<c:if test="${resultListInfo.sanctnSttus eq 02}">
					<c:if test="${not doneLoop}"> 
<!-- 						<button type="button" class="btn update">수정</button> -->
<!-- 						<button type="button" class="btn delete">삭제</button> -->
						<c:set var="doneLoop" value="true"/>
					</c:if> 
				</c:if>
			</c:forEach>
<!-- 		</div> -->
<!-- 	</div> -->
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

	/* 작성취소 버튼 클릭 */
	jQuery('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/workout/selectWorkoutManageList.do'/>";
	});
</script>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />