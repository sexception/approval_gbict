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
					<i class="fa fa-th-large" aria-hidden="true"></i>초과근무내역서
				</h3>
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>검색</th>
							<td><input type="text" class="inputText width400 fl" placeholder="초과근무명령서 검색" id="otsCnsul_sch"></td>
						</tr>
					</tbody>
				</table>
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th style="font-weight:600;">근무일자</th>
							<td class="alignL">
								<!-- <a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> -->
								<input type="text" class="inputText width150 datepic" name="otsDate" readonly>
								<a href="#">
									<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
								</a>
							</td>
							<th style="font-weight:600;">부서명</th>
							<td>
								<input type="text" name="orgnztNm" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="orgnztId" class="inputText width100p alignC">
							</td>
						</tr>
					</tbody>
				</table>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="width150">
						<col class="width500">
						<col class="widthauto">
						<col class="width200">
					</colgroup>
					<thead>
						<tr>
							<th style="font-weight:600;">성명</th>
							<th style="font-weight:600;">종류</th>
							<th style="font-weight:600;">근무시간</th>
							<th style="font-weight:600;">업무추진실적(구체적으로 기재, 명령후 시간변경 사유 등)</th>
							<th style="font-weight:600;">비고</th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trOtsCnsul">
							<td>
								<input type="text" name="name" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId">
							</td>
							<td>
								<select name="otsTy" class="selectText width120">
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
								<textarea name="otsCn" maxlength="1000" class="textArea width100p height50"></textarea>
							</td>
							<td>
								<textarea name="otsRm" maxlength="500" class="textArea width100p height50"></textarea>
							</td>
							<!-- <td>
								<button type="button" class="btn" onClick="fncFormRemove(this);">삭제</button>
							</td> -->
						</tr>
						<%-- <tr class="trOtsCnsul">
							<td>
								<input type="text" name="name" value="${userVO.name}" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId" value="${userVO.uniqId}">
							</td>
							<td>
								<select name="otoTy" class="selectText width100">
									<option>시간외</option>
									<option>휴일</option>
								</select>
							</td>
							<td>
								<input type="hidden" name="sTime" />
								<select name="sHour" class="selectText width50">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="sMinute" class="selectText width50">
									<option>00</option>
									<option>30</option>
								</select> ~
								<input type="hidden" name="eTime" />
								<select name="eHour" class="selectText width50">
									<c:forEach var="hh" begin="9" end="22">
										<option>${hh < 10 ? "0".concat(hh) : hh }</option>
									</c:forEach>
								</select> :
								<select name="eMinute" class="selectText width50">
									<option>00</option>
									<option>30</option>
								</select>
							</td>
							<td>
								<textarea name="otoCn" maxlength="1000" class="textArea width100p height100"></textarea>
							</td>
							<td>
								<textarea name="otoRm" maxlength="500" class="textArea width100p height100"></textarea>
							</td>
							<td>
								<button type="button" class="btn" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr id="eAddUser">
							<td colspan="8">
								<button type="button" class="btn" onClick="fncFormAddUser();">사용자추가</button>
								<!-- <button type="button" class="btn" onClick="fncFormSave();">저장</button> -->
							</td>
						</tr> --%>
					</tbody>
				</table>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
function fncFormSave() {
	
	var flag = false;
	jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		flag = true;
	});
	
	if( flag ) {
		var sjName = "";
		var sjCnt = 0;
		jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			
			var otsDate = jQuery('input[name="otsDate"]').val();
			var orgnztNm = jQuery('input[name="orgnztNm"]').val();
			
			var name = jQuery(this).find('input[name="name"]').val();
			var otsTy = jQuery(this).find('select[name="otsTy"]').val();
			var sTime = jQuery(this).find('select[name="sHour"]').val() + ":" 
						+ jQuery(this).find('select[name="sMinute"]').val();
			jQuery(this).find('input[name="sTime"]').val(sTime);
			var eTime = jQuery(this).find('select[name="eHour"]').val() + ":" 
						+ jQuery(this).find('select[name="eMinute"]').val();
			jQuery(this).find('input[name="eTime"]').val(eTime);
			
			var fullTime = sTime + '~' + eTime;
			var otsCn = jQuery(this).find('textarea[name="otsCn"]').text().replace(/\n/g, '\r\n');
			var otsRm = jQuery(this).find('textarea[name="otsRm"]').text().replace(/\n/g, '\r\n');
			
			// 품의서 제목 생성
			if( i > sjCnt ) {
				sjCnt = i;
			}
			if( i == 0 ) {
				sjName += name + ' ' + otsDate + ' ' + otsTy + ' ' + fullTime;
			}
			
			// 상세내용
			if( i == 0 ) {
				vHwpCtrl.MoveToField('상세내용', false, false, false);
				TableColumnContents(new Array(name, otsTy, fullTime, otsCn, otsRm));
			} else {
				TableAppendRowContents('상세내용', new Array(name, otsTy, fullTime, otsCn, otsRm));
			}
			
			// 근무일자
			vHwpCtrl.PutFieldText('근무일자', otsDate);
			
			// 부서명
			vHwpCtrl.PutFieldText('부서명', orgnztNm);
		});
		
		
		// 변수명 변경
		jQuery('input[name="otsDate"]').attr('name', 'otsCnsul.otsDate');
		jQuery('input[name="orgnztId"]').attr('name', 'otsCnsul.orgnztId');
		
		jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			jQuery(this).find('input[name="name"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].userNm');
			jQuery(this).find('input[name="esntlId"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].esntlId');
			jQuery(this).find('select[name="otsTy"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].otsTy');
			jQuery(this).find('input[name="sTime"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].sTime');
			jQuery(this).find('input[name="eTime"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].eTime');
			jQuery(this).find('textarea[name="otsCn"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].otsCn');
			jQuery(this).find('textarea[name="otsRm"]').attr('name', 'otsCnsul.otsCnsulDetailList['+i+'].otsRm');
			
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
	delCnt = jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').length;
	
	jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		
		var otsDate = jQuery('input[name="otsDate"]').val();
		var orgnztNm = jQuery('input[name="orgnztNm"]').val();
		
		var name = jQuery(this).find('input[name="name"]').val();
		var otsTy = jQuery(this).find('select[name="otsTy"]').val();
		var sTime = jQuery(this).find('select[name="sHour"]').val() + ":" 
					+ jQuery(this).find('select[name="sMinute"]').val();
		jQuery(this).find('input[name="sTime"]').val(sTime);
		var eTime = jQuery(this).find('select[name="eHour"]').val() + ":" 
					+ jQuery(this).find('select[name="eMinute"]').val();
		jQuery(this).find('input[name="eTime"]').val(eTime);
		
		var fullTime = sTime + '~' + eTime;
		var otsCn = jQuery(this).find('textarea[name="otsCn"]').text().replace(/\n/g, '\r\n');
		var otsRm = jQuery(this).find('textarea[name="otsRm"]').text().replace(/\n/g, '\r\n');
		
		// 상세내용
		if( i == 0 ) {
			vHwpCtrl.MoveToField('상세내용', false, false, false);
			TableColumnContents(new Array(name, otsTy, fullTime, otsCn, otsRm));
		} else {
			TableAppendRowContents('상세내용', new Array(name, otsTy, fullTime, otsCn, otsRm));
		}
		
		// 근무일자
		vHwpCtrl.PutFieldText('근무일자', otsDate);
		
		// 부서명
		vHwpCtrl.PutFieldText('부서명', orgnztNm);
	});
	
}

/* 출장품의서 검색 */
(function() {
	var frm = jQuery('form[name="cnsulVO"]');
	var applcntId = frm.find('select[name="applcntId"]').val();
	$.post('<c:url value="/efd/draft/SelectOtoCnsulListToJson.do"/>', {applcntId : applcntId}, function(data) {
		if( data.length == 0 ) {
			alert('검색할 초과근무 명령서가 없습니다.');
		}
		var otoCnsulList = [];
		for (var i = 0, n = data.length; i < n; i++) {
			var otoCnsul = data[i];
			var info = {data : otoCnsul, value : otoCnsul.cnsulSj };
			otoCnsulList.push(info);
		}
		
		$('#otsCnsul_sch').autocomplete({
			autoFocus: true,
			minLength: 0,
			source: otoCnsulList,
			select: function(event, ui) {
				
				var pUrl = '<c:url value="/efd/draft/SelectOtoCnsulToJson.do"/>'; 
				jQuery.post(pUrl, {"cnsulId": ui.item.data.cnsulId}, function(data) {
					
					// 기존 출장자 삭제
					jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function() {
						jQuery(this).remove();
					});
					
					$.each(data.otoCnsulDetailList, function(i, val) {
						var dom = jQuery('#domAddUser').clone().removeAttr('id');
						
						dom.find('input[type="text"]').eq(0).val(val.userNm);
						dom.find('input[type="hidden"]').eq(0).val(val.esntlId);
						
						dom.find('select[name="otsTy"]').val(val.otoTy);
						
						// 근무시간
						var sTime = val.sTime.split(':');
						dom.find('select[name="sHour"]').val(sTime[0]);
						dom.find('select[name="sMinute"]').val(sTime[1]);
						var eTime = val.eTime.split(':');
						dom.find('select[name="eHour"]').val(eTime[0]);
						dom.find('select[name="eMinute"]').val(eTime[1]);
						
						dom.find('textarea[name="otsCn"]').text(val.otoCn);
						dom.find('textarea[name="otsRm"]').text(val.otoRm);
						
						jQuery('#domAddUser').closest('tbody').append(dom.removeAttr('style'));
					});
					jQuery('input[name="otsDate"]').val(data.otoDate);
					jQuery('input[name="orgnztNm"]').val(data.orgnztNm);
					jQuery('input[name="orgnztId"]').val(data.orgnztId);
					
					// 근거문서 자동 등록
					var frm = jQuery('form[name="cnsulVO"]');
					var basisDoc = frm.find('input[name="basisDoc"]').val(data.cnsulId);
					fncPopBasisDocListView();
				});
			},
			focus: function( event, ui ) {
				event.preventDefault();
			}
		});
	});
})();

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
