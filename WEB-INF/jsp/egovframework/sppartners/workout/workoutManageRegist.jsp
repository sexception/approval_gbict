<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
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
<base target="_self">
<!-- 컨텐츠영역 -->
<form:form commandName="workout" name="workout" method="post">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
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
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>대상자<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnSelectWorkoutUser();">검색</button><br>
						<div id="workoutUser">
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
		<table class="table_write">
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
						<!-- <a href="#" onClick="javascript:fn_egov_NormalCalendar(document.workout, document.workout.workoutDay);">
						<input type="text" value="" class="inputText width150 onlyNumber" name="workoutDay" id="workoutDay" readonly="true"/>
						<i class="fa fa-calendar-o" aria-hidden="true"></i></a> -->
						<input type="text" value="" class="inputText width200 onlyNumber datepic" name="workoutDay" id="workoutDay" readonly="true"/>
						<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a>
					</td>
					<th>시간<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<select class="selectText width150" name="workoutDayBgnde">
							<option value="">시작</option>
							<option value="00">00시</option>
							<option value="01">01시</option>
							<option value="02">02시</option>
							<option value="03">03시</option>
							<option value="04">04시</option>
							<option value="05">05시</option>
							<option value="06">06시</option>
							<option value="07">07시</option>
							<option value="08">08시</option>
							<option value="09">09시</option>
							<option value="10">10시</option>
							<option value="11">11시</option>
							<option value="12">12시</option>
							<option value="13">13시</option>
							<option value="14">14시</option>
							<option value="15">15시</option>
							<option value="16">16시</option>
							<option value="17">17시</option>
							<option value="18">18시</option>
							<option value="19">19시</option>
							<option value="20">20시</option>
							<option value="21">21시</option>
							<option value="22">22시</option>
							<option value="23">23시</option>
						</select>
						~
						<select class="selectText width150" name="workoutDayEndde">
							<option value="">종료</option>
							<option value="00">00시</option>
							<option value="01">01시</option>
							<option value="02">02시</option>
							<option value="03">03시</option>
							<option value="04">04시</option>
							<option value="05">05시</option>
							<option value="06">06시</option>
							<option value="07">07시</option>
							<option value="08">08시</option>
							<option value="09">09시</option>
							<option value="10">10시</option>
							<option value="11">11시</option>
							<option value="12">12시</option>
							<option value="13">13시</option>
							<option value="14">14시</option>
							<option value="15">15시</option>
							<option value="16">16시</option>
							<option value="17">17시</option>
							<option value="18">18시</option>
							<option value="19">19시</option>
							<option value="20">20시</option>
							<option value="21">21시</option>
							<option value="22">22시</option>
							<option value="23">23시</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>출장지<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" name="workoutLc" class="inputText width200"/>
					</td>
					<th>예산명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" name="workoutBudget" class="inputText width200" />
					</td>
				</tr>
				<tr>
					<th>사유<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<textarea name="workoutDc" class="textArea width100p height300"></textarea>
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
			if(confirm("등록하시겠습니까?")){
	 			jQuery('#workout').attr('action', "<c:url value='/sppartners/workout/insertWorkoutManage.do'/>");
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