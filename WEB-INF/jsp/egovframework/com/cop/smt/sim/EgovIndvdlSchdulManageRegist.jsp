<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>일정등록</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>

<!-- jquery ui -->
<link rel="stylesheet" type="text/css" href="<c:url value='/js/jquery-ui/jquery-ui.min.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-ui/jquery-ui.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js' /> "></script>
</head>

<body>
<div class="popupwrap">
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>일정등록</h3>
	<div class="space20"></div>
	<form:form commandName="indvdlSchdulManageVO" action="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegistActor.do'/>" name="indvdlSchdulManageVO" method="post">
	<input name="cmd" id="cmd"type="hidden" value="<c:out value='save'/>"/>
	<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
	<input type="hidden" name="schdulBgnde" id="schdulBgnde" value="" />
	<input type="hidden" name="schdulEndde" id="schdulEndde" value="" />
	<!-- 첨부파일 갯수를 위한 hidden -->
	<input type="hidden" name="posblAtchFileNumber" id="posblAtchFileNumber" value="3" />
	<table class="tableview">
		<colgroup>
			<col class="width100">
			<col class="widthauto">
			<col class="width100">
			<col class="widthauto">
		</colgroup>
		<tbody>
		
		<tr>
			<th>일정구분<i class="fa fa-check" aria-hidden="true"></i></th>
			<td>
				<form:select path="schdulSe" class="selectText width100">
					<form:options items="${schdulSe}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				<div><form:errors path="schdulSe" cssClass="error"/></div>
			</td>
			<th>공유범위<i class="fa fa-check" aria-hidden="true"></i></th>
			<td>
				<form:select path="schdulKindCode" class="selectText width100" onchange="javascript:schdulKindChk(this);">
					<form:options items="${schdulKindCode}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				<div><form:errors path="schdulKindCode" cssClass="error"/></div>
<!-- 				<select name="schdulKindCode" id="schdulKindCode" class="selectText width100" onchange="javascript:schdulKindChk(this);"> -->
<%-- 					<c:forEach var="schdulKindInfo" items="${schdulKindCode }" varStatus="status"> --%>
<%-- 						<option>${schdulKindInfo.codeNm}</option> --%>
<%-- 					</c:forEach> --%>
<!-- 				</select> -->
			</td>
		</tr>
		<tr>
			<th>중요도<i class="fa fa-check" aria-hidden="true"></i></th>
			<td colspan="3">
				<form:select path="schdulIpcrCode" class="selectText width100">
					<form:options items="${schdulIpcrCode}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				<div><form:errors path="schdulIpcrCode" cssClass="error"/></div>
			</td>
		</tr>
		<tr>
			<th>일정명<i class="fa fa-check" aria-hidden="true"></i></th>
			<td colspan="3">
				<form:input path="schdulNm" maxlength="255" class="inputText width100p"/>
				<div><form:errors path="schdulNm" cssClass="error"/></div>
			</td>
		</tr>
		<tr>
			<th>일정장소</th>
			<td colspan="3">
				<form:input path="schdulPlace" maxlength="255" class="inputText width100p"/>
				<div><form:errors path="schdulPlace" cssClass="error"/></div>
			</td>
		</tr>
		<tr>
			<th>일정내용<i class="fa fa-check" aria-hidden="true"></i></th>
			<td colspan="3">
				<form:textarea path="schdulCn" class="textArea width100p height150"/>
				<div><form:errors path="schdulCn" cssClass="error"/></div>
			</td>
		</tr>
		<tr>
			<th>날짜<i class="fa fa-check" aria-hidden="true"></i></th>
			<td colspan="3">
				<%-- <form:input path="schdulBgndeYYYMMDD" class="inputText width120" maxlength="10" readonly="true"/>
				<a href="#" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].schdulBgndeYYYMMDD);"><i class="fa fa-calendar-o" aria-hidden="true"></i></a> ~

				<form:input path="schdulEnddeYYYMMDD" class="inputText width120" maxlength="10" readonly="true"/>
				<a href="#" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].schdulEnddeYYYMMDD);"><i class="fa fa-calendar-o" aria-hidden="true"></i></a> --%>
				
				<form:input path="schdulBgndeYYYMMDD" class="inputText width120 datepic" maxlength="10" readonly="true"/>
				<a href="#">
					<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
				</a>
				~
				<form:input path="schdulEnddeYYYMMDD" class="inputText width120 datepic2" maxlength="10" readonly="true"/>
				<a href="#">
					<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
				</a>
			</td>
		</tr>
		<tr>
			<th>시간</th>
			<td colspan="3">
				<form:select path="schdulBgndeHH" class="selectText width50">
					<form:options items="${schdulBgndeHH}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				:
				<form:select path="schdulBgndeMM" class="selectText width50">
					<form:options items="${schdulBgndeMM}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				&nbsp;-&nbsp;
				<form:select path="schdulEnddeHH" class="selectText width50">
					<form:options items="${schdulEnddeHH}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				:
				<form:select path="schdulEnddeMM" class="selectText width50">
					<form:options items="${schdulEnddeMM}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
			</td>
		</tr>
		</tbody>
	</table>
	</form:form>

	<div class="popupbtngroup">
		<div class="fr">
			<button type="button" class="btn" onclick="javascript:fn_egov_save_IndvdlSchdulManage(document.forms[0]);return false;">저장</button>
		</div>
	</div>
</div>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="indvdlSchdulManageVO" staticJavascript="false" xhtml="true" cdata="false"/>
<script>
/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_IndvdlSchdulManage(){

	   var maxFileNum = document.getElementById('posblAtchFileNumber').value;

	   if(maxFileNum==null || maxFileNum==""){
	     	maxFileNum = 3;
	    }

	   var multi_selector = new MultiSelector( document.getElementById( 'egovComFileList' ), maxFileNum );

	   multi_selector.addElement( document.getElementById( 'egovComFileUploader' ) );


	   document.getElementsByName('reptitSeCode')[0].checked = true;


	   if("${indvdlSchdulManageVO.schdulBgnde}".length > 0){
		   var schdulBgnde = "${indvdlSchdulManageVO.schdulBgnde}";
		   document.getElementById("schdulBgndeYYYMMDD").value = schdulBgnde.substring(0,4) + "-" + schdulBgnde.substring(4,6) + "-" + schdulBgnde.substring(6,8);
	   }

	   if("${indvdlSchdulManageVO.schdulEndde}".length > 0){
		   var schdulEndde = "${indvdlSchdulManageVO.schdulEndde}";
		   document.getElementById("schdulEnddeYYYMMDD").value = schdulEndde.substring(0,4) + "-" + schdulEndde.substring(4,6) + "-" + schdulEndde.substring(6,8);
	   }
}
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_IndvdlSchdulManage(){
	
// 	location.href = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageList.do' />";
	window.close();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_IndvdlSchdulManage(form){
	//form.submit();return;
	if(confirm("<spring:message code="common.save.msg" />")){
		if(!validateIndvdlSchdulManageVO(form)){
			return;
		}else{
			var schdulBgndeYYYMMDD = document.getElementById('schdulBgndeYYYMMDD').value;
			var schdulEnddeYYYMMDD = document.getElementById('schdulEnddeYYYMMDD').value;

			form.schdulBgnde.value = schdulBgndeYYYMMDD.replaceAll('-','') + fn_egov_SelectBoxValue('schdulBgndeHH') +  fn_egov_SelectBoxValue('schdulBgndeMM');
			form.schdulEndde.value = schdulEnddeYYYMMDD.replaceAll('-','') + fn_egov_SelectBoxValue('schdulEnddeHH') +  fn_egov_SelectBoxValue('schdulEnddeMM');

			if(form.schdulBgnde.value > form.schdulEndde.value){
				alert("종료일이 시작일보다 빠를수 없습니다.");
				return;
			}
			var url = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegistActor.do'/>";
			var params = jQuery(form).serialize();
			jQuery.post(url, params, function(data) {
			var retVal = "closeY";
			setReturnValue(retVal);
			
			if( isBrowserCheck().indexOf("Internet") != -1 ) {
				opener.parent.fnCallback(retVal);
			}
			
			window.returnValue = retVal;
	  		window.close();		
			});
		}
	}
}

function isBrowserCheck(){ 
	var agt = navigator.userAgent.toLowerCase(); 
	if (agt.indexOf("chrome") != -1) return 'Chrome'; 
	if (agt.indexOf("opera") != -1) return 'Opera'; 
	if (agt.indexOf("staroffice") != -1) return 'Star Office'; 
	if (agt.indexOf("webtv") != -1) return 'WebTV'; 
	if (agt.indexOf("beonex") != -1) return 'Beonex'; 
	if (agt.indexOf("chimera") != -1) return 'Chimera'; 
	if (agt.indexOf("netpositive") != -1) return 'NetPositive'; 
	if (agt.indexOf("phoenix") != -1) return 'Phoenix'; 
	if (agt.indexOf("firefox") != -1) return 'Firefox'; 
	if (agt.indexOf("safari") != -1) return 'Safari'; 
	if (agt.indexOf("skipstone") != -1) return 'SkipStone'; 
	if (agt.indexOf("netscape") != -1) return 'Netscape'; 
	if (agt.indexOf("mozilla/5.0") != -1) return 'Mozilla'; 
	if (agt.indexOf("msie") != -1) { 
		// 익스플로러 일 경우 var rv = -1; 
		if (navigator.appName == 'Microsoft Internet Explorer') { 
			var ua = navigator.userAgent; 
			var re = new RegExp("MSIE ([0-9]{1,}[\.0-9]{0,})"); 
			if (re.exec(ua) != null) rv = parseFloat(RegExp.$1); 
		} return 'Internet Explorer '+rv; 
	} 
}


// /* ********************************************************
// * 주관 부서 팝업창열기
// ******************************************************** */
// function fn_egov_schdulDept_DeptSchdulManage(){

// 	var arrParam = new Array(1);
// 	arrParam[0] = self;
// 	arrParam[1] = "typeDeptSchdule";

// 	window.showModalDialog("<c:url value='/uss/olp/mgt/EgovMeetingManageLisAuthorGroupPopup.do' />", arrParam ,"dialogWidth=800px;dialogHeight=500px;resizable=yes;center=yes");
// }

// /* ********************************************************
// * 아이디  팝업창열기
// ******************************************************** */
// function fn_egov_schdulCharger_DeptSchdulManagee(){
// 	var arrParam = new Array(1);
// 	arrParam[0] = window;
// 	arrParam[1] = "typeDeptSchdule";

//  	window.showModalDialog("<c:url value='/uss/olp/mgt/EgovMeetingManageLisEmpLyrPopup.do' />", arrParam,"dialogWidth=800px;dialogHeight=500px;resizable=yes;center=yes");
// }

// /* ********************************************************
// * RADIO BOX VALUE FUNCTION
// ******************************************************** */
// function fn_egov_RadioBoxValue(sbName)
// {
// 	var FLength = document.getElementsByName(sbName).length;
// 	var FValue = "";
// 	for(var i=0; i < FLength; i++)
// 	{
// 		if(document.getElementsByName(sbName)[i].checked == true){
// 			FValue = document.getElementsByName(sbName)[i].value;
// 		}
// 	}
// 	return FValue;
// }
/* ********************************************************
* SELECT BOX VALUE FUNCTION
******************************************************** */
function fn_egov_SelectBoxValue(sbName)
{
	var FValue = "";
	for(var i=0; i < document.getElementById(sbName).length; i++)
	{
		if(document.getElementById(sbName).options[i].selected == true){

			FValue=document.getElementById(sbName).options[i].value;
		}
	}

	return  FValue;
}
/* ********************************************************
* PROTOTYPE JS FUNCTION
******************************************************** */
String.prototype.trim = function(){
	return this.replace(/^\s+|\s+$/g, "");
}

String.prototype.replaceAll = function(src, repl){
	 var str = this;
	 if(src == repl){return str;}
	 while(str.indexOf(src) != -1) {
	 	str = str.replace(src, repl);
	 }
	 return str;
}
//원장일정 체크
function schdulKindChk(obj){
	var sel = jQuery(obj);
	if( sel.val() == '4' ) {
		jQuery('input[name="schdulNm"]').val('[원장님 일정]');
	}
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

//달력 함수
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
</body>
</html>