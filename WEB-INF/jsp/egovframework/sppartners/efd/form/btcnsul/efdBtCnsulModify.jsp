<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%);  overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>해외출장품의서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="width200">
						<col class="width150">
						<col class="width200">
						<col class="width150">
						<col class="width200">
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>소속</th>
							<td>
								<input type="text" name="btCnsul.orgnztNm" value="${btCnsul.orgnztNm}" class="inputText width100p alignC" readOnly>
							</td>
							<th>성명</th>
							<td>
								<input type="text" name="btCnsul.userNm" value="${btCnsul.userNm}" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="btCnsul.esntlId" value="${btCnsul.esntlId}">
							</td>
							<th>출장국</th>
							<td>
								<input type="text" name="btCnsul.btLocation" value="${btCnsul.btLocation }" class="inputText width100p">
							</td>
							<th>출장기간</th>
							<td class="alignL">
								<input type="text" class="inputText width100" name="btCnsul.sDate" value="${btCnsul.sDate }" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> ~
								<input type="text" class="inputText width100" name="btCnsul.eDate" value="${btCnsul.eDate }" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a>
							</td>
						</tr>
						<!-- <tr>
							<td colspan="8">
								<button type="button" class="btn" onClick="fncFormSelUser();">사용자선택</button>
								<button type="button" class="btn" onClick="fncFormSave();">저장</button>
							</td>
						</tr> -->
						<tr>
							<th>출장목적 및 내용</th>
							<td colspan="7">
								<textarea name="btCnsul.btPurpose" maxlength="1000" class="textArea width100p height100">${btCnsul.btPurpose }</textarea>
							</td>
						</tr>
						<tr>
							<th>출장 일정</th>
							<td colspan="7">
								<textarea name="btCnsul.btSchedule" maxlength="1000" class="textArea width100p height100">${btCnsul.btSchedule }</textarea>
							</td>
						</tr>
					</tbody>
				</table>
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
						<col class="width50">
						<col class="width100">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th colspan="5" style="font-weight:600;">소요예산 신청</th>
						</tr>
						<tr>
							<th style="font-weight:600;">항공임</th>
							<td>
								<input type="text" name="btCnsul.bTicketCost" value="${btCnsul.bTicketCost }" class="inputText width100p alignC">
							</td>
							<th colspan="2" style="font-weight:600;">식비</th>
							<td>
								<input type="text" name="btCnsul.bEatCost" value="${btCnsul.bEatCost }" class="inputText width100p alignC">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">현지교통비</th>
							<td>
								<input type="text" name="btCnsul.bTransCost" value="${btCnsul.bTransCost }" class="inputText width100p alignC">
							</td>
							<th rowspan="2" style="font-weight:600;">기<br/>타<br/>경<br/>비</th>
							<th style="font-weight:600;">활동비</th>
							<td>
								<input type="text" name="btCnsul.bPlayCost" value="${btCnsul.bPlayCost }" class="inputText width100p alignC">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">일비</th>
							<td>
								<input type="text" name="btCnsul.bDayCost" value="${btCnsul.bDayCost }" class="inputText width100p alignC">
							</td>
							<th></th>
							<td></td>
						</tr>
						<tr>
							<th style="font-weight:600;">숙박비</th>
							<td>
								<input type="text" name="btCnsul.bHouseCost" value="${btCnsul.bHouseCost }" class="inputText width100p alignC">
							</td>
							<th colspan="2"></th>
							<td></td>
						</tr>
					</tbody>
				</table>
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
						<col class="width50">
						<col class="width100">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th colspan="5" style="font-weight:600;">출장비 지급내역(주관부서 작성)</th>
						</tr>
						<tr>
							<th style="font-weight:600;">항공임</th>
							<td>
								<input type="text" name="btCnsul.aTicketCost" value="${btCnsul.aTicketCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
							<th colspan="2" style="font-weight:600;">식비</th>
							<td>
								<input type="text" name="btCnsul.aEatCost" value="${btCnsul.aEatCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">현지교통비</th>
							<td>
								<input type="text" name="btCnsul.aTransCost" value="${btCnsul.aTransCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
							<th rowspan="2" style="font-weight:600;">기<br/>타<br/>경<br/>비</th>
							<th style="font-weight:600;">활동비</th>
							<td>
								<input type="text" name="btCnsul.aPlayCost" value="${btCnsul.aPlayCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">일비</th>
							<td>
								<input type="text" name="btCnsul.aDayCost" value="${btCnsul.aDayCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
							<th></th>
							<td></td>
						</tr>
						<tr>
							<th style="font-weight:600;">숙박비</th>
							<td>
								<input type="text" name="btCnsul.aHouseCost" value="${btCnsul.aHouseCost }" class="inputText width100p alignC" onkeyup="fncSumCost(this);" onfocus="this.select()">
							</td>
							<th colspan="2" style="font-weight:600;">합계</th>
							<td>
								<input type="text" name="btCnsul.aTotalCost" value="${btCnsul.aTotalCost }" class="inputText width100p alignC" readonly>
							</td>
						</tr>
					</tbody>
				</table>
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th style="font-weight:600;">사용예산</th>
							<td>
								<select name="btCnsul.budgetTy" class="selectText width100">
									<option <c:if test="${btCnsul.budgetTy eq '수탁사업' }">selected</c:if>>수탁사업</option>
									<option <c:if test="${btCnsul.budgetTy eq '일반출장' }">selected</c:if>>일반출장</option>
								</select>
							</td>
							<td>
								<textarea name="btCnsul.budgetCn" maxlength="1000" class="textArea width100p height100">${btCnsul.budgetCn }</textarea>
							</td>
						</tr>
						<!-- <tr>
							<th>이동경로</th>
							<td colspan="2">
								<textarea name="route" maxlength="1000" class="textArea width100p height100"></textarea>
							</td>
						</tr> -->
					</tbody>
				</table>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">

function fncSumCost(obj) {
	if( obj.value == '' ) {
		return obj.value = 0;
	}
	var ticketCost = jQuery('input[name="btCnsul.aTicketCost"]').val();
	var transCost = jQuery('input[name="btCnsul.aTransCost"]').val();
	var dayCost = jQuery('input[name="btCnsul.aDayCost"]').val();
	var houseCost = jQuery('input[name="btCnsul.aHouseCost"]').val();
	var eatCost = jQuery('input[name="btCnsul.aEatCost"]').val();
	var playCost = jQuery('input[name="btCnsul.aPlayCost"]').val();
	var totalCost = jQuery('input[name="btCnsul.aTotalCost"]');
	
	var sum = uncomma(ticketCost) + uncomma(transCost) + uncomma(dayCost) + uncomma(houseCost) + uncomma(eatCost) + uncomma(playCost);
	totalCost.val(comma(sum));
	inputNumberFormat(obj);
}

function fncFormSelUser() {
	var pUrl = "<c:url value='/popup/popUserOne.do'/>";
	window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
}

function showModalDialogCallback(returnValue) {
	var result = jQuery.parseJSON(returnValue);
	jQuery('input[name="btCnsul.userNm"]').val(result.userNm);
	jQuery('input[name="btCnsul.orgnztNm"]').val(result.orgnztNm);
	jQuery('input[name="btCnsul.esntlId"]').val(result.esntlId);
}

function fncFormSave() {
	
	var flag = true;
	jQuery('.trBtCnsul').each(function(i) {
	});
	
	if( flag ) {
		var sjName = "";
		
		var orgnztNm = jQuery('input[name="btCnsul.orgnztNm"]').val();
		var name = jQuery('input[name="btCnsul.userNm"]').val();
		var location = jQuery('input[name="btCnsul.btLocation"]').val();
		var sDate = jQuery('input[name="btCnsul.sDate"]').val();
		var eDate = jQuery('input[name="btCnsul.eDate"]').val();
		var fullDate = sDate + '~' + eDate;
		var purpose = jQuery('textarea[name="btCnsul.btPurpose"]').text();
		var schedule = jQuery('textarea[name="btCnsul.btSchedule"]').text();
		
		var bTicketCost = jQuery('input[name="btCnsul.bTicketCost"]').val();
		var bTransCost = jQuery('input[name="btCnsul.bTransCost"]').val();
		var bDayCost = jQuery('input[name="btCnsul.bDayCost"]').val();
		var bHouseCost = jQuery('input[name="btCnsul.bHouseCost"]').val();
		var bEatCost = jQuery('input[name="btCnsul.bEatCost"]').val();
		var bPlayCost = jQuery('input[name="btCnsul.bPlayCost"]').val();
		
		var aTicketCost = jQuery('input[name="btCnsul.aTicketCost"]').val();
		var aTransCost = jQuery('input[name="btCnsul.aTransCost"]').val();
		var aDayCost = jQuery('input[name="btCnsul.aDayCost"]').val();
		var aHouseCost = jQuery('input[name="btCnsul.aHouseCost"]').val();
		var aEatCost = jQuery('input[name="btCnsul.aEatCost"]').val();
		var aPlayCost = jQuery('input[name="btCnsul.aPlayCost"]').val();
		var aTotalCost = jQuery('input[name="btCnsul.aTotalCost"]').val();
		
		var budgetTy = jQuery('select[name="btCnsul.budgetTy"]').val();
		var budgetCn = jQuery('textarea[name="btCnsul.budgetCn"]').text();
		
		// 품의서 제목 생성
		var tmpFullDate = fullDate;
		if( sDate == eDate ) {
			tmpFullDate = sDate;
		}
		sjName += name + ' '+ tmpFullDate + ' ' + location;
		
		// 출장내용
		vHwpCtrl.PutFieldText('소속', orgnztNm);
		vHwpCtrl.PutFieldText('출장자', name);
		vHwpCtrl.PutFieldText('출장지', location);
		vHwpCtrl.PutFieldText('출장기간_시작일', sDate);
		vHwpCtrl.PutFieldText('출장기간_종료일', eDate);
		vHwpCtrl.PutFieldText('출장목적', purpose.replace(/\n/g, '\r\n'));
		vHwpCtrl.PutFieldText('출장일정', schedule.replace(/\n/g, '\r\n'));
		
		// 소요예산 신청
		vHwpCtrl.PutFieldText('소요예산_항공임', bTicketCost);
		vHwpCtrl.PutFieldText('소요예산_현지교통비', bTransCost);
		vHwpCtrl.PutFieldText('소요예산_일비', bDayCost);
		vHwpCtrl.PutFieldText('소요예산_숙박비', bHouseCost);
		vHwpCtrl.PutFieldText('소요예산_식비', bEatCost);
		vHwpCtrl.PutFieldText('소요예산_활동비', bPlayCost);
		
		// 출장비 지급내역(주간부서 작성)
		vHwpCtrl.PutFieldText('지급내역_항공임', aTicketCost);
		vHwpCtrl.PutFieldText('지급내역_현지교통비', aTransCost);
		vHwpCtrl.PutFieldText('지급내역_일비', aDayCost);
		vHwpCtrl.PutFieldText('지급내역_숙박비', aHouseCost);
		vHwpCtrl.PutFieldText('지급내역_식비', aEatCost);
		vHwpCtrl.PutFieldText('지급내역_활동비', aPlayCost);
		vHwpCtrl.PutFieldText('지급내역_합계', aTotalCost);
		
		// 사용예산
		vHwpCtrl.PutFieldText('사용예산1', budgetTy.replace(/\n/g, '\r\n'));
		vHwpCtrl.PutFieldText('사용예산2', budgetCn.replace(/\n/g, '\r\n'));
		
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	} else {
		return false;
	}
	
}

</script>
