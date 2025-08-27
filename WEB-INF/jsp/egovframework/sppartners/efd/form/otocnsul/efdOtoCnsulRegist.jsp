<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%); padding:10px; overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>초과근무명령서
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
							<th>근무일자</th>
							<td class="alignL">
								<!-- <a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> -->
								<input type="text" class="inputText width150 datepic" name="otoDate" readonly>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
								</a>
							</td>
							<th>부서명</th>
							<td>
								<c:choose>
									<c:when test="${userVO.uniqId eq param.applcntId }">
										<input type="text" name="orgnztNm" value="${userVO.orgnztNm }" class="inputText width100p alignC" readOnly>
										<input type="hidden" name="orgnztId" value="${userVO.orgnztId }" class="inputText width100p alignC">
									</c:when>
									<c:otherwise>
										<c:forEach var="item" items="${userVO.adbCtsList }">
											<c:if test="${item.ctsEsntlId eq param.applcntId }">
												<input type="text" name="orgnztNm" value="${item.orgnztNm }" class="inputText width100p alignC" readOnly>
												<input type="hidden" name="orgnztId" value="${item.orgnztId }" class="inputText width100p alignC">
											</c:if>
										</c:forEach>
									</c:otherwise>
								</c:choose>
							</td>
						</tr>
					</tbody>
				</table>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write table_linebox" style="table-layout:auto;">
					<colgroup>
						<col class="width70">
						<col class="width150">
						<col class="width500">
						<col class="widthauto">
						<col class="width200">
						<col class="width100">
					</colgroup>
					<thead>
						<tr>
							<th style="font-weight:600;">성명</th>
							<th style="font-weight:600;">종류</th>
							<th style="font-weight:600;">근무시간</th>
							<th style="font-weight:600;">근무하여야할일(구체적으로)</th>
							<th style="font-weight:600;">비고</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trOtoCnsul">
							<td>
								<input type="text" name="name" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId">
							</td>
							<td>
								<select name="otoTy" class="selectText width120">
									<option>시간외</option>
									<option>휴일</option>
								</select>
							</td>
							<td>
								<input type="hidden" name="sTime" />
								<select name="sHour" class="selectText width100">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="sMinute" class="selectText width100">
									<option>00</option>
									<option>30</option>
									<%-- <c:forEach var="mm" begin="0" end="59">
										<option>${mm < 10 ? "0".concat(mm) : mm }</option>
									</c:forEach> --%>
								</select> ~
								<input type="hidden" name="eTime" />
								<select name="eHour" class="selectText width100">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="eMinute" class="selectText width100">
									<option>00</option>
									<option>30</option>
									<%-- <c:forEach var="mm" begin="0" end="59">
										<option>${mm < 10 ? "0".concat(mm) : mm }</option>
									</c:forEach> --%>
								</select>
							</td>
							<td>
								<textarea name="otoCn" maxlength="1000" class="textArea width100p height50"></textarea>
							</td>
							<td>
								<textarea name="otoRm" maxlength="500" class="textArea width100p height50"></textarea>
							</td>
							<td>
								<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr class="trOtoCnsul">
							<td>
								<c:choose>
									<c:when test="${userVO.uniqId eq param.applcntId }">
										<input type="text" name="name" value="${userVO.name}" class="inputText width100p alignC" readOnly>
										<input type="hidden" name="esntlId" value="${userVO.uniqId}">
									</c:when>
									<c:otherwise>
										<c:forEach var="item" items="${userVO.adbCtsList }">
											<c:if test="${item.ctsEsntlId eq param.applcntId }">
												<input type="text" name="name" value="${userVO.name}" class="inputText width100p alignC" readOnly>
												<input type="hidden" name="esntlId" value="${item.ctsEsntlId}">
											</c:if>
										</c:forEach>
									</c:otherwise>
								</c:choose>
							</td>
							<td>
								<select name="otoTy" class="selectText width120">
									<option>시간외</option>
									<option>휴일</option>
								</select>
							</td>
							<td>
								<input type="hidden" name="sTime" />
								<select name="sHour" class="selectText width100">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="sMinute" class="selectText width100">
									<option>00</option>
									<option>30</option>
									<%-- <c:forEach var="mm" begin="0" end="59">
										<option>${mm < 10 ? "0".concat(mm) : mm }</option>
									</c:forEach> --%>
								</select> ~
								<input type="hidden" name="eTime" />
								<select name="eHour" class="selectText width100">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="eMinute" class="selectText width100">
									<option>00</option>
									<option>30</option>
									<%-- <c:forEach var="mm" begin="0" end="59">
										<option>${mm < 10 ? "0".concat(mm) : mm }</option>
									</c:forEach> --%>
								</select>
							</td>
							<td>
								<textarea name="otoCn" maxlength="1000" class="textArea width100p height50"></textarea>
							</td>
							<td>
								<textarea name="otoRm" maxlength="500" class="textArea width100p height50"></textarea>
							</td>
							<td>
								<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr id="eAddUser">
							<td colspan="8">
								<button type="button" class="btn_search width100 bgcolor14" onClick="fncFormAddUser();">사용자추가</button>
								<!-- <button type="button" class="btn" onClick="fncFormSave();">저장</button> -->
							</td>
						</tr>
					</tbody>
				</table>
				<div style="padding-top:5px;text-align: left; font-size: 15px;">
					<span>※ 초과근무명령은 인사관리규정(제55조 2항)에 의거하여 사전에 결재권자의 결재를 득한후 시행할수 있습니다.</span>
				</div>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
function fncFormRemove(obj) {
	if( confirm("삭제하시겠습니까?") ) {
		jQuery(obj).closest('tr').remove();
	}
}

function fncFormAddUser() {
	var pUrl = "<c:url value='/popup/popUserMulti.do'/>";
	window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
}

function fncFormAddUserCallback(returnValue) {
	var result = jQuery.parseJSON(returnValue);
	
	for( var i = 0; i < result.length; i++ ) {
		var url = '<c:url value="/sppartners/adb/selectAdbTree.do"/>';
		var param = 'treeId=INTERNAL&nodeType=user&nodeId='
				+ result[i].userId;
		jQuery.post(url, param,	function(data) {
			var dom = jQuery('#domAddUser').clone().removeAttr('id');
			
			dom.find('input[type="text"]').eq(0).val(data.userNm);
			dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
			
			jQuery('#eAddUser').before(dom.removeAttr('style'));
		});
	}
}

function fncFormSave() {
	
	var flag = false;
	jQuery('.trOtoCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		flag = true;
	});
	
	if( flag ) {
		var sjName = "";
		var sjCnt = 0;
		jQuery('.trOtoCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			
			var otoDate = jQuery('input[name="otoDate"]').val();
			var orgnztNm = jQuery('input[name="orgnztNm"]').val();
			
			var name = jQuery(this).find('input[name="name"]').val();
			var otoTy = jQuery(this).find('select[name="otoTy"]').val();
			var sTime = jQuery(this).find('select[name="sHour"]').val() + ":" 
						+ jQuery(this).find('select[name="sMinute"]').val();
			jQuery(this).find('input[name="sTime"]').val(sTime);
			var eTime = jQuery(this).find('select[name="eHour"]').val() + ":" 
						+ jQuery(this).find('select[name="eMinute"]').val();
			jQuery(this).find('input[name="eTime"]').val(eTime);
			
			var fullTime = sTime + '~' + eTime;
			var otoCn = jQuery(this).find('textarea[name="otoCn"]').text().replace(/\n/g, '\r\n');
			var otoRm = jQuery(this).find('textarea[name="otoRm"]').text().replace(/\n/g, '\r\n');
			
			// 품의서 제목 생성
			if( i > sjCnt ) {
				sjCnt = i;
			}
			if( i == 0 ) {
				sjName += name + ' ' + otoDate + ' ' + otoTy + ' ' + fullTime;
			}
			
			// 상세내용
			if( i == 0 ) {
				vHwpCtrl.MoveToField('상세내용', false, false, false);
				TableColumnContents(new Array(name, otoTy, fullTime, otoCn, otoRm));
			} else {
				TableAppendRowContents('상세내용', new Array(name, otoTy, fullTime, otoCn, otoRm));
			}
			
			// 근무일자
			vHwpCtrl.PutFieldText('근무일자', otoDate);
			
			// 부서명
			vHwpCtrl.PutFieldText('부서명', orgnztNm);
		});
		
		
		// 변수명 변경
		jQuery('input[name="otoDate"]').attr('name', 'otoCnsul.otoDate');
		jQuery('input[name="orgnztId"]').attr('name', 'otoCnsul.orgnztId');
		
		jQuery('.trOtoCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			jQuery(this).find('input[name="name"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].userNm');
			jQuery(this).find('input[name="esntlId"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].esntlId');
			jQuery(this).find('select[name="otoTy"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].otoTy');
			jQuery(this).find('input[name="sTime"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].sTime');
			jQuery(this).find('input[name="eTime"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].eTime');
			jQuery(this).find('textarea[name="otoCn"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].otoCn');
			jQuery(this).find('textarea[name="otoRm"]').attr('name', 'otoCnsul.otoCnsulDetailList['+i+'].otoRm');
			
		});
		
		if( sjCnt > 0 ) {
			sjName += ' 외' + sjCnt + '명';
		}
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	} else {
		alert('사용자를 추가해 주세요.');
		return false;
	}
}

//기존 한글 작성내용 삭제
function fncDeleteRow() {
	for( var i=1; i < delCnt; i++ ) {
		TableDeleteRow('상세내용');
	}
}

//미리보기
var delCnt = 0;
function fncFormPreView() {
	fncDeleteRow();
	delCnt = jQuery('.trOtoCnsul').not('#domAddUser').not('#eAddUser').length;
	
	jQuery('.trOtoCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		
		var otoDate = jQuery('input[name="otoDate"]').val();
		var orgnztNm = jQuery('input[name="orgnztNm"]').val();
		
		var name = jQuery(this).find('input[name="name"]').val();
		var otoTy = jQuery(this).find('select[name="otoTy"]').val();
		var sTime = jQuery(this).find('select[name="sHour"]').val() + ":" 
					+ jQuery(this).find('select[name="sMinute"]').val();
		jQuery(this).find('input[name="sTime"]').val(sTime);
		var eTime = jQuery(this).find('select[name="eHour"]').val() + ":" 
					+ jQuery(this).find('select[name="eMinute"]').val();
		jQuery(this).find('input[name="eTime"]').val(eTime);
		
		var fullTime = sTime + '~' + eTime;
		var otoCn = jQuery(this).find('textarea[name="otoCn"]').text().replace(/\n/g, '\r\n');
		var otoRm = jQuery(this).find('textarea[name="otoRm"]').text().replace(/\n/g, '\r\n');
		
		// 상세내용
		if( i == 0 ) {
			vHwpCtrl.MoveToField('상세내용', false, false, false);
			TableColumnContents(new Array(name, otoTy, fullTime, otoCn, otoRm));
		} else {
			TableAppendRowContents('상세내용', new Array(name, otoTy, fullTime, otoCn, otoRm));
		}
		
		// 근무일자
		vHwpCtrl.PutFieldText('근무일자', otoDate);
		
		// 부서명
		vHwpCtrl.PutFieldText('부서명', orgnztNm);
	});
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
</script>
