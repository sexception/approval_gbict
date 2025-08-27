<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ page import="java.util.*, java.text.*"  %>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysYear"><fmt:formatDate value="${now}" pattern="yyyy" /></c:set> 
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>"></script>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>

<%
	/*
	 * 날짜 : 20160810
	 * 작성자 : 채종욱
	 * 목적 : 지원사업관리  수정 부분
	 * 변경내용 : 디자인 작성
	 *
	 * 날짜 : 20160817
	 * 작성자 : 채종욱
	 * 변경내용 : 뷰 적용
	 *
	 * 날짜 : 20160831
	 * 작성자 : 채종욱
	 * 변경내용 : 
	 *  1. 첨부 파일 업로드 적용
	 *  2. 사업 상태 변경
	 * 
	 * 날짜 : 20160901
	 * 작성자 : 채종욱
	 * 변경내용 : 사업상태 코드화 추가 
	 *
	 */
%>

<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancView.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Delete() {
		if (confirm("해당 공고정보를 삭제 하시겠습니까?") == true) {

			document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancDelete.do'/>"
			document.subForm.submit();
		} else {
			return;
		}
	}

	function showModalDialogCallback(retVal) {

		if (retVal != null) {
			var tmp = retVal.split("|");
			document.subForm.tt.value = tmp[0];
			document.subForm.tt1.value = tmp[1];
		}
	}

	function showModalDialogCallback(retVal) {
		if (retVal) {
			var tmp = retVal.split("|");
			document.subForm.taskReqstSeq.value = tmp[0];
			document.subForm.taskReqstName.value = tmp[1];
		}
	}

	function getTimeStamp(d) {

		var s = leadingZeros(d.getFullYear(), 4) + '-' + leadingZeros(d.getMonth() + 1, 2) + '-' + leadingZeros(d.getDate(), 2) + ' ' +

		leadingZeros(d.getHours(), 2) + ':' + leadingZeros(d.getMinutes(), 2) + ':' + leadingZeros(d.getSeconds(), 2);

		return s;
	}

	function leadingZeros(n, digits) {
		var zero = '';
		n = n.toString();

		if (n.length < digits) {
			for (i = 0; i < digits - n.length; i++)
				zero += '0';
		}
		return zero + n;
	}

	function fn_egov_go_Popup() {
		var retVal;
		var url = "<c:url value='/pohangTP/TbSpmg/popupTaskRequestList.do' />";
		var varParam = new Object();
		var openParam = "scrollbars:auto;menubar:no;dialogWidth: 850px; dialogHeight: 780px; toolbar:no;location:no;status:no; resizable: 0, scroll: 1, center: 1";
		retVal = window.showModalDialog(url, varParam, openParam);

		if (retVal) {
			var tmp = retVal.split("|");
			document.subForm.taskReqstSeq.value = tmp[0];
			document.subForm.taskReqstName.value = tmp[1];
		}
	}

	$(document).ready(function() {
<%/*
			 * 날짜 : 20160817
			 * 작성자 : 채종욱
			 * 목적 : input box에 입력 값 넣기
			 * 변경내용 : 
			 *
			 */%>
	// 변수 설정
		var cmptInputSdate = "${bsnspblancVO.cmptInputSdate}";
		var cmptInputEdate = "${bsnspblancVO.cmptInputEdate}";
		var closingDate = "${bsnspblancVO.closingDate}";
		var bsnsSdateTemp = "${bsnspblancVO.bsnsSdate}";
		var bsnsEdateTemp = "${bsnspblancVO.bsnsEdate}";

		// 변수 형태 변경
		bsnsSdate = bsnsSdateTemp.substr(0, 4) + "-" + bsnsSdateTemp.substr(4, 2) + "-" + bsnsSdateTemp.substr(6, 2);
		bsnsEdate = bsnsEdateTemp.substr(0, 4) + "-" + bsnsEdateTemp.substr(4, 2) + "-" + bsnsEdateTemp.substr(6, 2);

		///// 값 적용 시작////////////////////////////////////////////////////////////////////////////////////////////////

		// 연구과제명
		$("#taskReqstName").val("${bsnspblancVO.taskReqstName}");

		// 연구과제seq
		$("#taskReqstSeq").val("${bsnspblancVO.taskReqstSeq}");

		//사업년도
		$("#bsnsNum").val("${bsnspblancVO.bsnsNum}");

		// 지원사업명
		$("#bsnsName").val("${bsnspblancVO.bsnsName}");

		//사업상태 라디오 체크
		$("input:radio[name='bsnsStatusCd']:radio[value='${bsnspblancVO.bsnsStatusCd}']").attr("checked", true);

		//전산입력기간 시작
		$("#cmptInputSdate").val(cmptInputSdate);

		//날짜
		$("#cmptInputSday").val(cmptInputSdate.substr(0, 10));

		//시
		$("#cmptInputShour").val(cmptInputSdate.substr(11, 2));

		//분
		$("#cmptInputSminute").val(cmptInputSdate.substr(14, 2));

		//전산입력기간종료 
		$("#cmptInputEdate").val("${bsnspblancVO.cmptInputEdate}");

		//날짜		
		$("#cmptInputEday").val(cmptInputEdate.substr(0, 10));

		//시
		$("#cmptInputEhour").val(cmptInputEdate.substr(11, 2));

		//분
		$("#cmptInputEminute").val(cmptInputEdate.substr(14, 2));

		//사업기간시작
		$("#bsnsSdate").val(bsnsSdate);

		//사업기간종료
		$("#bsnsEdate").val(bsnsEdate);

		//신청마감 일시
		$("#closingDate").val(closingDate);

		//신청마감 날짜
		$("#closingDay").val(closingDate.substr(0, 10));
		
		//시
		var tmpClosingHour = closingDate.substr(11, 2);
		if(tmpClosingHour == "")
		{
			$("#closingHour").val("00");
		}else{
			$("#closingHour").val(tmpClosingHour);
		}
		
		//분
		var tmpClosingMinute = closingDate.substr(14, 2);
		if(tmpClosingMinute == "")
		{
			$("#closingMinute").val("00");
		}else{
			$("#closingMinute").val(tmpClosingMinute);
		}
		
		///// 값 적용 종료////////////////////////////////////////////////////////////////////////////////////////////////	

		fn_egov_go_suprealm_Modify = function() {
<%// 20160817 채종욱 다음을 누르면 저장이 되도록 임시 변경
			//document.subForm.action = "<c:url value='/pohangTp/TbSpmg/suprealmModify.do'/>"%>
	fn_egov_go_update();
			//document.subForm.submit();
		}

		// 임시로 설정
		fn_egov_go_update = function() {

			if ($("#taskReqstSeq").val() == "") {
				alert("연구과제명을 선택해 주세요.");
				return false;
			}

			if ($("#cmptInputSday").val() == "") {
				alert("전산 입력기간 시작일을 넣어주세요.");
				return false;
			}

			if ($("#cmptInputEday").val() == "") {
				alert("전산 입력기간 종료일을 넣어주세요.");
				return false;
			}
<%/*
			 * 날짜 : 20160815
			 * 작성자 : 채종욱
			 * 목적 : 1. 날짜 + 시간  + 분  + 초 형태를 만들어 Date 타입으로 변경
			 *      2. yyyy-MM-dd HH:mm:ss 형태로 변경  
			 */%>
			var cmptInputSdate = new Date(($("#cmptInputSday").val() + " " + $("#cmptInputShour").val() + ":" + $("#cmptInputSminute").val() + ":00").replace(/-/g, '/'));
			var cmptInputEdate = new Date(($("#cmptInputEday").val() + " " + $("#cmptInputEhour").val() + ":" + $("#cmptInputEminute").val() + ":00").replace(/-/g, '/'));
			var closingDate = new Date(($("#closingDay").val() + " " + $("#closingHour").val() + ":" + $("#closingMinute").val() + ":00").replace(/-/g, '/'));

			$("#cmptInputSdate").val(getTimeStamp(cmptInputSdate));
			$("#cmptInputEdate").val(getTimeStamp(cmptInputEdate));
			$("#closingDate").val(getTimeStamp(closingDate));

			$("#bsnsSdate").val($("#bsnsSdate").val().replace(/-/gi, ""));
			$("#bsnsEdate").val($("#bsnsEdate").val().replace(/-/gi, ""));
<%/*
			 * 날짜 : 20160831
			 * 작성자 : 채종욱
			 * 목적 : 파일 업로드를 위해 필요한 함수이기에 추가
			 *        
			 */%>
			reNameAtchFile();

			$("#subForm").attr("action", "<c:url value='/pohangTp/TbSpmg/bsnsplancUpdate.do'/>");
			$("#subForm").submit();
		}
	});

	$(window).load(function() {
		//console.log( "window loaded" );
	});
	
	$(function(){
		$(".datepic, .datepic2, .datepic3, .datepic4, .datepic5").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+20', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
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
	
	
	function fn_addLine(){
		var count = $("#bsnsComment tr").length;
		for(;;){
			if($("#listY_"+count+"").val() == undefined){
					break;
			}
			count++;
		}
		
		var tmp = "<tr>";

			tmp +=    "<td align='center'>";
			tmp +=		"<select name='tbBsnsProgressCmtVOList["+count+"].year' id='listY_"+count+"'>";
			tmp +=				"<c:forEach begin='${ sysYear-5}' end='${sysYear+10 }' varStatus='status'>"
			tmp +=					"<option value='<c:out value='${status.index}'/>'  <c:if test='${result.year eq status.index }'>selected='selected'</c:if>> <c:out value='${status.index}'/></option>"
			tmp +=				"</c:forEach>"
			tmp +=			"</select>년"
			tmp +=     "</td>"  
			tmp +=     "<td align='center'>"   
			tmp +=			"<select name='tbBsnsProgressCmtVOList["+count+"].month'>"
			tmp +=					"<c:forEach begin='1' end='12' varStatus='status'>"
			tmp +=						"<option value='${status.index }' <c:if test='${result.month eq status.index }'>selected='selected'</c:if>><c:out value='${status.index}'/></option>"
			tmp +=				   "</c:forEach>"	
			tmp +=			"</select>월"
			tmp +=		"</td>"

			tmp +=		"<td align='center'>"
			tmp +=			"<textarea rows='' cols='' name='tbBsnsProgressCmtVOList["+count+"].comment' class='width800'></textarea>"
			tmp +=		"</td>"
			tmp +=		"<td align='center'>"
			tmp +=			"<input type='button' value='삭제' class='btn' onclick='javascript:deleteLine(this)'>"
			tmp +=		"</td>"
			tmp +=	"</tr>"	
			$("#bsnsComment").append(tmp);
	}
	
	function deleteLine(obj) {
		$(obj).parent().parent().remove();
/* 		$(obj).prev().remove();
		$(obj).prev().remove();
		$(obj).next().remove();
		$(obj).remove(); */
	}
</script>

<!-- 컨텐츠영역 -->
<form name="subForm" id="subForm" method="post" enctype="multipart/form-data">
	<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${bsnspblancVO.bsnsPblanc}" />
	<input type="hidden" name="pageTp" value="${bsnspblancVO.pageTp}" />
	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}"/>
	<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}"/>
	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}"/>
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지원사업 등록<c:out value='${year }'/></h2>
			<div class="rbtn"></div>
		</div>

		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_suprealm_Modify();">다음</button>
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<div class="writepagetxt fr">
				<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
			</div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>지원사업정보
			</h3>
			<!-- 문서검색 팝업 (선택값 전송) //-->
			<input type="hidden" name="tt" />
			<input type="hidden" name="tt1" />
			<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
			<!-- 문서검색 팝업 (선택값 전송) //-->
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>
							연구과제명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<div class="inline">
								<input type="text" class="inputText popuptext disabled" style="width: calc(100% - 50px)" name="taskReqstName" id="taskReqstName" readonly>
								<input type="hidden" name="taskReqstSeq" id="taskReqstSeq" />
								<button type="button" class="btn popuplink" onclick="fn_egov_go_Popup()">검색</button>
							</div>
						</td>
					</tr>
					<tr>
						<th>
							사업연도<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<c:set var="now" value="<%=new java.util.Date()%>" />
							<c:set var="sysYear"><fmt:formatDate value="${now}" pattern="yyyy" /></c:set> 
							<select class="selectText width120" name="bsnsNum" id="bsnsNum">
								<c:forEach begin="${sysYear - 10}" end="${sysYear + 10}" var="i" varStatus="result">
									<option value="${i}" <c:if test="${searchVO.bsnsNum eq i}">selected</c:if>>${i}</option>
								</c:forEach>
							</select> &nbsp;년도
							<script>if("${searchVO.bsnsPblanc}" != '') $("#bsnsNum").val("${searchVO.bsnsNum}")</script>
						</td>
						<th>사업상태</th>
						<td>
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<label> <input type="radio" name="bsnsStatusCd" id="bsnsStatusCd" <c:if test='${bsnspblancVO.bsnsStatusCd eq comCodeList.code}'> checked='checked'</c:if> value="${comCodeList.code}">
									<c:out value="${comCodeList.codeNm}" />
								</label>
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th>
							지원사업명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="bsnsName" id="bsnsName">
						</td>
					</tr>
					<tr>
						<th>
							전산입력기간<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="hidden" name="cmptInputSdate" id="cmptInputSdate">
							<input type="text" readonly class="inputText datepic" style="width: calc(50% - 180px);" name="cmptInputSday" id="cmptInputSday">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
							</a>
							<select class="selectText width50" name="cmptInputShour" id="cmptInputShour">
								<option value="00">00</option>
								<option value="09">09</option>
								<option value="10">10</option>
								<option value="11">11</option>
								<option value="12">12</option>
								<option value="13">13</option>
								<option value="14">14</option>
								<option value="15">15</option>
								<option value="16">16</option>
								<option value="17">17</option>
								<option value="18">18</option>
								<option value="19">19</option>
								<option value="20">20</option>
								<option value="21">21</option>
								<option value="22">22</option>
								<option value="23">23</option>
							</select>
							&nbsp;시&nbsp;
							<select class="selectText width50" name="cmptInputSminute" id="cmptInputSminute">
								<option title="00" value="00">00</option>
								<option title="01" value="01">01</option>
								<option title="02" value="02">02</option>
								<option title="03" value="03">03</option>
								<option title="04" value="04">04</option>
								<option title="05" value="05">05</option>
								<option title="06" value="06">06</option>
								<option title="07" value="07">07</option>
								<option title="08" value="08">08</option>
								<option title="09" value="09">09</option>
								<option title="10" value="10">10</option>
								<option title="11" value="11">11</option>
								<option title="12" value="12">12</option>
								<option title="13" value="13">13</option>
								<option title="14" value="14">14</option>
								<option title="15" value="15">15</option>
								<option title="16" value="16">16</option>
								<option title="17" value="17">17</option>
								<option title="18" value="18">18</option>
								<option title="19" value="19">19</option>
								<option title="20" value="20">20</option>
								<option title="21" value="21">21</option>
								<option title="22" value="22">22</option>
								<option title="23" value="23">23</option>
								<option title="24" value="24">24</option>
								<option title="25" value="25">25</option>
								<option title="26" value="26">26</option>
								<option title="27" value="27">27</option>
								<option title="28" value="28">28</option>
								<option title="29" value="29">29</option>
								<option title="30" value="30">30</option>
								<option title="31" value="31">31</option>
								<option title="32" value="32">32</option>
								<option title="33" value="33">33</option>
								<option title="34" value="34">34</option>
								<option title="35" value="35">35</option>
								<option title="36" value="36">36</option>
								<option title="37" value="37">37</option>
								<option title="38" value="38">38</option>
								<option title="39" value="39">39</option>
								<option title="40" value="40">40</option>
								<option title="41" value="41">41</option>
								<option title="42" value="42">42</option>
								<option title="43" value="43">43</option>
								<option title="44" value="44">44</option>
								<option title="45" value="45">45</option>
								<option title="46" value="46">46</option>
								<option title="47" value="47">47</option>
								<option title="48" value="48">48</option>
								<option title="49" value="49">49</option>
								<option title="50" value="50">50</option>
								<option title="51" value="51">51</option>
								<option title="52" value="52">52</option>
								<option title="53" value="53">53</option>
								<option title="54" value="54">54</option>
								<option title="55" value="55">55</option>
								<option title="56" value="56">56</option>
								<option title="57" value="57">57</option>
								<option title="58" value="58">58</option>
								<option title="59" value="59">59</option>
							</select>
							&nbsp;분 &nbsp;~&nbsp;
							<input type="hidden" class="inputText" style="width: calc(50% - 180px);" name="cmptInputEdate" id="cmptInputEdate">
							<input type="text" readonly class="inputText datepic2" style="width: calc(50% - 180px);" name="cmptInputEday" id="cmptInputEday">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
							</a>
							<select class="selectText width50" name="cmptInputEhour" id="cmptInputEhour">
								<option value="00">00</option>
								<option value="09">09</option>
								<option value="10">10</option>
								<option value="11">11</option>
								<option value="12">12</option>
								<option value="13">13</option>
								<option value="14">14</option>
								<option value="15">15</option>
								<option value="16">16</option>
								<option value="17">17</option>
								<option value="18">18</option>
								<option value="19">19</option>
								<option value="20">20</option>
								<option value="21">21</option>
								<option value="22">22</option>
								<option value="23">23</option>
							</select>
							&nbsp;시&nbsp;
							<select class="selectText width50" name="cmptInputEminute" id="cmptInputEminute">
								<option title="00" value="00">00</option>
								<option title="01" value="01">01</option>
								<option title="02" value="02">02</option>
								<option title="03" value="03">03</option>
								<option title="04" value="04">04</option>
								<option title="05" value="05">05</option>
								<option title="06" value="06">06</option>
								<option title="07" value="07">07</option>
								<option title="08" value="08">08</option>
								<option title="09" value="09">09</option>
								<option title="10" value="10">10</option>
								<option title="11" value="11">11</option>
								<option title="12" value="12">12</option>
								<option title="13" value="13">13</option>
								<option title="14" value="14">14</option>
								<option title="15" value="15">15</option>
								<option title="16" value="16">16</option>
								<option title="17" value="17">17</option>
								<option title="18" value="18">18</option>
								<option title="19" value="19">19</option>
								<option title="20" value="20">20</option>
								<option title="21" value="21">21</option>
								<option title="22" value="22">22</option>
								<option title="23" value="23">23</option>
								<option title="24" value="24">24</option>
								<option title="25" value="25">25</option>
								<option title="26" value="26">26</option>
								<option title="27" value="27">27</option>
								<option title="28" value="28">28</option>
								<option title="29" value="29">29</option>
								<option title="30" value="30">30</option>
								<option title="31" value="31">31</option>
								<option title="32" value="32">32</option>
								<option title="33" value="33">33</option>
								<option title="34" value="34">34</option>
								<option title="35" value="35">35</option>
								<option title="36" value="36">36</option>
								<option title="37" value="37">37</option>
								<option title="38" value="38">38</option>
								<option title="39" value="39">39</option>
								<option title="40" value="40">40</option>
								<option title="41" value="41">41</option>
								<option title="42" value="42">42</option>
								<option title="43" value="43">43</option>
								<option title="44" value="44">44</option>
								<option title="45" value="45">45</option>
								<option title="46" value="46">46</option>
								<option title="47" value="47">47</option>
								<option title="48" value="48">48</option>
								<option title="49" value="49">49</option>
								<option title="50" value="50">50</option>
								<option title="51" value="51">51</option>
								<option title="52" value="52">52</option>
								<option title="53" value="53">53</option>
								<option title="54" value="54">54</option>
								<option title="55" value="55">55</option>
								<option title="56" value="56">56</option>
								<option title="57" value="57">57</option>
								<option title="58" value="58">58</option>
								<option title="59" value="59">59</option>
							</select>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>사업기간</th>
						<td>
							<input type="text" class="inputText datepic3" style="width: calc(50% - 30px);" name="bsnsSdate" readonly id="bsnsSdate">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic3').datepicker('show');"></i>
							</a> ~
							<input type="text" class="inputText datepic4" style="width: calc(50% - 30px);" name="bsnsEdate" readonly id="bsnsEdate">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic4').datepicker('show');"></i>
							</a>
						<th>신청 마감</th>
						<td>
							<input type="hidden" name="closingDate" id="closingDate">
							<input type="text" class="inputText datepic5" style="width: calc(100% - 170px);" name="closingDay" readonly id="closingDay">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic5').datepicker('show');"></i>
							</a>
							<select class="selectText width50" name="closingHour" id="closingHour">
								<option value="00">00</option>
								<option value="09">09</option>
								<option value="10">10</option>
								<option value="11">11</option>
								<option value="12">12</option>
								<option value="13">13</option>
								<option value="14">14</option>
								<option value="15">15</option>
								<option value="16">16</option>
								<option value="17">17</option>
								<option value="18">18</option>
								<option value="19">19</option>
								<option value="20">20</option>
								<option value="21">21</option>
								<option value="22">22</option>
								<option value="23">23</option>
							</select>
							&nbsp;시&nbsp;
							<select class="selectText width50" name="closingMinute" id="closingMinute">
								<option title="00" value="00">00</option>
								<option title="01" value="01">01</option>
								<option title="02" value="02">02</option>
								<option title="03" value="03">03</option>
								<option title="04" value="04">04</option>
								<option title="05" value="05">05</option>
								<option title="06" value="06">06</option>
								<option title="07" value="07">07</option>
								<option title="08" value="08">08</option>
								<option title="09" value="09">09</option>
								<option title="10" value="10">10</option>
								<option title="11" value="11">11</option>
								<option title="12" value="12">12</option>
								<option title="13" value="13">13</option>
								<option title="14" value="14">14</option>
								<option title="15" value="15">15</option>
								<option title="16" value="16">16</option>
								<option title="17" value="17">17</option>
								<option title="18" value="18">18</option>
								<option title="19" value="19">19</option>
								<option title="20" value="20">20</option>
								<option title="21" value="21">21</option>
								<option title="22" value="22">22</option>
								<option title="23" value="23">23</option>
								<option title="24" value="24">24</option>
								<option title="25" value="25">25</option>
								<option title="26" value="26">26</option>
								<option title="27" value="27">27</option>
								<option title="28" value="28">28</option>
								<option title="29" value="29">29</option>
								<option title="30" value="30">30</option>
								<option title="31" value="31">31</option>
								<option title="32" value="32">32</option>
								<option title="33" value="33">33</option>
								<option title="34" value="34">34</option>
								<option title="35" value="35">35</option>
								<option title="36" value="36">36</option>
								<option title="37" value="37">37</option>
								<option title="38" value="38">38</option>
								<option title="39" value="39">39</option>
								<option title="40" value="40">40</option>
								<option title="41" value="41">41</option>
								<option title="42" value="42">42</option>
								<option title="43" value="43">43</option>
								<option title="44" value="44">44</option>
								<option title="45" value="45">45</option>
								<option title="46" value="46">46</option>
								<option title="47" value="47">47</option>
								<option title="48" value="48">48</option>
								<option title="49" value="49">49</option>
								<option title="50" value="50">50</option>
								<option title="51" value="51">51</option>
								<option title="52" value="52">52</option>
								<option title="53" value="53">53</option>
								<option title="54" value="54">54</option>
								<option title="55" value="55">55</option>
								<option title="56" value="56">56</option>
								<option title="57" value="57">57</option>
								<option title="58" value="58">58</option>
								<option title="59" value="59">59</option>
							</select>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>지원대상기업</th>
						<td>
							<input type="text" class="inputText width100p" name="supTrget" id="supTrget" value="<c:out value='${bsnspblancVO.supTrget}'/>">
						</td>
						<th>접수처</th>
						<td>
							<input type="text" class="inputText width100p" name="infofc" id="infofc" value="<c:out value='${bsnspblancVO.infofc}'/>">
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>사업진행코멘트
			</h3>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col class="width150">
					<col  >
					<col class="width150">
				</colgroup>
				<thead>
					<tr>
						<th>년</th>
						<th>월</th>
						<th>내용</th>
						<th>추가</th>
					</tr>
				</thead>
				<tbody id="bsnsComment">
					<c:if test="${empty bsnsProgessCmt }">
						<tr>
							<td align="center" >
								<select name="tbBsnsProgressCmtVOList[0].year">
									<c:forEach begin="${ sysYear-5}" end="${sysYear+10 }" varStatus="status">
										<option value="<c:out value='${status.index}'/>"  <c:if test='${result.year eq status.index }'>selected="selected"</c:if>> <c:out value='${status.index}'/></option>
									</c:forEach>
								</select>년																	
							</td>
							<td align="center" > 
								<select name="tbBsnsProgressCmtVOList[0].month">
									<c:forEach begin="1" end="12" varStatus="status">
										<option value="${status.index }" <c:if test='${result.month eq status.index }'>selected="selected"</c:if>><c:out value='${status.index}'/></option>
									</c:forEach>												
								</select>월		
							</td>
							<td align="center" >
								<textarea rows="" cols="" name="tbBsnsProgressCmtVOList[0].comment" class="width800" ><c:out value='${result.comment }'/></textarea>
							</td>
							<td align="center">
								<input type="button" value="추가" class="btn" onclick="javascript:fn_addLine()">
							</td>
						</tr>
					</c:if>
					<c:forEach var="result" items="${bsnsProgessCmt }" varStatus="status2">
						<c:choose>
							<c:when test="${status2.first }">								
								<tr>
									<td align="center" >
										<select name="tbBsnsProgressCmtVOList[0].year">
											<c:forEach begin="${ sysYear-5}" end="${sysYear+10 }" varStatus="status">
												<option value="<c:out value='${status.index}'/>"  <c:if test='${result.year eq status.index }'>selected="selected"</c:if>> <c:out value='${status.index}'/></option>
											</c:forEach>
										</select>년																	
									</td>
									<td align="center" > 
										<select name="tbBsnsProgressCmtVOList[0].month">
											<c:forEach begin="1" end="12" varStatus="status">
												<option value="${status.index }" <c:if test='${result.month eq status.index }'>selected="selected"</c:if>><c:out value='${status.index}'/></option>
											</c:forEach>												
										</select>월		
									</td>
									<td align="center" >
										<textarea rows="" cols="" name="tbBsnsProgressCmtVOList[0].comment" class="width800" ><c:out value='${result.comment }'/></textarea>
									</td>
									<td align="center">
										<input type="button" value="추가" class="btn" onclick="javascript:fn_addLine()">
									</td>
								</tr>
							</c:when>
							<c:otherwise>
								<tr>
								<td align="center" >
									<select name="tbBsnsProgressCmtVOList[${status2.index }].year">
										<c:forEach begin="${ sysYear-5}" end="${sysYear+10 }" varStatus="status">
											<option value="<c:out value='${status.index}'/>"  <c:if test='${result.year eq status.index }'>selected="selected"</c:if>> <c:out value='${status.index}'/></option>
										</c:forEach>
									</select>년																	
								</td>
								<td align="center" > 
									<select name="tbBsnsProgressCmtVOList[${status2.index }].month">
										<c:forEach begin="1" end="12" varStatus="status">
											<option value="${status.index }" <c:if test='${result.month eq status.index }'>selected="selected"</c:if>><c:out value='${status.index}'/></option>
										</c:forEach>	
									</select>월		
								</td>
								<td align="center" >
									<textarea rows="" cols="" name="tbBsnsProgressCmtVOList[${status2.index }].comment" class="width800" ><c:out value='${result.comment }'/></textarea>
								</td>
								<td align="center">
									<input type='button' value='삭제' class='btn' onclick='javascript:deleteLine(this)'>
								</td>
							</tr>
							</c:otherwise>
						</c:choose>
						
					</c:forEach>					
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>공고내용
			</h3>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>내용</th>
						<td>
							<textarea class="textArea width100p height300" name="pblancCn" id="ckeditor"><c:out value="${bsnspblancVO.pblancCn}" /></textarea>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="tablewrite" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${bsnspblancVO.atchFileId}" />
					</c:import>
					<tr>
						<th>첨부파일</th>
						<td>
							<div class="inline">
								<input name="" class="inputFile width300 atchFile" type="file">
								<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
<!-- 		<div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_suprealm_Modify();">다음</button>
			</div>
		</div> -->
	</div>
</form>
<!-- 컨텐츠영역 //-->
<script>
	$(function() {

		CKEDITOR.replace('ckeditor', {//해당 이름으로 된 textarea에 에디터를 적용
			width : '100%',
			height : '400px',
			filebrowserImageUploadUrl : '${pageContext.request.contextPath}/ckeditor/ckeditorImageUpload.do' //여기 경로로 파일을 전달하여 업로드 시킨다.
		});

		CKEDITOR.on('dialogDefinition', function(ev) {
			var dialogName = ev.data.name;
			var dialogDefinition = ev.data.definition;

			switch (dialogName) {
			case 'image': //Image Properties dialog
				//dialogDefinition.removeContents('info');
				dialogDefinition.removeContents('Link');
				dialogDefinition.removeContents('advanced');
				break;
			}
		});

	});
</script>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
