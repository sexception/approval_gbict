<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncSaveMtgPlaceResve(); return false;">저장</button>
		</div>
	</div>

	<div class="subcontents top110 calc160">
		<div class="space30"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의등록</h3>
		<form:form commandName="mtgPlaceResve" name="mtgPlaceResve" method="post" action="<c:url value='/uss/ion/mtg/insertMtgPlaceResve.do'/>">
		<input type="hidden" name="cmd" value="insert" >
		<input type="hidden" name="dplactCeck" id="dplactCeck" value="">
		<input type="hidden" name="mtgPlaceId" value ="<c:out value='${mtgPlaceManageVO.mtgPlaceId}'/>">
		<input type="hidden" name="extrlAtdrnCeck" id="extrlAtdrnCeck" value="Y">
		<table class="tablewrite">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<input name="mtgSj" type="text" class="inputText width100p" value="" maxlength="70" title="제목">
					</td>
				</tr>
				<tr>
					<th>회의실</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.mtgPlaceNm}'/></td>
				</tr>
				<tr>
					<th>위치</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.mtgPlaceTemp3}'/> <c:out value='${mtgPlaceManageVO.lcDetail}'/></td>
				</tr>
				<tr>
					<th>회의실이미지</th>
					<td colspan="3">
						<c:if test="${!empty mtgPlaceManageVO.atchFileId}">
						<c:import charEncoding="utf-8" url="/uss/ion/mtg/selectMtgPlaceImage.do" >
							<c:param name="param_atchFileId" value="${mtgPlaceManageVO.atchFileId}" />
						</c:import>
						</c:if>
					</td>
				</tr>
				<tr>
					<th>예약자</th>
					<td><c:out value='${mtgPlaceManageVO.mtgPlaceTemp4}'/></td>
					<th>소속부서</th>
					<td><c:out value='${mtgPlaceManageVO.mtgPlaceTemp5}'/></td>
				</tr>
				<tr>
					<th>예약일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<!-- <input type="text" class="inputText"  style="width:calc(100% - 30px)"/>
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true"></i></a> -->
						<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" >
						<input name="resveDe" type="text" class="inputText datepic"  style="width:calc(100% - 30px)" readonly="true" value="${mtgPlaceManageVO.resveDe }" title="예약일자" maxlength="10" >
						<a href="#LINK" onclick="$('.datepic').datepicker('show');"
							style="selector-dummy:expression(this.hideFocus=false);">
							<%-- <img src="<c:url value='/images/egovframework/com/cmm/icon/bu_icon_carlendar.gif' />" alt="달력창팝업버튼이미지" width="15" height="15"> --%>
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a>
					</td>
					<th>예약시간<i class="fa fa-check" aria-hidden="true"></i></th>
					<td><div class="inline">
						<select class="selectText width120" name="resveBeginTm" title="예약시작시간" onchange="fn_egov_dplact_reCeck()">
							<option value="800" <c:if test="${mtgPlaceManageVO.resveBeginTm == '800'||mtgPlaceManageVO.resveBeginTm == '0800'}"> selected </c:if>>08:00</option>
							<option value="830" <c:if test="${mtgPlaceManageVO.resveBeginTm == '830'||mtgPlaceManageVO.resveBeginTm == '0830'}"> selected </c:if>>08:30</option>
							<option value="900" <c:if test="${mtgPlaceManageVO.resveBeginTm == '900'||mtgPlaceManageVO.resveBeginTm == '0900'}"> selected </c:if>>09:00</option>
							<option value="930" <c:if test="${mtgPlaceManageVO.resveBeginTm == '930'||mtgPlaceManageVO.resveBeginTm == '0930'}"> selected </c:if>>09:30</option>
							<option value="1000" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1000'}"> selected </c:if>>10:00</option>
							<option value="1030" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1030'}"> selected </c:if>>10:30</option>
							<option value="1100" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1100'}"> selected </c:if>>11:00</option>
							<option value="1130" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1130'}"> selected </c:if>>11:30</option>
							<option value="1200" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1200'}"> selected </c:if>>12:00</option>
							<option value="1230" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1230'}"> selected </c:if>>12:30</option>
							<option value="1300" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1300'}"> selected </c:if>>13:00</option>
							<option value="1330" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1330'}"> selected </c:if>>13:30</option>
							<option value="1400" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1400'}"> selected </c:if>>14:00</option>
							<option value="1430" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1430'}"> selected </c:if>>14:30</option>
							<option value="1500" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1500'}"> selected </c:if>>15:00</option>
							<option value="1530" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1530'}"> selected </c:if>>15:30</option>
							<option value="1600" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1600'}"> selected </c:if>>16:00</option>
							<option value="1630" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1630'}"> selected </c:if>>16:30</option>
							<option value="1700" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1700'}"> selected </c:if>>17:00</option>
							<option value="1730" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1730'}"> selected </c:if>>17:30</option>
							<option value="1800" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1800'}"> selected </c:if>>18:00</option>
							<option value="1830" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1830'}"> selected </c:if>>18:30</option>
							<option value="1900" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1900'}"> selected </c:if>>19:00</option>
							<option value="1930" <c:if test="${mtgPlaceManageVO.resveBeginTm == '1930'}"> selected </c:if>>19:30</option>
							<option value="2000" <c:if test="${mtgPlaceManageVO.resveBeginTm == '2000'}"> selected </c:if>>20:00</option>
							<option value="2030" <c:if test="${mtgPlaceManageVO.resveBeginTm == '2030'}"> selected </c:if>>20:30</option>
							<option value="2100" <c:if test="${mtgPlaceManageVO.resveBeginTm == '2100'}"> selected </c:if>>21:00</option>
						</select>
						&nbsp;-&nbsp;
						<select class="selectText width120" name="resveEndTm" title="예약종료시간" onchange="fn_egov_dplact_reCeck()">
							<option value="800" <c:if test="${mtgPlaceManageVO.resveEndTm == '800'||mtgPlaceManageVO.resveEndTm == '0800'}"> selected </c:if>>08:00</option>
							<option value="830" <c:if test="${mtgPlaceManageVO.resveEndTm == '830'||mtgPlaceManageVO.resveEndTm == '0830'}"> selected </c:if>>08:30</option>
							<option value="900" <c:if test="${mtgPlaceManageVO.resveEndTm == '900'||mtgPlaceManageVO.resveEndTm == '0900'}"> selected </c:if>>09:00</option>
							<option value="930" <c:if test="${mtgPlaceManageVO.resveEndTm == '930'||mtgPlaceManageVO.resveEndTm == '0930'}"> selected </c:if>>09:30</option>
							<option value="1000" <c:if test="${mtgPlaceManageVO.resveEndTm == '1000'}"> selected </c:if>>10:00</option>
							<option value="1030" <c:if test="${mtgPlaceManageVO.resveEndTm == '1030'}"> selected </c:if>>10:30</option>
							<option value="1100" <c:if test="${mtgPlaceManageVO.resveEndTm == '1100'}"> selected </c:if>>11:00</option>
							<option value="1130" <c:if test="${mtgPlaceManageVO.resveEndTm == '1130'}"> selected </c:if>>11:30</option>
							<option value="1200" <c:if test="${mtgPlaceManageVO.resveEndTm == '1200'}"> selected </c:if>>12:00</option>
							<option value="1230" <c:if test="${mtgPlaceManageVO.resveEndTm == '1230'}"> selected </c:if>>12:30</option>
							<option value="1300" <c:if test="${mtgPlaceManageVO.resveEndTm == '1300'}"> selected </c:if>>13:00</option>
							<option value="1330" <c:if test="${mtgPlaceManageVO.resveEndTm == '1330'}"> selected </c:if>>13:30</option>
							<option value="1400" <c:if test="${mtgPlaceManageVO.resveEndTm == '1400'}"> selected </c:if>>14:00</option>
							<option value="1430" <c:if test="${mtgPlaceManageVO.resveEndTm == '1430'}"> selected </c:if>>14:30</option>
							<option value="1500" <c:if test="${mtgPlaceManageVO.resveEndTm == '1500'}"> selected </c:if>>15:00</option>
							<option value="1530" <c:if test="${mtgPlaceManageVO.resveEndTm == '1530'}"> selected </c:if>>15:30</option>
							<option value="1600" <c:if test="${mtgPlaceManageVO.resveEndTm == '1600'}"> selected </c:if>>16:00</option>
							<option value="1630" <c:if test="${mtgPlaceManageVO.resveEndTm == '1630'}"> selected </c:if>>16:30</option>
							<option value="1700" <c:if test="${mtgPlaceManageVO.resveEndTm == '1700'}"> selected </c:if>>17:00</option>
							<option value="1730" <c:if test="${mtgPlaceManageVO.resveEndTm == '1730'}"> selected </c:if>>17:30</option>
							<option value="1800" <c:if test="${mtgPlaceManageVO.resveEndTm == '1800'}"> selected </c:if>>18:00</option>
							<option value="1830" <c:if test="${mtgPlaceManageVO.resveEndTm == '1830'}"> selected </c:if>>18:30</option>
							<option value="1900" <c:if test="${mtgPlaceManageVO.resveEndTm == '1900'}"> selected </c:if>>19:00</option>
							<option value="1930" <c:if test="${mtgPlaceManageVO.resveEndTm == '1930'}"> selected </c:if>>19:30</option>
							<option value="2000" <c:if test="${mtgPlaceManageVO.resveEndTm == '2000'}"> selected </c:if>>20:00</option>
							<option value="2030" <c:if test="${mtgPlaceManageVO.resveEndTm == '2030'}"> selected </c:if>>20:30</option>
							<option value="2100" <c:if test="${mtgPlaceManageVO.resveEndTm == '2100'}"> selected </c:if>>21:00</option>
						</select>
						<button type="button" class="btn fileplus" onclick="fn_egov_dplact_ceck(); return false;">가능여부확인</button></div></td>
				</tr>
				<tr>
					<th>내부회의참석자</th>
					<td colspan="3">
						<button type="button" class="btn" onclick="fn_egov_innerAtdrn_insert(); return false;">검색</button>
						<div id="innerAtdrnTable">
						</div>
					</td>
				</tr>
				<tr>
					<th>외부회의참석자</th>
					<td colspan="3">
						<div id="extrlAtdrnTable">
							<input name="atdrnEmail" type="text" size="10" value="" maxlength="50" style="width:300px;" title="이메일"><button type="button" class="btn" onclick="fn_egov_extrlAtdrn_insert(); return false;">추가</button><br>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		</form:form>
	</div>
	
  <!-- <div class="bottombtngroup">
 		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncSaveMtgPlaceResve(); return false;">저장</button>
		</div>
  </div> -->
</div>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript" src="<c:url value='/validator.do'/>"></script>

<validator:javascript formName="mtgPlaceResve" staticJavascript="false" xhtml="true" cdata="false"/>
<script>
var ctx = "${pageContext.request.contextPath}";

function fncSelectMtgPlaceResveManageList() {
    var varFrom = document.getElementById("mtgPlaceResve");
    varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>";
    varFrom.submit();
}

function fncSaveMtgPlaceResve() {
	var table = jQuery('#extrlAtdrnTable');
	if( table.find('input[name="atdrnEmail"]').length > 1 ) {
		table.find('input[name="atdrnEmail"]').each(function(i) {
			if( jQuery(this).val() == "" ) {
				document.getElementById("extrlAtdrnCeck").value = "N";
				alert('외부참석자 공백을 확인하세요');
				jQuery(this).focus();
				return false;
			}
			else{
				document.getElementById("extrlAtdrnCeck").value = "Y";		
			}
		});
	}
	if (document.getElementById("extrlAtdrnCeck").value == "Y"){
		var varFrom = document.getElementById("mtgPlaceResve");
		if(varFrom.dplactCeck.value == "")  alert("회의실 예약 중복확인을 하신 후 회의실 예약을 해주세요.");
		else if(varFrom.dplactCeck.value == "N") alert("이미 회의실이 예약되어 있습니다.");
		else if(varFrom.dplactCeck.value == "Y") {
			if(confirm("저장 하시겠습니까?")){
				if(!validateMtgPlaceResve(varFrom)){
					return;
				}else{
					$.post(ctx + '/uss/ion/mtg/insertMtgPlaceResve.do', $('[name=mtgPlaceResve]').serialize(), function(data) {
						var param = 'resveId=' + data.sResveId;
						var resveId = data.sResveId;
						if (data.success == true) {
							var act = $('[name=cmd]').val();
							var subject = $('[name=mtgSj]').val();
							var content = '';
							var metroom = "${mtgPlaceManageVO.mtgPlaceNm}";
							var metday = getDate($('[name=resveDe]').val());
							var stime = getHour($('[name=resveBeginTm]').val());
							var etime = getHour($('[name=resveEndTm]').val());
							var rname = "${mtgPlaceManageVO.mtgPlaceTemp4}";
							var rmail = '';
							var rtel = '';
							var rhp = '';
							var mnum = '';
							var url = 'http://www.ptp.or.kr/api/met_api.php';

							function getDate(param) {
								var regex = /[^0-9]/g;
								var temp = param.replace(regex, '');
								return temp;
							}

							function getHour(param) {
								var temp = "";
								if (param.length < 4) {
									temp = "0" + param;
								} else {
									temp = param;
								}
								return temp;
							}

							jQuery.ajax({
								url : url,
								contentType: "application/json; charset=utf-8;",
								data : {
									resveId : resveId,
									act : act,
									subject : subject,
									content : content,
									metroom : metroom,
									metday : metday,
									stime : stime,
									etime : etime,
									rname : rname,
									rmail : rmail,
									rtel : rtel,
									rhp : rhp,
									mnum : mnum
								},
								type : 'get',
								dataType : 'jsonp',
								jsonpCallback: 'myCallback'
							}).success(function(data) {
								param += '&wid=' + data.wid;
								$.post(ctx + '/uss/ion/mtg/updateAddWid.do', param, function(data) {
									if (data.success == true) {
										location.href = ctx + '/uss/ion/mtg/selectMtgPlaceResveManageList.do';
										alert('회의실등록을 완료 하였습니다.');
									} else {
										alert('회의실등록을 실패 하였습니다.');
									}
								});
							}).fail(function(obj, status, errorMsg) {
								alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
							});
						} else {
							alert('회의실 등록에 실패 하였습니다.');
						}
					});
				}
			}
		}
		
		
		
		
		
		
		
		
		
		
		
		/* var act = $('[name=cmd]').val();
		var subject = $('[name=mtgSj]').val();
		var content = '';
		var metroom = "${mtgPlaceManageVO.mtgPlaceNm}";
		var metday = getDate($('[name=resveDe]').val());
		var stime = getHour($('[name=resveBeginTm]').val());
		var etime = getHour($('[name=resveEndTm]').val());
		var rname = "${mtgPlaceManageVO.mtgPlaceTemp4}";
		var rmail = '';
		var rtel = '';
		var rhp = '';
		var mnum = '';
		var url = 'http://www.ptp.or.kr/api/met_api.php';

		function getDate(param) {
			var regex = /[^0-9]/g;
			var temp = param.replace(regex, '');
			return temp;
		}
		
		function getHour(param) {
			var temp = "";
			if (param.length < 4) {
				temp = "0" + param;
			} else {
				temp = param;
			}
			return temp;
		} */

		/* function myCallback(data) {
			console.log("success:"+data);
		} */
		
		/* jQuery.ajax({
			url : url,
			data : {
				act : act,
				subject : subject,
				content : content,
				metroom : metroom,
				metday : metday,
				stime : stime,
				etime : etime,
				rname : rname,
				rmail : rmail,
				rtel : rtel,
				rhp : rhp,
				mnum : mnum
			},
			// contentType: "application/json; charset=utf-8;",
			type : 'GET',
			async: "false",
			crossDomain:true,
			callback : "list",
			cache:false,
			//jsonpCallback: "myCallback",
			dataType: "jsonp",
			success:function(data){
				console.log("success:"+data);
				alert("등록완료 : " + data);
			},
			error:function(request,status,error){
				alert("code:"+request.status+"\n"+"message:"+request.responseText+"\n"+"error:"+error);
				console.log("code:"+request.status+"\n"+"message:"+request.responseText+"\n"+"error:"+error);
			}
		}); */
		
		/* jQuery.ajax({
			url : url,
			contentType: "application/json; charset=utf-8;",
			data : {
				act : act,
				subject : subject,
				content : content,
				metroom : metroom,
				metday : metday,
				stime : stime,
				etime : etime,
				rname : rname,
				rmail : rmail,
				rtel : rtel,
				rhp : rhp,
				mnum : mnum
			},
			type : 'get',
			dataType : 'jsonp',
			jsonpCallback: 'myCallback'
		}).success(function(data) {
			console.log("success [wid] :"+data.wid);
			
		}).fail(function(obj, status, errorMsg) {
			alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
		}); */
		
		/*
		}).done(function(data) {
			alert("등록완료 : " + data);
 			
		}).fail(function(obj, status, errorMsg) {
			console.log("obj:"+obj);
			console.log("status:"+status);
			console.log("errorMsg:"+errorMsg);
			alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
		});
		 */



		// 테스트용
		/* $('[name=subject]').val($('[name=mtgSj]').val());
		$('[name=stime]').val($('[name=resveBeginTm]').val());
		$('[name=etime]').val($('[name=resveEndTm]').val());
		$('[name=metday]').val(getDate($('[name=resveDe]').val()));
		
		function getDate(param) {
			var regex = /[^0-9]/g;
			var temp = param.replace(regex, '');
			return temp;
		}
		
		var metApi = document.getElementById("mtgPlaceResveApi");
		metApi.action = '<c:url value="http://www.ptp.or.kr/api/met_api.php"/>';
		return false;
		metApi.submit(); */
		
		
		
		/* var varFrom = document.getElementById("mtgPlaceResve");
		if(varFrom.dplactCeck.value == "")  alert("회의실 예약 중복확인을 하신 후 회의실 예약을 해주세요.");
		else if(varFrom.dplactCeck.value == "N") alert("이미 회의실이 예약되어 있습니다.");
		else if(varFrom.dplactCeck.value == "Y") {
			if(confirm("저장 하시겠습니까?")){
				if(!validateMtgPlaceResve(varFrom)){
					return;
				}else{
					$.post(ctx + '/uss/ion/mtg/insertMtgPlaceResve.do', $('[name=mtgPlaceResve]').serialize(), function(data) {
						if (data.success == true) {
							$('[name=subject]').val($('[name=mtgSj]').val());
							$('[name=stime]').val($('[name=resveBeginTm]').val());
							$('[name=etime]').val($('[name=resveEndTm]').val());
							$('[name=metday]').val(getDate($('[name=resveDe]').val()));

							function getDate(param) {
								var regex = /[^0-9]/g;
								var temp = param.replace(regex, '');
								return temp;
							}

							var metApi = document.getElementById("mtgPlaceResveApi");
							metApi.action = '<c:url value="http://www.ptp.or.kr/api/met_api.php"/>';
							metApi.submit();
							location.href = ctx + '/uss/ion/mtg/selectMtgPlaceResveManageList.do';
							alert('회의실 등록에 성공 하였습니다.');
						} else {
							alert('회의실 등록에 실패 하였습니다.');
						}
					});
				}
			}
		} */
	}
}
//가능여부 확인 체크
function setChildValue(data){
	document.getElementById("dplactCeck").value = data;
}
/* ********************************************************
* 회의실 중복여부 확인  팝업창열기
* fn_egov_dplact_ceck
* ******************************************************** */
function fn_egov_dplact_ceck(){

	var varFrom = document.getElementById("mtgPlaceResve");

	var beginTm = varFrom.resveBeginTm.value;
	var endTm   = varFrom.resveEndTm.value;

	if((endTm-beginTm) > 0){
		sTempValue = "sTmResveDe="+varFrom.resveDe.value+"&sTmResveBeginTm="+varFrom.resveBeginTm.value+"&sTmResveEndTm="+varFrom.resveEndTm.value+"&sTmMtgPlaceId="+varFrom.mtgPlaceId.value+"&sTmResveId="

		var retVal;
		var url = "<c:url value='/uss/ion/mtg/mtgPlaceResveDplactCeck.do'/>?"+sTempValue;
		var varParam = new Object();
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 350px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, varParam, openParam);
		
		//IE에서만 작동
		if(retVal)
		{	
			setChildValue(retVal);
		}
		
		//window.open('<c:url value="/uss/ion/mtg/mtgPlaceResveDplactCeck.do"/>?'+sTempValue,'mtgPlaceResveDplactCeck',' scrollbars=yes,menubar=no,left=200,top=200,width=450,height=350 resizable=no,toolbar=no,location=no,status=no')
	} else {
		alert("예약시작시간이  예약종료시간보다 작거나 같습니다. 예약시간을 확인해  주세요.");
	}
}

/* ********************************************************
* 회의실 예약시간 수정시 중복 재확인
* fn_egov_dplact_ceck
* ******************************************************** */
function fn_egov_dplact_reCeck(){
	document.getElementById("dplactCeck").value = "";
}
/* ********************************************************
* 내부회의 참석자 관리
* ******************************************************** */
function fn_egov_innerAtdrn_insert(){

	var retVal;
	var url = "<c:url value='/uss/ion/mtg/mtgPlaceResveInnerAtdrnRegist.do'/>";
	var varParam = new Object();
	var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 510px; resizable=no;toolbar=no;location=no;status=no";
	retVal = window.showModalDialog(url, varParam, openParam);
	
	//IE에서만 작동
	if(retVal)
	{	
		fnEgovInnerAtdrnInsertCallback(retVal);
	}
/* 	var frmObj = document.mtgPlaceResve;
	window.open("", "popupView", "scrollbars=yes,menubar=no,left=200,top=200,width=339,height=500, resizable=no,toolbar=no,location=no,status=no");
	frmObj.action="<c:url value='/uss/ion/mtg/mtgPlaceResveInnerAtdrnRegist.do'/>";
	frmObj.target = "popupView";
	frmObj.submit();
	jQuery('#innerAtdrnTable').empty(); */
}
//크롬에서만 작동
function showModalDialogCallback(retVal) {
	fnEgovInnerAtdrnInsertCallback(retVal);
}

// 콜백함수
function fnEgovInnerAtdrnInsertCallback(result) {
	jQuery('#innerAtdrnTable').empty();
	for( var j = 0; j < result.length; j++ ) {
		var url = '<c:url value="/sppartners/adb/selectAdbTree.do"/>';
		var param = 'treeId=INTERNAL&nodeType=user&nodeId='
				+ result[j];
		jQuery.post(url, param,	function(data) {
			jQuery('#innerAtdrnTable').append('<span><input name="InnerAtdrnUserId" type="hidden" value="'+ data.esntlId +'" maxlength="50" title="내부참석자고유값"><input name="innerAtdrnNm" type="text" size="150" value="'+ data.userNm + data.rspofcNm+'" maxlength="50" style="width:40%; border:none; background-color:transparent;"  disabled="disabled" title="내부참석자이름"></span> <button class="btn btn-large btn-info" type="button" onclick="fncInnerAtdrnRemove(this);">삭제</button><br> ')
		});
	}
}
function fncInnerAtdrnRemove(obj) {
	var btn = jQuery(obj);
	btn.prev().remove();
	btn.next().remove();
	btn.remove();
}

/* ********************************************************
* 외부회의 참석자 관리
* ******************************************************** */
function fn_egov_extrlAtdrn_insert(){
	jQuery('#extrlAtdrnTable').append('<input name="atdrnEmail" type="text" size="10" value="" maxlength="50" style="width:300px;" title="이메일"><button class="btn btn-large btn-info" type="button" onclick="fncExtrlAtdrnRemove(this);">삭제</button><br>');
}
function fncExtrlAtdrnRemove(obj) {
	var btn = jQuery(obj);
	btn.prev().remove();
	btn.next().remove();
	btn.remove();
}

$(function(){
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
	  yearRange: '-5:+5', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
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
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
