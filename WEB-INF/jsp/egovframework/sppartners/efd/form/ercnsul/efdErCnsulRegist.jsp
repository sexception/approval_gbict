<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%);padding:10px; overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>검사조서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>계약명</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erSj" class="inputText width100p" maxlength="1000">
							</td>
						</tr>
						<tr>
							<th>계약자</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erNm" class="inputText width100p" maxlength="1000">
							</td>
						</tr>
						<tr>
							<th>계약년월일</th>
							<td class="alignL">
								<input type="text" name="erCnsul.contractDate" class="inputText width200" maxlength="50">
							</td>
						</tr>
						<tr>
							<th>계약금액</th>
							<td class="alignL">
								금&nbsp;<input type="text" name="erCnsul.erMoney1" class="inputText width200" maxlength="50" >&nbsp;원정&nbsp;&nbsp;(<input type="text" name="erCnsul.erMoney2" class="inputText width250" maxlength="100">)
							</td>
						</tr>
						<tr>
							<th>계약기간</th>
							<td class="alignL">
								<!-- <input type="text" class="inputText width100" name="erCnsul.erSDate" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> ~
								<input type="text" class="inputText width100" name="erCnsul.erEDate" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> -->
								<input class="inputText width150 datepic" name="erCnsul.erSDate" value="" readonly>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
								</a>
								~
								<input class="inputText width150 datepic2" name="erCnsul.erEDate" value="" readonly>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
								</a>
							</td>
						</tr>
						<tr>
							<th>완료년월일</th>
							<td class="alignL">
								<input type="text" name="erCnsul.completeDate" class="inputText width200" maxlength="50">
							</td>
						</tr>
						<tr>
							<th>기타사항</th>
							<td class="alignL">
								<textarea name="erCnsul.etc" maxlength="4000" class="textArea width100p height200"></textarea>
							</td>
						</tr>
						<tr>
							<th>수행률</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erRate" class="inputText width100" maxlength="50">&nbsp;%
							</td>
						</tr>
						<tr>
							<th>작성년월일</th>
							<td class="alignL">
								<select name="erCnsul.year" class="selectText width120">
									<jsp:useBean id="today" class="java.util.Date" />
									<fmt:formatDate value="${today}" pattern="yyyy" var="start"/>
									<option value="<c:out value="${start + 1}" />"><c:out value="${start + 1}" /></option>
									<option value="<c:out value="${start}" />" selected><c:out value="${start}" /></option>
									<option value="<c:out value="${start - 1}" />"><c:out value="${start - 1}" /></option> 
								</select>년&nbsp;
								<select name="erCnsul.month" class="selectText width120">
									<c:forEach var="mm" begin="1" end="12">
										<option>${mm < 10 ? "0".concat(mm) : mm }</option>
									</c:forEach>
								</select>월&nbsp;
								<select name="erCnsul.day" class="selectText width120">
									<c:forEach var="dd" begin="1" end="31">
										<option>${dd < 10 ? "0".concat(dd) : dd }</option>
									</c:forEach>
								</select>일&nbsp;
							</td>
						</tr>
					</tbody>
				</table>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">

function fncViewKorean(obj) {
	if(obj.value == '') 
		obj.value = '0';
	else {
		var result = viewKorean(uncomma(obj.value).toString());
		jQuery('input[name="erCnsul.erMoney2"]').val(result);
	}
}

function fncFormSave() {
	var sjName = "";
	
	var erSj = jQuery('input[name="erCnsul.erSj"]').val();
	var erNm = jQuery('input[name="erCnsul.erNm"]').val();
	var contractDate = jQuery('input[name="erCnsul.contractDate"]').val();
	var erMoney1 = jQuery('input[name="erCnsul.erMoney1"]').val();
	var erMoney2 = jQuery('input[name="erCnsul.erMoney2"]').val();
	var erSDate = jQuery('input[name="erCnsul.erSDate"]').val();
	var erEDate = jQuery('input[name="erCnsul.erEDate"]').val();
	var completeDate = jQuery('input[name="erCnsul.completeDate"]').val();
	var etc = jQuery('textarea[name="erCnsul.etc"]').text();
	var erRate = jQuery('input[name="erCnsul.erRate"]').val();
	var year = jQuery('select[name="erCnsul.year"]').val();
	var month = jQuery('select[name="erCnsul.month"]').val();
	var day = jQuery('select[name="erCnsul.day"]').val();
	
	// 품의서 제목 생성
	sjName = erSj;
	
	if( sjName != '' ) {
		vHwpCtrl.PutFieldText('계약명', erSj);
		vHwpCtrl.PutFieldText('계약자', erNm);
		vHwpCtrl.PutFieldText('계약일자', contractDate);
		vHwpCtrl.PutFieldText('계약금액1', erMoney1);
		vHwpCtrl.PutFieldText('계약금액2', erMoney2);
		vHwpCtrl.PutFieldText('계약기간', erSDate + " ~ " + erEDate);
		vHwpCtrl.PutFieldText('완료일자', completeDate);
		vHwpCtrl.PutFieldText('기타사항', etc.replace(/\n/g, '\r\n'));
		vHwpCtrl.PutFieldText('수행률', erRate);
		vHwpCtrl.PutFieldText('년도', year);
		vHwpCtrl.PutFieldText('월', month);
		vHwpCtrl.PutFieldText('일', day);
		
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	} else {
		alert('계약명을 입력 해 주세요.');
		return false;
	}
}

// 미리보기
var delCnt = 0;
function fncFormPreView() {
	var erSj = jQuery('input[name="erCnsul.erSj"]').val();
	var erNm = jQuery('input[name="erCnsul.erNm"]').val();
	var contractDate = jQuery('input[name="erCnsul.contractDate"]').val();
	var erMoney1 = jQuery('input[name="erCnsul.erMoney1"]').val();
	var erMoney2 = jQuery('input[name="erCnsul.erMoney2"]').val();
	var erSDate = jQuery('input[name="erCnsul.erSDate"]').val();
	var erEDate = jQuery('input[name="erCnsul.erEDate"]').val();
	var completeDate = jQuery('input[name="erCnsul.completeDate"]').val();
	var etc = jQuery('textarea[name="erCnsul.etc"]').text();
	var erRate = jQuery('input[name="erCnsul.erRate"]').val();
	var year = jQuery('select[name="erCnsul.year"]').val();
	var month = jQuery('select[name="erCnsul.month"]').val();
	var day = jQuery('select[name="erCnsul.day"]').val();

	vHwpCtrl.PutFieldText('계약명', erSj);
	vHwpCtrl.PutFieldText('계약자', erNm);
	vHwpCtrl.PutFieldText('계약일자', contractDate);
	vHwpCtrl.PutFieldText('계약금액1', erMoney1);
	vHwpCtrl.PutFieldText('계약금액2', erMoney2);
	vHwpCtrl.PutFieldText('계약기간', erSDate + " ~ " + erEDate);
	vHwpCtrl.PutFieldText('완료일자', completeDate);
	vHwpCtrl.PutFieldText('기타사항', etc.replace(/\n/g, '\r\n'));
	vHwpCtrl.PutFieldText('수행률', erRate);
	vHwpCtrl.PutFieldText('년도', year);
	vHwpCtrl.PutFieldText('월', month);
	vHwpCtrl.PutFieldText('일', day);
}

//달력 함수
$(function() {
	$(".datepic").datepicker({
// 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
// 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
// 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
// 	  buttonText: "달력", // 버튼 툴팁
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
$(function() {
	$(".datepic2").datepicker({
// 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
// 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
// 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
// 	  buttonText: "달력", // 버튼 툴팁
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
