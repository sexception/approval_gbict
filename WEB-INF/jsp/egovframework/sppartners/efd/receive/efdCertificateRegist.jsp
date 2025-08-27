<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<%
 /**
  * @Class Name  : efdCertificateRegist.jsp
  * @Description : efdCertificateRegist 화면
  * @Modification Information
  * @
  * @  수정일       수정자                   수정내용
  * @ -------      --------    ---------------------------
  * @ 2016.10.27  	임종호                  최초 생성
  *
  *  @author 임종호
  *  @since 2016.10.27
  *  @version 1.0
  *  @see
  *
  */
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/multiFile.js' /> "></script>
<script type="text/javascript" src="<c:url value='/validator.do'/>"></script>
<validator:javascript formName="certificateVO" staticJavascript="false" xhtml="true" cdata="false"/>
		
<script type="text/javaScript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	jQuery(function() {
		/* var now = new Date();
		var nowFormat = now.getFullYear() + "-" + ("0" + (now.getMonth() + 1)).slice(-2) + "-" + ("0" + now.getDate()).slice(-2);
		jQuery('input[name="rceptDate"]').val(nowFormat); */
		
		var frm = jQuery('form[name="certificateVO"]');
		var cfcId = frm.find('input[name="cfcId"]').val();
		var gubun = jQuery('#gubun').val();
		if( cfcId == '' && gubun == 'A' ) {
			fncChangeCts();
			var tmpEncpn = "${adbUser.encpn}";
			tmpEncpn = tmpEncpn.substring(0, 4) + '-' + tmpEncpn.substring(4, 6) + '-' + tmpEncpn.substring(6, 8);
			frm.find('input[name="inDate"]').val(tmpEncpn);
			frm.find('input[name="outDate"]').val('-');

			fncChangeGubun();
		} else if( gubun == 'B' ) {
			frm.find('input').removeAttr('readonly');

			jQuery('#cInDate').css('display', '');
			jQuery('#cOutDate').css('display', '');
		}
	});
	
	function fn_egov_NormalCalendar(frm, sDate, vDate) {
		var retVal;

// 		var url = frm.cal_url.value;
		var url = "<c:url value='/sym/cal/EgovNormalCalPopup.do'/>";

		var varParam = new Object();
		varParam.sDate = sDate.value;

		// IE
		//var openParam = "dialogWidth:252px;dialogHeight:175px;scroll:no;status:no;center:yes;resizable:yes;";
		// FIREFOX
		var openParam = "";
		var sAppName = navigator.appName ;

		if( sAppName.indexOf("Netscape") > -1){
			openParam = "dialogWidth:275px;dialogHeight:192px;scroll:no;status:no;center:yes;resizable:yes;";
		}else if(sAppName.indexOf("Microsoft") > -1){
			openParam = "dialogWidth:275px;dialogHeight:192px;scroll:no;status:no;center:yes;resizable:yes;";
		}else{
			openParam = "dialogWidth:275px;dialogHeight:192px;scroll:no;status:no;center:yes;resizable:yes;";
		}
	
		retVal = window.showModalDialog(url, varParam, openParam, "calendarCallback");

		otherParameters[0] = fn_egov_NormalCalendar.arguments.length;
		otherParameters[1] = sDate;
		otherParameters[2] = vDate;
		
		if (retVal) {
			if(fn_egov_NormalCalendar.arguments.length == 2){
				sDate.value = retVal.vDate;
			}else{
				sDate.value = retVal.sDate;
				vDate.value = retVal.vDate;
			}
			fncGapTime();
		}
	}
	
	/* ********************************************************
	* 달력콜백 함수
	******************************************************** */
	function calendarCallback(retVal) {
		if (retVal) {
			if (otherParameters[0] == 2) {
				otherParameters[1].value = retVal.vDate;
			} else {
				otherParameters[1].value = retVal.sDate;
				otherParameters[2].value = retVal.vDate;
			}
		}
		fncGapTime();
	}
	
	/* ********************************************************
	* 저장처리화면
	******************************************************** */
	function fn_regist_Certificate(form) {
		if ($('#gubun').val() == "C" && form.submissionPlace.value == "") {
			alert ("제출처를 입력하세요.");
			return;
		}
		
		if(confirm("<spring:message code="common.save.msg" />")){
			if(!validateCertificateVO(form)){
				return;
			}else{
				//form.cmd.value = "Regist";
				
				form.action = "<c:url value='/efd/receive/CertificateRegist.do'/>";
				form.submit();
			}
		}
	}
	
	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fn_list_Certificate(){
		/* document.certificateVO.action = "<c:url value='/efd/receive/CertificateList.do'/>";
		document.certificateVO.submit(); */
		location.href= "<c:url value='/efd/receive/CertificateList.do'/>";
	}
	
	/* ********************************************************
	* 겸직 선택 함수
	******************************************************** */
	function fncChangeCts() {
		var frm = jQuery('form[name="certificateVO"]');
		frm.find('input[name="orgnztNm"]').val(jQuery('#selCts').find('option:selected').text());
		frm.find('input[name="rspofcNm"]').val(jQuery('#selCts').val());
		frm.find('input[name="cfcName"]').val('${user.name}');
	}
	
	/* ********************************************************
	* 구분 선택 함수
	******************************************************** */
	function fncChangeGubun() {
		var frm = jQuery('form[name="certificateVO"]');
		var gubun = jQuery('#gubun').val();
		if( gubun == 'A' || gubun == 'C') {
			if (gubun == 'C') {
				jQuery('#selCts').css('display', 'none');
				$("#submissionPlace").attr ("readonly", false).attr ("disabled", false).parent ().prev ().find ("i").addClass("fa fa-check");
			} else {
				jQuery('#selCts').css('display', '');
				$("#submissionPlace").attr ("readonly", true).attr ("disabled", true).parent ().prev ().find ("i").removeClass("fa fa-check");
			}
			frm.find('input[name="orgnztNm"]').val(jQuery('#selCts').find('option:selected').text()).attr('readonly', 'true');
			frm.find('input[name="rspofcNm"]').val(jQuery('#selCts').val()).attr('readonly', 'true');
			frm.find('input[name="cfcName"]').val('${user.name}').attr('readonly', 'true');
			
			var tmpAdres = "${user.houseAdres}";
			frm.find('input[name="adres"]').val(tmpAdres);
			
			var tmpEncpn = "${adbUser.encpn}";
			tmpEncpn = tmpEncpn.substring(0, 4) + '-' + tmpEncpn.substring(4, 6) + '-' + tmpEncpn.substring(6, 8);
			frm.find('input[name="inDate"]').val(tmpEncpn).attr('readonly', 'true');
			frm.find('input[name="outDate"]').val('-').attr('readonly', 'true');
			frm.find('input[name="cfcRange"]').val('').attr('readonly', 'true');
			
			jQuery('#cInDate').css('display', 'none');
			jQuery('#cOutDate').css('display', 'none');
			fncGapTime();
			
			var tmpBrthdy = '${adbUser.brthdy}';
			tmpBrthdy = tmpBrthdy.substring(0, 4) + '-' + tmpBrthdy.substring(4, 6) + '-' + tmpBrthdy.substring(6, 8);
			jQuery('input[name="birth"]').val(tmpBrthdy);
		} else if (gubun == 'B') {
			jQuery('#selCts').css('display', 'none');
			$("#submissionPlace").attr ("readonly", true).attr ("disabled", true).parent ().prev ().find ("i").removeClass("fa fa-check");
			
			frm.find('input:not([name="pageIndex"]):not([name="searchCondition"]):not([name="searchKeyword"])').val('').removeAttr('readonly');

			jQuery('#cInDate').css('display', '');
			jQuery('#cOutDate').css('display', '');
			
			frm.find('input[name="inDate"]').attr('readonly', 'true');
			frm.find('input[name="outDate"]').attr('readonly', 'true');
			frm.find('input[name="cfcRange"]').attr('readonly', 'true');
		}
	}
	
	// 달력 반복일때 가능하게 수정
	function fncCalendarMulti(obj, form) {
		fn_egov_NormalCalendar(form, jQuery(obj).prev().get(0), jQuery(obj).prev().get(0));
	}
	
	// 두 날짜 계산
	function fncGapTime() {
		var frm = jQuery('form[name="certificateVO"]');
		var gubun = jQuery('#gubun').val();
		var date1 = document.certificateVO.outDate.value;
		var date2 = document.certificateVO.inDate.value;
		
		if( gubun == 'B' && (date1 == '' || date2 == '') ) {
			return false;
		}
		
		// 퇴사일
		var arr1 = date1.split('-');
		var outDate = new Date(arr1[0], arr1[1]-1, arr1[2]);
		// 입사일
		var arr2 = date2.split('-');
		var inDate = new Date(arr2[0], arr2[1]-1, arr2[2]);
		if( gubun == 'A' || gubun == 'C') {
			outDate = new Date();
		}
		var diff = outDate - inDate;
	    var currDay = 24 * 60 * 60 * 1000;// 시 * 분 * 초 * 밀리세컨
	    var currMonth = currDay * 30;// 월 만듬
	    var currYear = currMonth * 12; // 년 만듬
// 	    console.log(parseInt(diff/currDay));
// 	    console.log(parseInt(diff/currMonth));
// 	    console.log(parseInt(diff/currYear));
	    
	    var gapMonth = parseInt(diff/currMonth) % 12;
	    var gapYear = parseInt(diff/currYear);
	    
	    var ret = '';
	    if( gapYear > 0 ) {
	    	ret += gapYear + '년 ';
	    }
	    if( gapMonth > 0 ) {
	    	ret += gapMonth + '개월';
	    }
	    if( gapYear == 0 && gapMonth == 0 ) {
	    	ret += '1개월';
	    }
	    
	    frm.find('input[name="cfcRange"]').val(ret)
	}
</script>

<!-- 컨텐츠영역 -->
<form:form commandName="certificateVO" name="certificateVO" method="post">
	<form:hidden path="searchCondition"/>
	<form:hidden path="searchKeyword"/>
	<form:hidden path="pageIndex"/>
	<form:hidden path="cfcId"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>증명서발급신청</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fn_list_Certificate();">목록</button>
      	</div>
      	<div class="fr">
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fn_regist_Certificate(document.certificateVO);">신청</button>
      	</div>
	</div>
	<div class="subcontents">
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>증명서 종류</th>
					<td colspan="3">
						<select id="gubun" name="gubun" class="selectText width150" onchange="fncChangeGubun();" <c:if test="${not empty certificateVO.cfcId }">disabled="true"</c:if>>
							<option value="A" <c:if test="${certificateVO.gubun eq 'A' }">selected</c:if>>재직증명서</option>
							<option value="B" <c:if test="${certificateVO.gubun eq 'B' }">selected</c:if>>경력증명서</option>
							<option value="C" <c:if test="${certificateVO.gubun eq 'C' }">selected</c:if>>위임장</option>
						</select>
						<c:if test="${empty certificateVO.cfcId }">
							<select id="selCts" class="selectText width150" onchange="fncChangeCts();">
								<option value="${user.rspofcNm }" <c:if test="${user.uniqId eq certificateVO.regId }"> selected</c:if>>${user.orgnztNm }</option>
								<c:forEach var="item" items="${user.adbCtsList }">
									<option value="${item.rspofcNm }" <c:if test="${item.ctsEsntlId eq certificateVO.regId }"> selected</c:if>>${item.orgnztNm }</option>
								</c:forEach>
							</select>
						</c:if>
					</td>
				</tr>
				<tr>
					<th>근무부서<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="orgnztNm" title="근무부서" size="300" maxlength="300" class="inputText width100p" readonly="true"/>
						<div><form:errors path="orgnztNm"/></div>
					</td>
					<th>직책<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="rspofcNm" title="직책" size="100" maxlength="100" class="inputText width100p" readonly="true"/>
						<div><form:errors path="rspofcNm"/></div>
					</td>
				</tr>
				<tr>
					<th>제출처<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<form:input path="submissionPlace" title="제출처" size="300" maxlength="300" class="inputText width100p"/>
						<div><form:errors path="submissionPlace"/></div>
					</td>
				</tr>
				<tr>
					<th>성명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="cfcName" title="근무부서" size="10" maxlength="10" class="inputText width100p" readonly="true"/>
						<div><form:errors path="cfcName"/></div>
					</td>
					<th>생년월일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="birth" title="생년월일" size="20" maxlength="20" class="inputText width100p"/>
						<div><form:errors path="birth"/></div>
					</td>
				</tr>
				<tr>
					<th>주소<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<form:input path="adres" title="주소" size="1000" maxlength="1000" class="inputText width100p"/>
						<div><form:errors path="adres"/></div>
					</td>
				</tr>
				<tr>
					<th>입사일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="inDate" title="입사일" size="20" maxlength="20" class="inputText width100" readonly="true"/>
						<a href="#" id="cInDate" onclick="fncCalendarMulti(this, document.certificateVO);"><i class="fa fa-calendar"></i></a>
						<div><form:errors path="inDate"/></div>
					</td>
					<th>퇴사일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="outDate" title="퇴사일" size="20" maxlength="20" class="inputText width100" readonly="true"/>
						<a href="#" id="cOutDate" onclick="fncCalendarMulti(this, document.certificateVO);"><i class="fa fa-calendar"></i></a>
						<div><form:errors path="outDate"/></div>
					</td>
				</tr>
				<tr>
					<th>근무기간<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="cfcRange" title="근무기간" size="20" maxlength="20" class="inputText width100p" readonly="true"/>
						<div><form:errors path="cfcRange"/></div>
					</td>
					<th>용도<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="cfcUse" title="용도" size="1000" maxlength="1000" class="inputText width100p"/>
						<div><form:errors path="cfcUse"/></div>
					</td>
				</tr>
				<tr>
					<th>기타</th>
					<td colspan="3">
						<form:textarea path="etc" title="기타" class="textArea width100p height150"/>
	      				<div><form:errors path="etc"/></div>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
</div>
</form:form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />