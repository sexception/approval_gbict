<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%); padding:10px;overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>교육신청서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write" style="table-layout:auto;">
					<colgroup>
						<col class="widthauto">
						<col class="widthauto">
						<col class="widthauto">
						<col class="width100">
					</colgroup>
					<thead>
						<tr>
							<th>소속</th>
							<th>직급</th>
							<th>성명</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trEduCnsul">
							<td>
								<input type="text" name="orgnztNm" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="rspofcNm" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="name" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId">
							</td>
							<td>
								<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr class="trEduCnsul">
							<td>
								<input type="text" name="orgnztNm" value="${userVO.orgnztNm}" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="rspofcNm" value="${userVO.rspofcNm}" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="name" value="${userVO.name}" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId" value="${userVO.uniqId}">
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
				<table class="table_write table_linebox">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th style="font-weight:600;">과정명</th>
							<td>
								<input type="text" name="eduSj" class="inputText width100p" maxlength="1000">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">기간(교육시간)</th>
							<td>
								<input type="text" name="eduDate" class="inputText width100p" maxlength="100">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">장소(지역)</th>
							<td>
								<input type="text" name="location" class="inputText width100p" maxlength="200">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">주관처</th>
							<td>
								<input type="text" name="superNm" class="inputText width100p" maxlength="200">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">교육비</th>
							<td>
								<input type="text" name="eduMoney" class="inputText width100p" maxlength="50">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">예산과목</th>
							<td>
								<input type="text" name="budgetCn" class="inputText width100p" maxlength="200">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">고용보험환급과정<br>해당여부</th>
							<td>
								<input type="text" name="returnCn" class="inputText width100p" maxlength="200">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">고용보험환급금액</th>
							<td>
								<input type="text" name="returnMoney" class="inputText width100p" maxlength="50">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">교육수강사유</th>
							<td>
								<textarea name="eduReason" maxlength="4000" class="textArea width100p height100"></textarea>
							</td>
						</tr>
					</tbody>
				</table>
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
			
			dom.find('input[type="text"]').eq(0).val(data.orgnztNm);
			dom.find('input[type="text"]').eq(1).val(data.rspofcNm);
			dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
			dom.find('input[type="text"]').eq(2).val(data.userNm);
			
			jQuery('#eAddUser').before(dom.removeAttr('style'));
		});
	}
}

function fncFormSave() {
	
	var flag = false;
	jQuery('.trEduCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
		flag = true;
	});
	
	if( flag ) {
		var sjName = jQuery('input[name="eduSj"]').val();
		var sjCnt = 0;
		jQuery('.trEduCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			
			var orgnztNm = jQuery(this).find('input[name="orgnztNm"]').val();
			var name = jQuery(this).find('input[name="name"]').val();
			var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
			
			// 품의서 제목 생성
			/* if( i > sjCnt ) {
				sjCnt = i;
			}
			if( i == 0 ) {
				sjName += name + ' ' + fullDate + ' ' + purpose + ' ' + location;
			} */
			
			// 참석자
			if( i == 0 ) {
				vHwpCtrl.MoveToField('참석자', false, false, false);
				TableColumnContents(new Array(orgnztNm, rspofcNm, name));
			} else {
				TableAppendRowContents('참석자', new Array(orgnztNm, rspofcNm, name));
			}
		});
		
		// 교육내용
		vHwpCtrl.PutFieldText('과정명', jQuery('input[name="eduSj"]').val());
		vHwpCtrl.PutFieldText('교육기간', jQuery('input[name="eduDate"]').val());
		vHwpCtrl.PutFieldText('장소', jQuery('input[name="location"]').val());
		vHwpCtrl.PutFieldText('주관처', jQuery('input[name="superNm"]').val());
		vHwpCtrl.PutFieldText('교육비', jQuery('input[name="eduMoney"]').val());
		vHwpCtrl.PutFieldText('예산과목', jQuery('input[name="budgetCn"]').val());
		vHwpCtrl.PutFieldText('환급여부', jQuery('input[name="returnCn"]').val());
		vHwpCtrl.PutFieldText('환급금액', jQuery('input[name="returnMoney"]').val());
		
		// 교육수강사유
		vHwpCtrl.PutFieldText('교육수강사유', jQuery('textarea[name="eduReason"]').text().replace(/\n/g, '\r\n'));
		
		
		// 변수명 변경
		jQuery('input[name="eduSj"]').attr('name', 'eduCnsul.eduSj');
		jQuery('input[name="eduDate"]').attr('name', 'eduCnsul.eduDate');
		jQuery('input[name="location"]').attr('name', 'eduCnsul.location');
		jQuery('input[name="superNm"]').attr('name', 'eduCnsul.superNm');
		jQuery('input[name="eduMoney"]').attr('name', 'eduCnsul.eduMoney');
		jQuery('input[name="budgetCn"]').attr('name', 'eduCnsul.budgetCn');
		jQuery('input[name="returnCn"]').attr('name', 'eduCnsul.returnCn');
		jQuery('input[name="returnMoney"]').attr('name', 'eduCnsul.returnMoney');
		
		jQuery('textarea[name="eduReason"]').attr('name', 'eduCnsul.eduReason');
		
		jQuery('.trEduCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			jQuery(this).find('input[name="name"]').attr('name', 'eduCnsul.eduCnsulDetailList['+i+'].userNm');
			jQuery(this).find('input[name="esntlId"]').attr('name', 'eduCnsul.eduCnsulDetailList['+i+'].esntlId');
		});
		
		/* if( sjCnt > 0 ) {
			sjName += ' 외' + sjCnt + '명';
		} */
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
		TableDeleteRow('참석자');
	}
}

//미리보기
var delCnt = 0;
function fncFormPreView() {
	fncDeleteRow();
	delCnt = jQuery('.trEduCnsul').not('#domAddUser').not('#eAddUser').length;
	
	jQuery('.trEduCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {

		var orgnztNm = jQuery(this).find('input[name="orgnztNm"]').val();
		var name = jQuery(this).find('input[name="name"]').val();
		var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
		
		// 참석자
		if( i == 0 ) {
			vHwpCtrl.MoveToField('참석자', false, false, false);
			TableColumnContents(new Array(orgnztNm, rspofcNm, name));
		} else {
			TableAppendRowContents('참석자', new Array(orgnztNm, rspofcNm, name));
		}

		// 교육내용
		vHwpCtrl.PutFieldText('과정명', jQuery('input[name="eduSj"]').val());
		vHwpCtrl.PutFieldText('교육기간', jQuery('input[name="eduDate"]').val());
		vHwpCtrl.PutFieldText('장소', jQuery('input[name="location"]').val());
		vHwpCtrl.PutFieldText('주관처', jQuery('input[name="superNm"]').val());
		vHwpCtrl.PutFieldText('교육비', jQuery('input[name="eduMoney"]').val());
		vHwpCtrl.PutFieldText('예산과목', jQuery('input[name="budgetCn"]').val());
		vHwpCtrl.PutFieldText('환급여부', jQuery('input[name="returnCn"]').val());
		vHwpCtrl.PutFieldText('환급금액', jQuery('input[name="returnMoney"]').val());

		// 교육수강사유
		vHwpCtrl.PutFieldText('교육수강사유', jQuery('textarea[name="eduReason"]').text().replace(/\n/g, '\r\n'));
	});
}
</script>
