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
					<i class="fa fa-th-large" aria-hidden="true"></i>출장복명서
				</h3>
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>검색</th>
							<td><input type="text" class="inputText width100p fl" placeholder="출장 품의서 검색" id="dtCnsul_sch"></td>
						</tr>
					</tbody>
				</table>
				<table class="table_write table_linebox" style="table-layout:auto;">
					<colgroup>
						<col class="widthauto">
						<col class="widthauto">
						<col class="widthauto">
						<col class="width100">
					</colgroup>
					<thead>
						<tr>
							<th style="font-weight:600;">소속</th>
							<th style="font-weight:600;">직위</th>
							<th style="font-weight:600;">성명</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trBtResult">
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
						<tr id="eAddUser" style="display:none;">
							<td colspan="8">
								<button type="button" class="btn_search width100 bgcolor14" onClick="fncFormAddUser();">사용자추가</button>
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
							<th style="font-weight:600;">출장목적</th>
							<td>
								<input type="text" name="btPurpose" class="inputText width100p alignC">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">출장기간</th>
							<td>
								<input type="text" name="btDate" class="inputText width100p alignC">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">출장지</th>
							<td>
								<input type="text" name="btLocation" class="inputText width100p alignC">
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">복명사항</th>
							<td>
								<textarea name="reportCn" maxlength="1000" class="textArea width100p height150"></textarea>
							</td>
						</tr>
						<tr>
							<th style="font-weight:600;">특기사항</th>
							<td>
								<input type="hidden" name="btTy" />
								<textarea name="specialNote" maxlength="1000" class="textArea width100p height150"></textarea>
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
			dom.find('input[type="text"]').eq(2).val(data.userNm);
			dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
			
			jQuery('#eAddUser').before(dom.removeAttr('style'));
		});
	}
}

function fncFormSave() {
	
	var flag = false;
	jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function(i) {
		flag = true;
	});
	
	if( flag ) {
		var sjName = "";
		var sjCnt = 0;
		jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function(i) {
			
			var orgnztNm = jQuery(this).find('input[name="orgnztNm"]').val();
			var name = jQuery(this).find('input[name="name"]').val();
			var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
			
			// 품의서 제목 생성
			if( i > sjCnt ) {
				sjCnt = i;
			}
			if( i == 0 ) {
				//sjName += name + ' ' + date + ' ' + purpose + ' ' + location;
				sjName += name + ' ' + jQuery('input[name="btDate"]').val() + ' ' + jQuery('input[name="btPurpose"]').val()
						+ ' ' + jQuery('input[name="btLocation"]').val(); 
			}
			
			// 출장자
			if( i == 0 ) {
				vHwpCtrl.MoveToField('출장자', false, false, false);
				TableColumnContents(new Array(orgnztNm, rspofcNm, name));
			} else {
				TableAppendRowContents('출장자', new Array(orgnztNm, rspofcNm, name));
			}
		});
		// 출장목적
		vHwpCtrl.PutFieldText('출장목적', jQuery('input[name="btPurpose"]').val());
		
		// 출장기간
		vHwpCtrl.PutFieldText('출장기간', jQuery('input[name="btDate"]').val());
		
		// 출장지
		vHwpCtrl.PutFieldText('출장지', jQuery('input[name="btLocation"]').val());
		
		// 복명사항
		vHwpCtrl.PutFieldText('복명사항', jQuery('textarea[name="reportCn"]').text().replace(/\n/g, '\r\n'));
		
		// 특기사항
		vHwpCtrl.PutFieldText('특기사항', jQuery('textarea[name="specialNote"]').text().replace(/\n/g, '\r\n'));
		
		
		// 변수명 변경
		jQuery('input[name="btPurpose"]').attr('name', 'btResult.btPurpose');
		jQuery('input[name="btDate"]').attr('name', 'btResult.btDate');
		jQuery('input[name="btLocation"]').attr('name', 'btResult.btLocation');
		jQuery('textarea[name="reportCn"]').attr('name', 'btResult.reportCn');
		jQuery('textarea[name="specialNote"]').attr('name', 'btResult.specialNote');
		jQuery('input[name="btTy"]').attr('name', 'btResult.btTy');
		
		jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function(i) {
			jQuery(this).find('input[name="esntlId"]').attr('name', 'btResult.btResultDetailList['+i+'].esntlId');
		});
		if( sjCnt > 0 ) {
			sjName += ' 외' + sjCnt + '명';
		}
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	} else {
		alert('출장품의서를 선택해 주세요.');
		return false;
	}
	
}

function fncDeleteRow() {
	for( var i=1; i < delCnt; i++ ) {
		TableDeleteRow('출장자');
	}
}

//미리보기
var delCnt = 0;
function fncFormPreView() {
	fncDeleteRow();
	delCnt = jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').length;
	
	jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function(i) {
		
		var orgnztNm = jQuery(this).find('input[name="orgnztNm"]').val();
		var name = jQuery(this).find('input[name="name"]').val();
		var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
		
		// 출장자
		if( i == 0 ) {
			vHwpCtrl.MoveToField('출장자', false, false, false);
			TableColumnContents(new Array(orgnztNm, rspofcNm, name));
		} else {
			TableAppendRowContents('출장자', new Array(orgnztNm, rspofcNm, name));
		}
		
		// 출장목적
		vHwpCtrl.PutFieldText('출장목적', jQuery('input[name="btPurpose"]').val());
		
		// 출장기간
		vHwpCtrl.PutFieldText('출장기간', jQuery('input[name="btDate"]').val());
		
		// 출장지
		vHwpCtrl.PutFieldText('출장지', jQuery('input[name="btLocation"]').val());
		
		// 복명사항
		vHwpCtrl.PutFieldText('복명사항', jQuery('textarea[name="reportCn"]').text().replace(/\n/g, '\r\n'));
		
		// 특기사항
		vHwpCtrl.PutFieldText('특기사항', jQuery('textarea[name="specialNote"]').text().replace(/\n/g, '\r\n'));
		
	});
}

/* 출장품의서 검색 */
(function() {
	$.post('<c:url value="/efd/draft/SelectDtCnsulListToJson.do"/>', '', function(data) {
		if( data.length == 0 ) {
			alert('복명할 출장품의서가 없습니다.');
		}
		var dtCnsulList = [];
		for (var i = 0, n = data.length; i < n; i++) {
			var dtCnsul = data[i];
			var info = {data : dtCnsul, value : '[' + dtCnsul.cmd + '] ' + dtCnsul.cnsulSj };
			dtCnsulList.push(info);
		}
		
		$('#dtCnsul_sch').autocomplete({
			autoFocus: true,
			minLength: 0,
			source: dtCnsulList,
			select: function(event, ui) {
				var cmd = ui.item.data.cmd;
				jQuery('input[name="btTy"]').val(cmd);
				
				if( cmd == '국내' ) {
					var pUrl = '<c:url value="/efd/draft/SelectDtCnsulToJson.do"/>'; 
					jQuery.post(pUrl, {"cnsulId": ui.item.data.cnsulId}, function(data) {
						
						// 기존 출장자 삭제
						jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function() {
							jQuery(this).remove();
						});
						
						$.each(data.dtCnsulDetailList, function(i, val) {
							var dom = jQuery('#domAddUser').clone().removeAttr('id');
							
							dom.find('input[type="text"]').eq(0).val(val.orgnztNm);
							dom.find('input[type="text"]').eq(1).val(val.rspofcNm);
							dom.find('input[type="hidden"]').eq(0).val(val.esntlId);
							dom.find('input[type="text"]').eq(2).val(val.userNm);
							
							jQuery('#eAddUser').before(dom.removeAttr('style'));
							
							if( i == 0 ) {
								jQuery('input[name="btPurpose"]').val(val.dtPurpose);
								jQuery('input[name="btDate"]').val(val.sDate + '~' + val.eDate);
								jQuery('input[name="btLocation"]').val(val.dtLocation);
							}
						});
						
						var tmpReportCn = "";
						tmpReportCn += '가. 회 의 명 : ' + data.dtCnsulDetailList[0].dtPurpose + '\n';
						tmpReportCn += '나. 시    간 : ' + data.dateCn + '\n';
						tmpReportCn += '다. 장    소 : ' + data.locationCn + '\n';
						tmpReportCn += '라. 참 석 자 : ' + data.participantCn + '\n';
						tmpReportCn += '마. 주요내용 : ' + data.route;
						
						jQuery('textarea[name="reportCn"]').text(tmpReportCn);
						
						jQuery('#eAddUser').removeAttr('style');
						
					});
				} else {
					var pUrl = '<c:url value="/efd/draft/SelectBtCnsulToJson.do"/>'; 
					jQuery.post(pUrl, {"cnsulId": ui.item.data.cnsulId}, function(data) {
						
						// 기존 출장자 삭제
						jQuery('.trBtResult').not('#domAddUser').not('#eAddUser').each(function() {
							jQuery(this).remove();
						});
						
						var dom = jQuery('#domAddUser').clone().removeAttr('id');
							
						dom.find('input[type="text"]').eq(0).val(data.orgnztNm);
						dom.find('input[type="text"]').eq(1).val(data.rspofcNm);
						dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
						dom.find('input[type="text"]').eq(2).val(data.userNm);
							
						jQuery('#eAddUser').before(dom.removeAttr('style'));
							
						jQuery('input[name="btPurpose"]').val(data.btPurpose);
						jQuery('input[name="btDate"]').val(data.sDate + '~' + data.eDate);
						jQuery('input[name="btLocation"]').val(data.btLocation);
							
						jQuery('textarea[name="reportCn"]').text(data.btPurpose);
						
						jQuery('#eAddUser').attr('style', 'display:none;');
					});
				}
			},
			focus: function( event, ui ) {
				event.preventDefault();
			}
		});
	});
})();
</script>
