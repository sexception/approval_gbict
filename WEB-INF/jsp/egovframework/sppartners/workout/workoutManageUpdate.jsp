<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<validator:javascript formName="workout" staticJavascript="false" xhtml="true" cdata="false"/>



<!-- 컨텐츠영역 -->
<form:form commandName="workout" name="workout" method="post">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<input type="hidden" name="workoutId" value="${resultList[0].workoutId}"/>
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
			<button type="button" class="btn_search width50 bgcolor13 save">저장</button>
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
					<th>대상자<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<button type="button" class="btn" onClick="javascript:fnSelectWorkoutUser(document.workout);">검색</button><br>
						<div id="workoutUser">
							<c:forEach var="resultListInfo" items="${resultList}" varStatus="status">
								<span>
									<input name="orgnztId" type="hidden" value="${resultListInfo.orgnztId }">
									<input name="workoutJoinUsers" type="hidden" value="${resultListInfo.esntlId}" maxlength="50" title="대상자 고유 id">
									<input type="text" size="150" value="${resultListInfo.userNm} ${resultListInfo.rspofcNm}" maxlength="50" style="width:40%; border:none; background-color:transparent;"  disabled="disabled" title="외근대상자명">
										동승 <c:choose>
											<c:when test="${!empty resultListInfo.workoutCarPoolYn && resultListInfo.workoutCarPoolYn=='Y'}">
												<input type="checkbox" value="${resultListInfo.esntlId}" name="workoutCarPoolYn" checked="checked">
											</c:when>
											<c:otherwise>
												<input type="checkbox" value="${resultListInfo.esntlId}" name="workoutCarPoolYn">
											</c:otherwise>
										</c:choose>
									</span>
								<button class="btn_search width50 bgcolor14 btn-large btn-info" type="button" onclick="fnWorkoutUserRemove(this);">삭제</button><br>
							</c:forEach>
						</div>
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
					<th>날짜<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<c:set var="dayResult" value="${resultList[0].workoutDay}"/>
						<%-- <a href="#" onClick="javascript:fn_egov_NormalCalendar(document.workout, document.workout.workoutDay);">
						<input type="text" value="${fn:substring(dayResult,0,4)}-${fn:substring(dayResult,4,6)}-${fn:substring(dayResult,6,8)}" class="inputText width150 onlyNumber" name="workoutDay" id="workoutDay" readonly="true"/>
						<i class="fa fa-calendar-o" aria-hidden="true"></i></a> --%>
						<input type="text" value="${fn:substring(dayResult,0,4)}-${fn:substring(dayResult,4,6)}-${fn:substring(dayResult,6,8)}" class="inputText width150 onlyNumber" name="workoutDay" id="workoutDay" readonly="true"/>
						<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a>
					</td>
					<th>시간<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<select class="selectText width100" name="workoutDayBgnde">
							<option value="">시작</option>
							<option value="00" <c:if test="${resultList[0].workoutDayBgnde == 00}">selected="selected"</c:if> >00시</option>
							<option value="01" <c:if test="${resultList[0].workoutDayBgnde == 01}">selected="selected"</c:if> >01시</option>
							<option value="02" <c:if test="${resultList[0].workoutDayBgnde == 02}">selected="selected"</c:if> >02시</option>
							<option value="03" <c:if test="${resultList[0].workoutDayBgnde == 03}">selected="selected"</c:if> >03시</option>
							<option value="04" <c:if test="${resultList[0].workoutDayBgnde == 04}">selected="selected"</c:if> >04시</option>
							<option value="05" <c:if test="${resultList[0].workoutDayBgnde == 05}">selected="selected"</c:if> >05시</option>
							<option value="06" <c:if test="${resultList[0].workoutDayBgnde == 06}">selected="selected"</c:if> >06시</option>
							<option value="07" <c:if test="${resultList[0].workoutDayBgnde == 07}">selected="selected"</c:if> >07시</option>
							<option value="08" <c:if test="${resultList[0].workoutDayBgnde == 08}">selected="selected"</c:if> >08시</option>
							<option value="09" <c:if test="${resultList[0].workoutDayBgnde == 09}">selected="selected"</c:if> >09시</option>
							<option value="10" <c:if test="${resultList[0].workoutDayBgnde == 10}">selected="selected"</c:if> >10시</option>
							<option value="11" <c:if test="${resultList[0].workoutDayBgnde == 11}">selected="selected"</c:if> >11시</option>
							<option value="12" <c:if test="${resultList[0].workoutDayBgnde == 12}">selected="selected"</c:if> >12시</option>
							<option value="13" <c:if test="${resultList[0].workoutDayBgnde == 13}">selected="selected"</c:if> >13시</option>
							<option value="14" <c:if test="${resultList[0].workoutDayBgnde == 14}">selected="selected"</c:if> >14시</option>
							<option value="15" <c:if test="${resultList[0].workoutDayBgnde == 15}">selected="selected"</c:if> >15시</option>
							<option value="16" <c:if test="${resultList[0].workoutDayBgnde == 16}">selected="selected"</c:if> >16시</option>
							<option value="17" <c:if test="${resultList[0].workoutDayBgnde == 17}">selected="selected"</c:if> >17시</option>
							<option value="18" <c:if test="${resultList[0].workoutDayBgnde == 18}">selected="selected"</c:if> >18시</option>
							<option value="19" <c:if test="${resultList[0].workoutDayBgnde == 19}">selected="selected"</c:if> >19시</option>
							<option value="20" <c:if test="${resultList[0].workoutDayBgnde == 20}">selected="selected"</c:if> >20시</option>
							<option value="21" <c:if test="${resultList[0].workoutDayBgnde == 21}">selected="selected"</c:if> >21시</option>
							<option value="22" <c:if test="${resultList[0].workoutDayBgnde == 22}">selected="selected"</c:if> >22시</option>
							<option value="23" <c:if test="${resultList[0].workoutDayBgnde == 23}">selected="selected"</c:if> >23시</option>
						</select>
						~
						<select class="selectText width100" name="workoutDayEndde">
							<option value="">종료</option>
							<option value="00"<c:if test="${resultList[0].workoutDayEndde == 00}">selected="selected"</c:if>>00시</option>
							<option value="01"<c:if test="${resultList[0].workoutDayEndde == 01}">selected="selected"</c:if>>01시</option>  
							<option value="02"<c:if test="${resultList[0].workoutDayEndde == 02}">selected="selected"</c:if>>02시</option>
							<option value="03"<c:if test="${resultList[0].workoutDayEndde == 03}">selected="selected"</c:if>>03시</option>
							<option value="04"<c:if test="${resultList[0].workoutDayEndde == 04}">selected="selected"</c:if>>04시</option>
							<option value="05"<c:if test="${resultList[0].workoutDayEndde == 05}">selected="selected"</c:if>>05시</option>
							<option value="06"<c:if test="${resultList[0].workoutDayEndde == 06}">selected="selected"</c:if>>06시</option>
							<option value="07"<c:if test="${resultList[0].workoutDayEndde == 07}">selected="selected"</c:if>>07시</option>
							<option value="08"<c:if test="${resultList[0].workoutDayEndde == 08}">selected="selected"</c:if>>08시</option>
							<option value="09"<c:if test="${resultList[0].workoutDayEndde == 09}">selected="selected"</c:if>>09시</option>
							<option value="10"<c:if test="${resultList[0].workoutDayEndde == 10}">selected="selected"</c:if>>10시</option>
							<option value="11"<c:if test="${resultList[0].workoutDayEndde == 11}">selected="selected"</c:if>>11시</option>
							<option value="12"<c:if test="${resultList[0].workoutDayEndde == 12}">selected="selected"</c:if>>12시</option>
							<option value="13"<c:if test="${resultList[0].workoutDayEndde == 13}">selected="selected"</c:if>>13시</option>
							<option value="14"<c:if test="${resultList[0].workoutDayEndde == 14}">selected="selected"</c:if>>14시</option>
							<option value="15"<c:if test="${resultList[0].workoutDayEndde == 15}">selected="selected"</c:if>>15시</option>
							<option value="16"<c:if test="${resultList[0].workoutDayEndde == 16}">selected="selected"</c:if>>16시</option>
							<option value="17"<c:if test="${resultList[0].workoutDayEndde == 17}">selected="selected"</c:if>>17시</option>
							<option value="18"<c:if test="${resultList[0].workoutDayEndde == 18}">selected="selected"</c:if>>18시</option>
							<option value="19"<c:if test="${resultList[0].workoutDayEndde == 19}">selected="selected"</c:if>>19시</option>
							<option value="20"<c:if test="${resultList[0].workoutDayEndde == 20}">selected="selected"</c:if>>20시</option>
							<option value="21"<c:if test="${resultList[0].workoutDayEndde == 21}">selected="selected"</c:if>>21시</option>
							<option value="22"<c:if test="${resultList[0].workoutDayEndde == 22}">selected="selected"</c:if>>22시</option>
							<option value="23"<c:if test="${resultList[0].workoutDayEndde == 23}">selected="selected"</c:if>>23시</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>출장지<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" value="${resultList[0].workoutLc}" name="workoutLc" class="inputText width150"/>
					</td>
					<th>예산명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" value="${resultList[0].workoutBudget}" name="workoutBudget" class="inputText width150" />
					</td>
				</tr>
				<tr>
					<th>사유<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<textarea name="workoutDc" class="textArea width100p height150">${resultList[0].workoutDc}</textarea>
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
<!-- 			<button type="button" class="btn save">저장</button> -->
<!-- 		</div> -->
<!-- 	</div> -->
</div>
</form:form>
<!-- //컨텐츠영역 -->

<script type="text/javascript">

	/*외근 대상자 선택 */
	function fnSelectWorkoutUser(){
		
		var retVal;
		var url = "<c:url value='/sppartners/workout/insertViewWorkoutUser.do'/>";
		var varParam = new Object();
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 510px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, varParam, openParam);
		
		//IE에서만 작동
		if(retVal)
		{	
			fnWorkoutUserCallback(retVal);
		}
	}
	//크롬에서만 작동
	function showModalDialogCallback(retVal) {
		fnWorkoutUserCallback(retVal);
	}
	function fnWorkoutUserCallback(result) {
		jQuery('#workoutUser').empty();
		for( var j = 0; j < result.length; j++ ) {
			var url = '<c:url value="/sppartners/adb/selectAdbTree.do"/>';
			var param = 'treeId=INTERNAL&nodeType=user&nodeId='
					+ result[j];
			jQuery.post(url, param,	function(data) {
				jQuery('#workoutUser').append('<span><input name="orgnztId" type="hidden" value="'+ data.orgnztId +'"><input name="workoutJoinUsers" type="hidden" value="'+ data.esntlId +'" maxlength="50" title="대상자 고유 id"><input type="text" size="150" value="'+ data.userNm + " " + data.rspofcNm+'" maxlength="50" style="width:40%; border:none; background-color:transparent;"  disabled="disabled" title="외근대상자명"> 동승<input type="checkbox" value="'+data.esntlId+'" name="workoutCarPoolYn"></span> <button class="btn btn-large btn-info" type="button" onclick="fnWorkoutUserRemove(this);">삭제</button><br> ')
			});
		}
	}
	function fnWorkoutUserRemove(obj) {
		var btn = jQuery(obj);
		btn.prev().remove();
		btn.next().remove();
		btn.remove();
	}
	
	
	/* 저장 버튼 클릭 */
	jQuery('.save').click(function() {
		var form = document.workout;
		if(!validateWorkout(form)){
			return;
		}else{
			if(jQuery('[name=workoutDayBgnde]').val() >= jQuery('[name=workoutDayEndde]').val()){
				alert("종료시간이 시작시간보다 같거나 빠를수 없습니다");
				return;
			}
			if(jQuery('[name=workoutJoinUsers]').length < 1){
				alert("대상자는 필수 입력 입니다.");
				return;
			}
			if(confirm("수정하시겠습니까?")){
	 			jQuery('#workout').attr('action', "<c:url value='/sppartners/workout/updateWorkoutManage.do'/>");
	 			form.target = "";
	 			form.submit();
			}
		}
	});

	/* 작성취소 버튼 클릭 */
	jQuery('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/workout/selectWorkoutConfmList.do'/>";
	});
	
	//달력 함수
	$(function() {
		$(".datepic").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+10', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
		  defaultDate: new Date(),
		  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
		  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
		  showButtonPanel: true,
		  closeText: '닫기',
		  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
		  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
		});
		$(".datepic2").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+10', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
		  defaultDate: new Date(),
		  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
		  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
		  showButtonPanel: true,
		  closeText: '닫기',
		  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
		  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
		});
	});
</script>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />