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
					<i class="fa fa-th-large" aria-hidden="true"></i>국내출장품의서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write">
					<colgroup>
						<col class="width70">
						<col class="width100">
						<col class="widthauto">
						<col class="width300">
						<col class="width100">
						<col class="width200">
						<col class="width200">
						<col class="width70">
					</colgroup>
					<thead>
						<tr class="btmline">
							<th>성명</th>
							<th>직위</th>
							<th>출장명</th>
							<th>기간</th>
							<th>출장지</th>
							<th>주유소 평균가격</th>
							<th>지급내역</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trDtCnsul">
							<td rowspan="2">
								<input type="text" name="name" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId">
								<input type="hidden" name="trans">
								<input type="hidden" name="dtHouse">
							</td>
							<td rowspan="2">
								<input type="text" name="rspofcNm" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="dtPurpose" class="inputText width100p">
							</td>
							<td>
								<input type="text" class="inputText width100" name="sDate" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> ~
								<input type="text" class="inputText width100" name="eDate" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a>
							</td>
							<td>
								<input type="text" name="dtLocation" class="inputText width100p" placeholder="대구시">
							</td>
							<td rowspan="2">
								<table class="table_write">
									<colgroup>
										<col class="width50">
										<col class="widthauto">
									</colgroup>
									<tbody>
										<tr>
											<th>주유소<br>제품<br>종류</th>
											<td>
												<select name="avgAllPrice" class="selectText width100">
													<option>선택</option>
													<!-- <option value="고급휘발유">고급휘발유</option> -->
													<option value="휘발유">휘발유</option>
													<!-- <option value="자동차용경유">자동차용경유</option>
													<option value="자동차용부탄">자동차용부탄</option>
													<option value="실내등유">실내등유</option> -->
												</select>
											</td>
										</tr>
										<tr>
											<th>전국<br>주유소<br>평균값</th>
											<td><input type="text" name="price" value="0" class="inputText width100p" onkeyup="fncAverageCost(this);" onfocus="this.select()" readonly></td>
										</tr>
										<tr>
											<th>킬로<br>미터<br>(km)</th>
											<td><input type="text" name="kilometer" value="0" class="inputText width100p" onkeyup="fncAverageCost(this);" onfocus="this.select()"></td>
										</tr>
									</tbody>
								</table>
							</td>
							<td rowspan="2">
								<table class="table_write">
									<colgroup>
										<col class="width50">
										<col class="widthauto">
									</colgroup>
									<tbody>
										<tr>
											<th>교통비</th>
											<td><input type="text" name="transCost" value="0" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
										</tr>
										<tr>
											<th>일비</th>
											<td><input type="text" name="dayCost" value="0" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
										</tr>
										<tr>
											<th>숙박비</th>
											<td><input type="text" name="houseCost" value="0" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
										</tr>
										<tr>
											<th>식비</th>
											<td><input type="text" name="eatCost" value="0" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
										</tr>
										<tr>
											<th>합계</th>
											<td><input type="text" name="totalCost" value="0" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
										</tr>
									</tbody>
								</table>
							</td>
							<td rowspan="2">
								<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr style="display:none;">
							<td colspan="3">
								<table class="tablewriteSolid">
									<colgroup>
										<col class="widthauto">
									</colgroup>
									<tbody>
										<tr>
											<th colspan="11">교통수단</th>
											<th colspan="12">숙박</th>
										</tr>
										<tr>
											<th colspan="2">버스</th>
											<th colspan="2">철도</th>
											<th colspan="2">항공기</th>
											<th colspan="2">법인차량</th>
											<th colspan="3">자가차량</th>
											<th rowspan="2">시중<br/>숙박</th>
											<th rowspan="2">자택<br/>(숙박제공포함)</th>
										</tr>
										<tr>
											<th>왕복</th>
											<th>편도</th>
											<th>왕복</th>
											<th>편도</th>
											<th>왕복</th>
											<th>편도</th>
											<th>왕복</th>
											<th>편도</th>
											<th>운전</th>
											<th>왕복<br/>동승</th>
											<th>편도<br/>동승</th>
										</tr>
										<tr>
											<td><input type="checkbox" name="sTrans" value="1"></td>
											<td><input type="checkbox" name="sTrans" value="2"></td>
											<td><input type="checkbox" name="sTrans" value="3"></td>
											<td><input type="checkbox" name="sTrans" value="4"></td>
											<td><input type="checkbox" name="sTrans" value="5"></td>
											<td><input type="checkbox" name="sTrans" value="6"></td>
											<td><input type="checkbox" name="sTrans" value="7"></td>
											<td><input type="checkbox" name="sTrans" value="8"></td>
											<td><input type="checkbox" name="sTrans" value="9"></td>
											<td><input type="checkbox" name="sTrans" value="10"></td>
											<td><input type="checkbox" name="sTrans" value="11"></td>
											<td><input type="checkbox" name="sDtHouse" value="12"></td>
											<td><input type="checkbox" name="sDtHouse" value="13"></td>
										</tr>
									</tbody>
								</table>
							</td>
						</tr>
						<c:forEach var="item" items="${dtCnsul.dtCnsulDetailList }">
							<tr class="trDtCnsul">
								<td rowspan="2">
									<input type="text" name="name" value="${item.userNm }" class="inputText width100p alignC" readOnly>
									<input type="hidden" name="esntlId" value="${item.esntlId}">
									<input type="hidden" name="trans" value="${item.trans }">
									<input type="hidden" name="dtHouse" value="${item.dtHouse }">
								</td>
								<td rowspan="2">
									<input type="text" name="rspofcNm"value="${item.rspofcNm}" class="inputText width100p alignC" readOnly>
								</td>
								<td>
									<input type="text" name="dtPurpose" value="${item.dtPurpose }" class="inputText width100p">
								</td>
								<td>
									<input type="text" class="inputText width100" name="sDate" value="${item.sDate }" readonly>
									<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> ~
									<input type="text" class="inputText width100" name="eDate" value="${item.eDate }" readonly>
									<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a>
								</td>
								<td>
									<input type="text" name="dtLocation" value="${item.dtLocation }" class="inputText width100p" placeholder="대구시">
								</td>
								<td rowspan="2">
									<table class="table_write table_linebox">
										<colgroup>
											<col class="width50">
											<col class="widthauto">
										</colgroup>
										<tbody>
											<tr>
												<th>주유소<br>제품<br>종류</th>
												<td>
													<select name="avgAllPrice" class="selectText width100p">
														<option>선택</option>
														<!-- <option value="고급휘발유">고급휘발유</option> -->
														<option value="휘발유">휘발유</option>
														<!-- <option value="자동차용경유">자동차용경유</option>
														<option value="자동차용부탄">자동차용부탄</option>
														<option value="실내등유">실내등유</option> -->
													</select>
												</td>
											</tr>
											<tr>
												<th>전국<br>주유소<br>평균값</th>
												<td><input type="text" name="price" value="${item.price }" class="inputText width100p" onkeyup="fncAverageCost(this);" onfocus="this.select()" readonly></td>
											</tr>
											<tr>
												<th>킬로<br>미터<br>(km)</th>
												<td><input type="text" name="kilometer" value="${item.kilometer }" class="inputText width100p" onkeyup="fncAverageCost(this);" onfocus="this.select()"></td>
											</tr>
										</tbody>
									</table>
								</td>
								<td rowspan="2">
									<table class="table_write table_linebox">
										<colgroup>
											<col class="width50">
											<col class="widthauto">
										</colgroup>
										<tbody>
											<tr>
												<th>교통비</th>
												<td><input type="text" name="transCost" value="${item.transCost }" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
											</tr>
											<tr>
												<th>일비</th>
												<td><input type="text" name="dayCost" value="${item.dayCost }" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
											</tr>
											<tr>
												<th>숙박비</th>
												<td><input type="text" name="houseCost" value="${item.houseCost }" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
											</tr>
											<tr>
												<th>식비</th>
												<td><input type="text" name="eatCost" value="${item.eatCost }" class="inputText width100p" onkeyup="fncSumCost(this);" onfocus="this.select()"></td>
											</tr>
											<tr>
												<th>합계</th>
												<td><input type="text" name="totalCost" value="${item.totalCost }" class="inputText width100p" readonly></td>
											</tr>
										</tbody>
									</table>
								</td>
								<td rowspan="2">
									<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<table class="tablewriteSolid table_lineb">
										<colgroup>
											<col class="widthauto">
										</colgroup>
										<tbody>
											<tr class="btmline">
												<th colspan="11">교통수단</th>
												<th colspan="12">숙박</th>
											</tr>
											<tr class="btmline">
												<th colspan="2">버스</th>
												<th colspan="2">철도</th>
												<th colspan="2">항공기</th>
												<th colspan="2">법인차량</th>
												<th colspan="3">자가차량</th>
												<th rowspan="2">시중<br/>숙박</th>
												<th rowspan="2">자택<br/>(숙박제공포함)</th>
											</tr>
											<tr class="btmline">
												<th>왕복</th>
												<th>편도</th>
												<th>왕복</th>
												<th>편도</th>
												<th>왕복</th>
												<th>편도</th>
												<th>왕복</th>
												<th>편도</th>
												<th>운전</th>
												<th>왕복<br/>동승</th>
												<th>편도<br/>동승</th>
											</tr>
											<tr class="btmline">
												<c:set var="transList" value="${fn:split(item.trans, ',') }"/>
												<c:set var="dtHouseList" value="${fn:split(item.dtHouse, ',') }"/>
												<td><input type="checkbox" name="sTrans" value="1" <c:forEach var="t" items="${transList }"><c:if test="${t eq '1' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="2" <c:forEach var="t" items="${transList }"><c:if test="${t eq '2' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="3" <c:forEach var="t" items="${transList }"><c:if test="${t eq '3' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="4" <c:forEach var="t" items="${transList }"><c:if test="${t eq '4' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="5" <c:forEach var="t" items="${transList }"><c:if test="${t eq '5' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="6" <c:forEach var="t" items="${transList }"><c:if test="${t eq '6' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="7" <c:forEach var="t" items="${transList }"><c:if test="${t eq '7' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="8" <c:forEach var="t" items="${transList }"><c:if test="${t eq '8' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="9" <c:forEach var="t" items="${transList }"><c:if test="${t eq '9' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="10" <c:forEach var="t" items="${transList }"><c:if test="${t eq '10' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sTrans" value="11" <c:forEach var="t" items="${transList }"><c:if test="${t eq '11' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sDtHouse" value="12" <c:forEach var="h" items="${dtHouseList }"><c:if test="${h eq '12' }"> checked</c:if></c:forEach>></td>
												<td><input type="checkbox" name="sDtHouse" value="13" <c:forEach var="h" items="${dtHouseList }"><c:if test="${h eq '13' }"> checked</c:if></c:forEach>></td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
						</c:forEach>
						<tr id="eAddUser">
							<td colspan="8">
								<button type="button" class="btn_search width100 bgcolor14" onClick="fncFormAddUser();">사용자추가</button>
								<!-- <button type="button" class="btn" onClick="fncFormSave();">저장</button> -->
							</td>
						</tr>
					</tbody>
				</table>
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>사용예산</th>
							<td>
								<select name="budgetTy" class="selectText width120">
									<option <c:if test="${dtCnsul.budgetTy eq '수탁사업' }">selected</c:if>>수탁사업</option>
									<option <c:if test="${dtCnsul.budgetTy eq '일반출장' }">selected</c:if>>일반출장</option>
								</select>
							</td>
							<td>
								<textarea name="budgetCn" maxlength="1000" class="textArea width100p height50">${dtCnsul.budgetCn }</textarea>
							</td>
						</tr>
						<tr>
							<th rowspan="4">내용</th>
							<td>시&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;간</td>
							<td>
								<input type="text" class="inputText width100p" name="dateCn" value="${dtCnsul.dateCn }" placeholder="13:00 ~ 17:00" maxlength="100">
							</td>
						</tr>
						<tr>
							<td>장&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;소</td>
							<td>
								<input type="text" class="inputText width100p" name="locationCn" value="${dtCnsul.locationCn }" placeholder="경북대학교"  maxlength="100">
							</td>
						</tr>
						<tr>
							<td>참 석 자</td>
							<td>
								<input type="text" class="inputText width100p" name="participantCn" value="${dtCnsul.participantCn }" placeholder="경북대학교 교수, 제갈건"  maxlength="100">
							</td>
						</tr>
						<tr>
							<td>주요내용</td>
							<td>
								<textarea name="route" maxlength="1000" class="textArea width100p height100">${dtCnsul.route }</textarea>
							</td>
						</tr>
						<tr class="btmline">
							<th>산정내역</th>
							<td colspan="2">
								<textarea name="reportCn" maxlength="1000" class="textArea width100p height150">${dtCnsul.reportCn }</textarea>
							</td>
						</tr>
					</tbody>
				</table>
				<div style="padding-top:5px;text-align: left; font-size: 15px;">
					<span>※ 출장신청은 인사관리규정(제56조 1항)에 의거하여 사전에 결재권자의 결재를 득한후 시행할수 있습니다.</span>
				</div>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
var delCnt = parseInt('${dtCnsul.dtCnsulDetailList.size()}');

/* ********************************************************
 * 유가정보(전국 주유소 평균가격)확인 
 ******************************************************** */
$('tbody').on('change', '[name=avgAllPrice]', function() {
	var priceTemp = $(this).parents('tr').closest('tr').find('[name=price]');
	var avgAllPrice = $(this).val();
	var code = 'F158170426';
	var param = 'code=' + code;
	jQuery.ajax({
		url : '<c:url value="http://www.opinet.co.kr/api/avgAllPrice.do"/>',
		type: "GET",
		data : {
			code : code
		},
		dataType : "xml",
		success : function(xml) {
			$(xml).find('RESULT').find('OIL').each(function(){  // xml 문서 item 기준으로 분리후 반복
				// xml Date 변수에 담기
		        var tradeDt = $(this).find("TRADE_DT").text();
		        var prodcd = $(this).find("PRODCD").text(); 
		        var prodnm = $(this).find("PRODNM").text(); 
		        var price = $(this).find("PRICE").text(); 
		        var diff = $(this).find("DIFF").text(); 
		        
		        if (prodnm == avgAllPrice) {
					priceTemp.val(Math.round(price));
		        }
		    });
		},
		error : function(xhr, ajaxSettings, thrownError){
			alert(thrownError);
			if (xhr.status == 901) {
				alert("세션이 종료 되었습니다.");
				self.location.href= ctx;
			}else{
				alert("xhr.status => "+ xhr.status);
				alert('프로세스 수행 중 장애가 발생 하였습니다. ');
			}
		}
	});
});

function fncSumCost(obj) {
	if( obj.value == '' ) {
		return obj.value = 0;
	}
	var transCost = jQuery(obj).closest('tbody').find('input[name="transCost"]').val();
	var dayCost = jQuery(obj).closest('tbody').find('input[name="dayCost"]').val();
	var houseCost = jQuery(obj).closest('tbody').find('input[name="houseCost"]').val();
	var eatCost = jQuery(obj).closest('tbody').find('input[name="eatCost"]').val();
	var totalCost = jQuery(obj).closest('tbody').find('input[name="totalCost"]');
	
	var sum = uncomma(transCost) + uncomma(dayCost) + uncomma(houseCost) + uncomma(eatCost);
	totalCost.val(comma(sum));
	inputNumberFormat(obj);
}

// 전국 주유소 평균가격 (average)
function fncAverageCost(obj) {
	if( obj.value == '' ) {
		return obj.value = 0;
	}
	var price = jQuery(obj).closest('tbody').find('input[name="price"]').val();
	var kilometer = jQuery(obj).closest('tbody').find('input[name="kilometer"]').val();
	var youTotalCost = jQuery(obj).closest('tbody').find('input[name="youTotalCost"]');
	var average;
	if (kilometer == null || kilometer == "") {
		average = uncomma(0) * uncomma(0);
	} else {
		average = priceCutting((uncomma(Math.round(price)) * uncomma(kilometer)) / 8, 'F', 10);
	}
	youTotalCost.val(comma(average));
	jQuery(obj).parents('tr').closest('tr').find('[name=transCost]').val(comma(Math.round(average)));
	inputNumberFormat(obj);
}

// 유가정보 원단위 절삭
function priceCutting(aprice, stype, n) { // 금액, 타입, 절삭금액 단위
    // 원단위처리(R:반올림, C:올림, F:버림)
    var remove_price = 0;
    stype = stype ? stype : "F";
    remove_price = aprice / n;
 
    if(stype == "F") {
        remove_price = Math.floor(remove_price);
    } else if (stype == "R") {
        remove_price = Math.round(remove_price);
    } else if (stype == "C") {
        remove_price = Math.ceil(remove_price);
    }
     
    remove_price = remove_price * n;
    return remove_price;
}


// 사용자 삭제
function fncFormRemove(obj) {
	if( confirm("삭제하시겠습니까?") ) {
		jQuery(obj).closest('tr').next().remove();
		jQuery(obj).closest('tr').remove();
	}
}

// 사용자 추가
function fncFormAddUser() {
	var pUrl = "<c:url value='/popup/popUserMulti.do'/>";
	window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
}


// 사용자 추가 콜백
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
			dom.find('input[type="text"]').eq(1).val(data.rspofcNm);
			
			jQuery('#eAddUser').before(dom.removeAttr('style'));
			
			var dom2 = jQuery('#domAddUser').next().clone().removeAttr('id');
			jQuery('#eAddUser').before(dom2.removeAttr('style'));
		});
	}
}

// 기존 한글 작성내용 삭제
function fncDeleteRow() {
	for( var i=1; i < delCnt; i++ ) {
		TableDeleteRow('출장내용');
		TableDeleteRow('교통숙박');
		TableDeleteRow('지급내역');
	}
}

// 저장
function fncFormSave() {
	if( jQuery('input[name="dateCn"]').val() == '' ) {
		alert('일시 정보는 필수 사항입니다.');
		return false;
	} else if( jQuery('input[name="locationCn"]').val() == '' ) {
		alert('장소 정보는 필수 사항입니다.');
		return false;
	} else if( jQuery('input[name="participantCn"]').val() == '' ) {
		alert('참석자 정보는 필수 사항입니다.');
		return false;
	} else if( jQuery('textarea[name="route"]').text() == '' ) {
		alert('내용 정보는 필수 사항입니다.');
		return false;
	} else {
		fncDeleteRow();
		
		var sjName = "";
		var sjCnt = 0;
		jQuery('.trDtCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			
			var name = jQuery(this).find('input[name="name"]').val();
			var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
			var purpose = jQuery(this).find('input[name="dtPurpose"]').val();
			var sDate = jQuery(this).find('input[name="sDate"]').val();
			var eDate = jQuery(this).find('input[name="eDate"]').val();
			var fullDate = sDate + '~' + eDate;
			var location = jQuery(this).find('input[name="dtLocation"]').val();
			
			var transCost = jQuery(this).find('input[name="transCost"]').val();
			var dayCost = jQuery(this).find('input[name="dayCost"]').val();
			var houseCost = jQuery(this).find('input[name="houseCost"]').val();
			var eatCost = jQuery(this).find('input[name="eatCost"]').val();
			var totalCost = jQuery(this).find('input[name="totalCost"]').val();
			
			//전국 주유소 평균가격
			var price = jQuery(this).find('input[name="price"]').val();
			var kilometer = jQuery(this).find('input[name="kilometer"]').val();
			
			// 품의서 제목 생성
			if( i > sjCnt ) {
				sjCnt = i;
			}
			if( i == 0 ) {
				var tmpFullDate = fullDate;
				if( sDate == eDate ) {
					tmpFullDate = sDate;
				}
				sjName += name + ' ' + tmpFullDate + ' ' + purpose + ' ' + location;
			}
			
			// 출장내용
			if( i == 0 ) {
				vHwpCtrl.MoveToField('출장내용', false, false, false);
				TableColumnContents(new Array(name, rspofcNm, purpose, fullDate, location));
			} else {
				//TableAppendRowContents('출장내용', new Array(name, orgnztNm, '상동', '상동', '상동'));
				TableAppendRowContents('출장내용', new Array(name, rspofcNm, purpose, fullDate, location));
			}
			
			// 교통숙박
			var arr = new Array();
			arr.push(name);
			
			var tmpArr = new Array();
			jQuery(this).next().find('input[name="sTrans"]:checked').each(function() {
				tmpArr.push(jQuery(this).val());
			});
			jQuery(this).find('input[name="trans"]').val(tmpArr.toString()); // 교통수단 값셋팅
			
			var tmpArr2 = new Array();
			jQuery(this).next().find('input[name="sDtHouse"]:checked').each(function() {
				tmpArr.push(jQuery(this).val());
				tmpArr2.push(jQuery(this).val());
			});
			jQuery(this).find('input[name="dtHouse"]').val(tmpArr2.toString()); // 숙박 값셋팅
			
			tmpArr.sort();
			
			for( var j=1; j < 14; j++ ) {
				var tmp = false;
				for( var z=0; z < tmpArr.length; z++ ) {
					if( tmpArr[z] == j ) {
						tmp = true;
					}
				}
				if( tmp ) {
					arr.push('O');
				} else {
					arr.push('');
				}
			}
			if( i == 0 ) {
				vHwpCtrl.MoveToField('교통숙박', false, false, false);
				TableColumnContents(arr);
			} else {
				TableAppendRowContents('교통숙박', arr);
			}
			
			// 지급내역
			if( i == 0 ) {
				vHwpCtrl.MoveToField('지급내역', false, false, false);
				TableColumnContents(new Array(name, transCost, dayCost, houseCost, eatCost, totalCost));
			} else {
				TableAppendRowContents('지급내역', new Array(name, transCost, dayCost, houseCost, eatCost, totalCost));
			}
			
			// 사용예산
			vHwpCtrl.PutFieldText('사용예산1', jQuery('select[name="budgetTy"]').val());
			vHwpCtrl.PutFieldText('사용예산2', jQuery('textarea[name="budgetCn"]').text().replace(/\n/g, '\r\n'));
			
			// 이동경로(내용)
			vHwpCtrl.PutFieldText('내용', jQuery('textarea[name="route"]').text().replace(/\n/g, '\r\n'));
			
			// 참석자
			vHwpCtrl.PutFieldText('참석자', jQuery('input[name="participantCn"]').val());
			// 일시
			vHwpCtrl.PutFieldText('일시', jQuery('input[name="dateCn"]').val());
			// 장소
			vHwpCtrl.PutFieldText('장소', jQuery('input[name="locationCn"]').val());
			
			// 산정내역
			vHwpCtrl.PutFieldText('산정내역', jQuery('textarea[name="reportCn"]').text().replace(/\n/g, '\r\n'));
		});
		
		
		// 변수명 변경
		jQuery('select[name="budgetTy"]').attr('name', 'dtCnsul.budgetTy');
		jQuery('textarea[name="budgetCn"]').attr('name', 'dtCnsul.budgetCn');
		jQuery('textarea[name="route"]').attr('name', 'dtCnsul.route');
		jQuery('input[name="participantCn"]').attr('name', 'dtCnsul.participantCn');
		jQuery('input[name="dateCn"]').attr('name', 'dtCnsul.dateCn');
		jQuery('input[name="locationCn"]').attr('name', 'dtCnsul.locationCn');
		jQuery('textarea[name="reportCn"]').attr('name', 'dtCnsul.reportCn');
		
		jQuery('.trDtCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {
			jQuery(this).find('input[name="name"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].userNm');
			jQuery(this).find('input[name="esntlId"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].esntlId');
			jQuery(this).find('input[name="dtPurpose"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].dtPurpose');
			jQuery(this).find('input[name="sDate"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].sDate');
			jQuery(this).find('input[name="eDate"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].eDate');
			//jQuery(this).find('input[name="dtDate"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].dtDate');
			jQuery(this).find('input[name="dtLocation"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].dtLocation');
			
			jQuery(this).find('input[name="transCost"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].transCost');
			jQuery(this).find('input[name="dayCost"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].dayCost');
			jQuery(this).find('input[name="houseCost"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].houseCost');
			jQuery(this).find('input[name="eatCost"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].eatCost');
			jQuery(this).find('input[name="totalCost"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].totalCost');
			
			jQuery(this).find('input[name="trans"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].trans');
			jQuery(this).find('input[name="dtHouse"]').attr('name', 'dtCnsul.dtCnsulDetailList['+i+'].dtHouse');
		});
		
		if( sjCnt > 0 ) {
			sjName += ' 외' + sjCnt + '명';
		}
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	}
	
}
</script>
