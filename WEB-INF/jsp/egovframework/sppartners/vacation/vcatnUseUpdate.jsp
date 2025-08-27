<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("author", user.getAuthor());
	pageContext.setAttribute("uniqId", user.getUniqId());
%>

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="vcatnUse" staticJavascript="false" xhtml="true" cdata="false"/>


<!-- 컨텐츠영역 -->
<form:form commandName="vcatnUse" name="vcatnUse" method="post" action="<c:url value='/sppartners/vcatnCreat/updateVcatnUse.do'/>">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<input type="hidden" name="vcatnUseId" value="${vcatnUse.vcatnUseId}"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 등록 관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<c:if test="${vcatnUse.sanctnSttus eq '02' && vcatnUse.esntlId eq uniqId}">
				<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
				<button type="button" class="btn_search width50 bgcolor13 save">저장</button>
			</c:if>
		</div>
	</div>
	<div class="subcontents">
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>휴가등록
		</h3>
		<div style="text-align: left; font-size: 13px; padding-left:5px;">
			<span>※휴가 잔여 일수는 회계연도 기준(매년 01.01)으로 작성된 것으로 실제 입사일 기준과는 다소 차이가 있을 수 있습니다.</span>
		</div>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="width250">
				<col class="width150">
				<col class="width250">
			</colgroup>
			<tbody>
				<tr>
					<th>남은휴가일수</th>
					<td>
						<input type="text" value="${useableVcatnDayCnt}" name="useableVcatnDayCnt" readonly class="inputText width150 onlyNumber" />
					</td>
					<th>비상연락처<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" value="${vcatnUse.vcatnCttpc}"  name="vcatnCttpc" class="inputText width150 onlyNumber" <c:if test="${vcatnUse.sanctnSttus ne '02' || vcatnUse.esntlId ne uniqId}">disabled</c:if>/>
					</td>
				</tr>
				<tr>
					<th>시작일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<c:choose>
							<c:when test="${vcatnUse.sanctnSttus eq '02' && vcatnUse.esntlId eq uniqId}">
								<c:set var="bgnde" value="${vcatnUse.vcatnBgnde}"/>
								<input type="text" value="${fn:substring(bgnde,0,4)}-${fn:substring(bgnde,4,6)}-${fn:substring(bgnde,6,8)}" class="inputText width150 onlyNumber datepic" name="vcatnBgnde" id="vcatnBgnde" readonly/>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
								</a>
							</c:when>
							<c:otherwise>
								<c:set var="bgnde" value="${vcatnUse.vcatnBgnde}"/>
								<input type="text" value="${fn:substring(bgnde,0,4)}-${fn:substring(bgnde,4,6)}-${fn:substring(bgnde,6,8)}" class="inputText width150 onlyNumber" readonly/>
							</c:otherwise>
						</c:choose>
					</td>
					<th>일수<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" name="vcatnUseDaycnt" value="${vcatnUse.vcatnUseDaycnt}" class="inputText width150" onkeydown='onlyNumber(event)' onkeyup="removeChar(event);fn_sum();" <c:if test="${vcatnUse.sanctnSttus ne '02' || vcatnUse.esntlId ne uniqId}">disabled</c:if>/>
					</td>
				</tr>
				<tr>
					<th>종료일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<c:choose>
							<c:when test="${vcatnUse.sanctnSttus eq '02' && vcatnUse.esntlId eq uniqId}">
								<c:set var="endde" value="${vcatnUse.vcatnEndde}"/>
								<input type="text" value="${fn:substring(endde,0,4)}-${fn:substring(endde,4,6)}-${fn:substring(endde,6,8)}" class="inputText width150 onlyNumber datepic2" name="vcatnEndde" id="vcatnEndde" readonly/>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
								</a>
							</c:when>
							<c:otherwise>
								<c:set var="endde" value="${vcatnUse.vcatnEndde}"/>
								<input type="text" value="${fn:substring(endde,0,4)}-${fn:substring(endde,4,6)}-${fn:substring(endde,6,8)}" class="inputText width150 onlyNumber" readonly/>
							</c:otherwise>
						</c:choose>
					</td>
					<th>종별</th>
					<td>
						<select class="selectText width150" name="vcatnSe" onchange="fncChangeSe(this);" <c:if test="${vcatnUse.sanctnSttus ne '02' || vcatnUse.esntlId ne uniqId}">disabled</c:if>>
							<c:forEach var="vcatnSeCodeInfo" items="${vcatnSeCode}" varStatus="status">
								<option <c:if test="${vcatnUse.vcatnSe eq vcatnSeCodeInfo.code}"> selected="selected" </c:if> value="${vcatnSeCodeInfo.code}">${vcatnSeCodeInfo.codeNm}</option>
							</c:forEach>
						</select>
					</td>
				</tr>
				<tr height="150">
					<th>
						사유<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<textarea name="vcatnDc" class="textArea width100p height300" <c:if test="${vcatnUse.sanctnSttus ne '02' || vcatnUse.esntlId ne uniqId}">disabled</c:if>>${vcatnUse.vcatnDc}</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div style="text-align: left; font-size: 13px; padding-left:5px;">
			<span>※휴가신청은 인사관리규정(제38조)에 의거하여 사전에 결재권자의 결재를 득한후 시행할수 있습니다.</span>
		</div>
	</div>
</div>
</form:form>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
var uniqId = '${uniqId}';
var author = '${author}';

	/* 저장 버튼 클릭 */
	jQuery('.save').click(function() {
		var form = document.vcatnUse;
		if(!validateVcatnUse(form)){
			return;
		}else{
			var bgnDeVar =jQuery('#vcatnBgnde').val();
			var endDeVar =jQuery('#vcatnEndde').val();
			if(bgnDeVar > endDeVar){
				alert("종료일이 시작일보다 빠를수 없습니다.");
				return;
			}
			if (confirm("수정하시겠습니까?")){
			jQuery('#vcatnUse').attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnUse.do"/>');
			jQuery('#vcatnUse').submit();
			}
		}
	});
	
	/* 삭제 버튼 클릭 */
	jQuery('.delete').click(function() {
		if(confirm("삭제하시겠습니까?")){
			jQuery('#vcatnUse').attr('action', '<c:url value="/sppartners/vcatnCreat/deleteVcatnUse.do"/>');
			jQuery('#vcatnUse').submit();
		}
	});
	
	/* 작성취소 버튼 클릭 */
	jQuery('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>";
	});
	
	/* 휴가 종별 선택 */
	function fncChangeSe(obj) {
		var $sel = jQuery(obj);
		var $cnt = jQuery('input[name="vcatnUseDaycnt"]');
		if( $sel.val() == '02' || $sel.val() == '03' ) {
			$cnt.attr('readonly', true);
			$cnt.val('0.5');
		} else {
			$cnt.attr('readonly', false);
			$cnt.val('');
		}
	}
	
	function onlyNumber(event){
		event = event || window.event;
		var keyID = (event.which) ? event.which : event.keyCode;
		if ( (keyID >= 48 && keyID <= 57) || (keyID >= 96 && keyID <= 105) || keyID == 8 || keyID == 46 || keyID == 37 || keyID == 39 || keyID == 9 || keyID == 190 || keyID == 110 ) 
			return;
		else
			return false;
	}

	function removeChar(event) {
		event = event || window.event;
		var keyID = (event.which) ? event.which : event.keyCode;
		if ( keyID == 8 || keyID == 46 || keyID == 37 || keyID == 39 || keyID == 190 || keyID == 110 ) 
			return;
		else
			event.target.value = event.target.value.replace(/[^0-9]/g, "");
	}
	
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

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/vacation/vacation.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />