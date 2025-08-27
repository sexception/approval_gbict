<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%); padding:10px;  overflow-y:auto; ">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>국내출장품의서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write" style="table-layout:auto;">
					<colgroup>
						<col class="width70">
						<col class="width100">
						<col class="widthauto">
						<col class="width300">
						<col class="width100">
						<%-- <col class="width150">
						<col class="width100"> --%>
						<col class="width70">
					</colgroup>
					<thead>
						<tr class="btmline">
							<th>성명</th>
							<th>직위</th>
							<th>출장명</th>
							<th>기간</th>
							<th>출장지</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<tr id="domAddUser" style="display:none;" class="trDtCnsul">
							<td rowspan="2">
								<input type="text" name="name" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId">
								<input type="hidden" name="transCost" value="0">
								<input type="hidden" name="dayCost" value="0">
								<input type="hidden" name="houseCost" value="0">
								<input type="hidden" name="eatCost" value="0">
								<input type="hidden" name="totalCost" value="0">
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
								<a href="#">
									<input type="text" class="inputText width100 datepic" name="sDate" readonly>
									<i class="fa fa-calendar-o calendar" aria-hidden="true"></i>
								</a>
								<a href="#">
									<input type="text" class="inputText width100 datepic" name="eDate" readonly>
									<i class="fa fa-calendar-o calendar" aria-hidden="true"></i>
								</a>
							</td>
							<td>
								<input type="text" name="dtLocation" class="inputText width100p" placeholder="지역">
							</td>
							<td rowspan="2">
								<button type="button" class="btn_search width50 bgcolor14" onClick="fncFormRemove(this);">삭제</button>
							</td>
						</tr>
						<tr style="display:none;">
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
						<tr class="trDtCnsul">
							<td rowspan="2">
								<input type="text" name="name" value="${userVO.name}" class="inputText width100p alignC" readOnly>
								<input type="hidden" name="esntlId" value="${userVO.uniqId}">
								<input type="hidden" name="transCost" value="0">
								<input type="hidden" name="dayCost" value="0">
								<input type="hidden" name="houseCost" value="0">
								<input type="hidden" name="eatCost" value="0">
								<input type="hidden" name="totalCost" value="0">
								<input type="hidden" name="trans">
								<input type="hidden" name="dtHouse">
							</td>
							<td rowspan="2">
								<input type="text" name="rspofcNm" value="${userVO.rspofcNm}" class="inputText width100p alignC" readOnly>
							</td>
							<td>
								<input type="text" name="dtPurpose" class="inputText width100p">
							</td>
							<td>
								<a href="#">
									<input type="text" class="inputText width100 datepic" name="sDate" readonly>
									<i class="fa fa-calendar-o calendar" aria-hidden="true"></i>
								</a>
								<a href="#">
									<input type="text" class="inputText width100 datepic" name="eDate" readonly>
									<i class="fa fa-calendar-o calendar" aria-hidden="true"></i>
								</a>
							</td>
							<td>
								<input type="text" name="dtLocation" class="inputText width100p" placeholder="대구시">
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
									<option>수탁사업</option>
									<option>일반출장</option>
								</select>
							</td>
							<td>
								<textarea name="budgetCn" maxlength="1000" class="textArea width100p"></textarea>
							</td>
						</tr>
						<tr>
							<th rowspan="4">내용</th>
							<td>시&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;간</td>
							<td>
								<input type="text" class="inputText width100p" name="dateCn" placeholder="13:00 ~ 17:00" maxlength="100">
							</td>
						</tr>
						<tr>
							<td>장&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;소</td>
							<td>
								<input type="text" class="inputText width100p" name="locationCn" placeholder="참석장소"  maxlength="100">
							</td>
						</tr>
						<tr>
							<td>참 석 자</td>
							<td>
								<input type="text" class="inputText width100p" name="participantCn" placeholder="참석자 소속, 성명"  maxlength="100">
							</td>
						</tr>
						<tr>
							<td>주요내용</td>
							<td>
								<textarea name="route" maxlength="1000" class="textArea width100p height150"></textarea>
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

		(function(i) {
			jQuery.post(url, param,	function(data) {
				var dom = jQuery('#domAddUser').clone().removeAttr('id');

				dom.find('input[type="text"]').eq(0).val(data.userNm);
				dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
				dom.find('input[type="text"]').eq(1).val(data.rspofcNm);

				jQuery('#eAddUser').before(dom.removeAttr('style'));

				var dom2 = jQuery('#domAddUser').next().clone().removeAttr('id');
				jQuery('#eAddUser').before(dom2.removeAttr('style'));

				//$(document).find(".datepic").removeClass('hasDatepicker');
				if ((i + 1) != result.length) {
					return false;
				}

				setTimeout(function() {
					$(document).find(".datepic").each(function(j) {
						$(document).find(".datepic").removeClass('hasDatepicker');
						$(this).attr('id', 'pic' + j);
						$('#pic' + j).datepicker({
//							showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//							buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//							buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//							buttonText: "달력", // 버튼 툴팁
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
							altField: '#pic' + j,
							dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
							monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
							monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
						});
					});
				}, 1000);

			});
		})(i);
	}

}

// 저장
function fncFormSave() {
	fncDeleteRow();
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
				TableColumnContents(new Array(name, '0', '0', '0', '0', '0'));
			} else {
				TableAppendRowContents('지급내역', new Array(name, '0', '0', '0', '0', '0'));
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
		});


		// 변수명 변경
		jQuery('select[name="budgetTy"]').attr('name', 'dtCnsul.budgetTy');
		jQuery('textarea[name="budgetCn"]').attr('name', 'dtCnsul.budgetCn');
		jQuery('textarea[name="route"]').attr('name', 'dtCnsul.route');
		jQuery('input[name="participantCn"]').attr('name', 'dtCnsul.participantCn');
		jQuery('input[name="dateCn"]').attr('name', 'dtCnsul.dateCn');
		jQuery('input[name="locationCn"]').attr('name', 'dtCnsul.locationCn');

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

//기존 한글 작성내용 삭제
function fncDeleteRow() {
	for( var i=1; i < delCnt; i++ ) {
		TableDeleteRow('출장내용');
		TableDeleteRow('교통숙박');
		TableDeleteRow('지급내역');
	}
}

// 미리보기
var delCnt = 0;
function fncFormPreView() {
	fncDeleteRow();
	delCnt = jQuery('.trDtCnsul').not('#domAddUser').not('#eAddUser').length;

	jQuery('.trDtCnsul').not('#domAddUser').not('#eAddUser').each(function(i) {

		var name = jQuery(this).find('input[name="name"]').val();
		var rspofcNm = jQuery(this).find('input[name="rspofcNm"]').val();
		var purpose = jQuery(this).find('input[name="dtPurpose"]').val();
		var sDate = jQuery(this).find('input[name="sDate"]').val();
		var eDate = jQuery(this).find('input[name="eDate"]').val();
		var fullDate = sDate + '~' + eDate;
		var location = jQuery(this).find('input[name="dtLocation"]').val();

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
			TableColumnContents(new Array(name, '0', '0', '0', '0', '0'));
		} else {
			TableAppendRowContents('지급내역', new Array(name, '0', '0', '0', '0', '0'));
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
