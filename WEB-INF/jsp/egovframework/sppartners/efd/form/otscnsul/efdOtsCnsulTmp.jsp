<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%); overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>초과근무내역서
				</h3>
				<table class="tablewrite">
					<colgroup>
						<col class="width200">
						<col class="widthauto">
						<col class="width200">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>근무일자</th>
							<td class="alignL">
								<input type="text" class="inputText width150" name="otsDate" value="${otsCnsul.otsDate }" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a>
							</td>
							<th>부서명</th>
							<td>
								<input type="text" name="orgnztNm" value="${otsCnsul.orgnztNm }" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="orgnztId" value="${otsCnsul.orgnztId }" class="inputText width100p alignC">
							</td>
						</tr>
					</tbody>
				</table>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="tablewrite">
					<colgroup>
						<col class="width200">
						<col class="width200">
						<col class="width500">
						<col class="widthauto">
						<col class="width200">
					</colgroup>
					<thead>
						<tr>
							<th>성명</th>
							<th>종류</th>
							<th>근무시간</th>
							<th>근무하여야할일<br/>(구체적으로)</th>
							<th>비고</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${otsCnsul.otsCnsulDetailList }">
							<tr class="trOtsCnsul">
								<td>
									<input type="text" name="name" value="${item.userNm}" class="inputText width100p alignC" readOnly>
									<input type="hidden" name="esntlId" value="${item.esntlId}">
								</td>
								<td>
									<select name="otsTy" class="selectText width100">
										<option <c:if test="${item.otsTy eq '시간외' }">selected</c:if>>시간외</option>
										<option <c:if test="${item.otsTy eq '휴일' }">selected</c:if>>휴일</option>
									</select>
								</td>
								<td>
									<input type="hidden" name="sTime" value="${item.sTime }"/>
									<select name="sHour" class="selectText width100">
										<c:forEach var="hh" begin="9" end="22">
											<c:set var="cHH" value='${hh < 10 ? "0".concat(hh) : hh }'/>
											<option <c:if test="${fn:substringBefore(item.sTime, ':') eq cHH }">selected</c:if>>${cHH }</option>
										</c:forEach>
									</select> :
									<select name="sMinute" class="selectText width100">
										<option <c:if test="${fn:substringAfter(item.sTime, ':') eq '00' }">selected</c:if>>00</option>
										<option <c:if test="${fn:substringAfter(item.sTime, ':') eq '30' }">selected</c:if>>30</option>
										<%-- <c:forEach var="mm" begin="0" end="59">
											<c:set var="cMM" value='${mm < 10 ? "0".concat(mm) : mm }'/>
											<option <c:if test="${fn:substringAfter(item.sTime, ':') eq cMM }">selected</c:if>>${cMM }</option>
										</c:forEach> --%>
									</select> ~
									<input type="hidden" name="eTime" value="${item.eTime }" />
									<select name="eHour" class="selectText width100">
										<c:forEach var="hh" begin="9" end="22">
											<c:set var="cHH" value='${hh < 10 ? "0".concat(hh) : hh }'/>
											<option <c:if test="${fn:substringBefore(item.eTime, ':') eq cHH }">selected</c:if>>${cHH }</option>
										</c:forEach>
									</select> :
									<select name="eMinute" class="selectText width100">
										<option <c:if test="${fn:substringAfter(item.eTime, ':') eq '00' }">selected</c:if>>00</option>
										<option <c:if test="${fn:substringAfter(item.eTime, ':') eq '30' }">selected</c:if>>30</option>
										<%-- <c:forEach var="mm" begin="0" end="59">
											<c:set var="cMM" value='${mm < 10 ? "0".concat(mm) : mm }'/>
											<option <c:if test="${fn:substringAfter(item.eTime, ':') eq cMM }">selected</c:if>>${cMM }</option>
										</c:forEach> --%>
									</select>
								</td>
								<td>
									<textarea name="otsCn" maxlength="1000" class="textArea width100p height100">${item.otsCn }</textarea>
								</td>
								<td>
									<textarea name="otsRm" maxlength="500" class="textArea width100p height100">${item.otsRm }</textarea>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
var delCnt = parseInt('${otsCnsul.otsCnsulDetailList.size()}');

function fncDeleteRow() {
	for( var i=1; i < delCnt; i++ ) {
		TableDeleteRow('상세내용');
	}
}
function fncFormSave() {
	
	var flag = false;
	jQuery('.trOtsCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		flag = true;
	});
	
	if( flag ) {
		//fncDeleteRow();
		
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
</script>
