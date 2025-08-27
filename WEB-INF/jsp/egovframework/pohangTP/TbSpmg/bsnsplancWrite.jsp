<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysYear"><fmt:formatDate value="${now}" pattern="yyyy" /></c:set> 
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>"></script>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/sugar-custom.js'/>"></script>

<%
 /*
* 날짜 : 20160810
* 작성자 : 채종욱
* 목적 : 지원사업관리 등록 및 수정 부분
* 변경내용 : 디자인 작성
* 
* 날짜 : 20160812
* 작성자 : 채종욱
* 변경내용 : 자바스크립트 복사 및 붙여넣기
* 
* 날짜 : 20160815
* 작성자 : 채종욱
* 변경내용 : 
*	1. DB의 모집시작일, 모직종료일, 신청마감일이 Datetime 으로 되어 있으므로 형식에 맞게 작업
*    - 날짜, 시간, 분의 부분을 분리 변수명은 ~day, ~hour,~minute
*    - 저장을 할 때 임시 변수에 날짜 형태로 함친 후 date 형태로 변환
*    - getTimeStamp 함수를 이용해 yyyy-MM-dd HH:mm:ss 형태로 변경 후 ~date 함수에 넣어줌
*   2. getTimeStamp 함수 추가 : yyyy-MM-dd HH:mm:ss
*   3. leadingZeros 함수 추가
*    - 월, 일, 시간, 문, 초의 형태를 두자리로 변경
*    - 예) 1 -> 01 형태로 변경 
*
* 날짜 : 20160831
* 작성자 : 채종욱
* 변경내용 : 첨부 파일 업로드 추가
*/		
%>

<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Modify() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancModify.do'/>"
		document.subForm.submit();
	}	

	function fn_egov_go_Delete() {
		if(confirm("해당 공고정보를 삭제 하시겠습니까?") == true){
		
			document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancDelete.do'/>"
			document.subForm.submit();			
		}else{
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
	
	<%
	/*
	* 파일 업로드에 관여하는 부분 시작
	*/
	%>
	/* 첨부 파일 관련 설정 부분 시작 */
	function makeFileAttachment() {
		<c:if test="${bdMstr.fileAtchPosblAt == 'Y'}">
		var maxFileNum = document.board.posblAtchFileNumber.value;
		if (maxFileNum == null || maxFileNum == "") {
			maxFileNum = 3;
		}
		var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), maxFileNum);
		multi_selector.addElement(document.getElementById('egovComFileUploader'));
		</c:if>
	}
	
	<%
	/*
	* 파일 업로드에 관여하는 부분 끝
	*/
	%>	
	
	function fn_egov_go_Popup() {
		var retVal;
		var url = "<c:url value='/pohangTP/TbSpmg/popupTaskRequestList.do' />";
		var varParam = new Object();		
		var openParam = "scrollbars:auto;menubar:no;dialogWidth: 850px; dialogHeight: 780px; toolbar:no;location:no;status:no; resizable: 0, scroll: 1, center: 1";
		retVal = window.showModalDialog(url, varParam, openParam);
		
		if(retVal)
		{
			var tmp = retVal.split("|");
			document.subForm.taskReqstSeq.value = tmp[0];
			document.subForm.taskReqstName.value = tmp[1];
		}
	}
	
	function getTimeStamp( d ) {
		  
		  var s =
		    leadingZeros(d.getFullYear(), 4) + '-' +
		    leadingZeros(d.getMonth() + 1, 2) + '-' +
		    leadingZeros(d.getDate(), 2) + ' ' +

		    leadingZeros(d.getHours(), 2) + ':' +
		    leadingZeros(d.getMinutes(), 2) + ':' +
		    leadingZeros(d.getSeconds(), 2);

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
	
	<%
	/*
	* 에디터 관련 부분 시작
	*/
	%>
	$(function(){
        
        CKEDITOR.replace( 'ckeditor', {//해당 이름으로 된 textarea에 에디터를 적용
            width:'100%',
            height:'400px',
            filebrowserImageUploadUrl: '${pageContext.request.contextPath}/ckeditor/ckeditorImageUpload.do' //여기 경로로 파일을 전달하여 업로드 시킨다.
        });
         
         
        CKEDITOR.on('dialogDefinition', function( ev ){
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
	
	<%
	/*
	* 에디터 관련 부분 끝
	*/
	%>
	
	$(document).ready(function() {
		
		// 20160901 채종욱 사업상태는 작성중(비공개)로 설정
		$("input:radio[name='bsnsStatusCd']:radio[value='BS001']").attr("checked",true);
		
		$.date = function(dateObject) {
		    var d = new Date(dateObject);
		    var day = d.getDate();
		    var month = d.getMonth() + 1;
		    var year = d.getFullYear();
		    if (day < 10) {
		        day = "0" + day;
		    }
		    if (month < 10) {
		        month = "0" + month;
		    }
		    var date = day + "-" + month + "-" + year;

		    return date;
		};		
    	
		fn_egov_go_suprealm_Write = function() {
    		<%
    		// 20160815 채종욱 다음을 누르면 저장이 되도록 임시 변경
    		//document.subForm.action = "<c:url value='/pohangTp/TbSpmg/suprealmWrite.do'/>"
    		%>    		
    		fn_egov_go_insert();
    		//document.subForm.submit();
    	}
    	
		fn_egov_go_insert = function() {
    		
    		if ( $("#taskReqstSeq").val() == "" ) {
    			alert("연구과제명을 선택해 주세요.");
    			return false;
    		}
    		
    		if ( $("#bsnsName").val() == "" ) {
    			alert("지원사업명 입력해 주세요.");
    			return false;
    		}
    		
    		if ( $("#cmptInputSday").val() == "" ) {
    			alert("전산 입력기간 시작일을 넣어주세요.");
    			return false;    			
    		}
    		
    		if ( $("#cmptInputEday").val() == "" ) {
    			alert("전산 입력기간 종료일을 넣어주세요.");
    			return false;    			
    		} 
    		
//     		if ( $("#closingDay").val() == "" ) {
//     			alert("신청 마감일을 넣어주세요.");
//     			return false;    			
//     		} 
    		
    		evlDateFormat();
    		
    		<%
    		/*
    		* 날짜 : 20160815
    		* 작성자 : 채종욱
    		* 목적 : 1. 날짜 + 시간  + 분  + 초 형태를 만들어 Date 타입으로 변경
    		*      2. yyyy-MM-dd HH:mm:ss 형태로 변경  
    		*/
    		%>
    	/*	var cmptInputSdate = new Date( $("#cmptInputSday").val() + " " +  $("#cmptInputShour").val() +":" + $("#cmptInputSminute").val() + ":00" );
    		var cmptInputEdate = new Date( $("#cmptInputEday").val() + " " +  $("#cmptInputEhour").val() +":" + $("#cmptInputEminute").val() + ":00" );   		
    		var closingDate = new Date( $("#closingDay").val() + " " +  $("#closingHour").val() +":" + $("#closingMinute").val() + ":00" );    		
    		
    		$("#cmptInputSdate").val( getTimeStamp(cmptInputSdate) );
    		$("#cmptInputEdate").val( getTimeStamp(cmptInputEdate) );
    		$("#closingDate").val( getTimeStamp(closingDate) );    		
    	*/	
    	
    		if($("#cmptInputSdate").val() >= $("#cmptInputEdate").val()){
    			alert("평가 시작일이 평가 종료일보다 클 수 없습니다.");
    			return;
    		}
    		
    		$("#bsnsSdate").val( $("#bsnsSdate").val().replace(/-/gi, "") );
			$("#bsnsEdate").val( $("#bsnsEdate").val().replace(/-/gi, "") );
			<%
    		/*
    		* 날짜 : 20160831
    		* 작성자 : 채종욱
    		* 목적 : 파일 업로드를 위해 필요한 함수이기에 추가
    		*        
    		*/
    		%> 
			reNameAtchFile();
			
    		$("#subForm").attr("action", "<c:url value='/pohangTp/TbSpmg/bsnsplancInsert.do'/>");
    		$("#subForm").submit();
    	}  
	
	});
	
	function evlDateFormat(){
		var cmptInputSdate = new Date(( $("#cmptInputSday").val() + " " +  $("#cmptInputShour").val() +":" + $("#cmptInputSminute").val() + ":00" ).replace(/-/g, '/'));
		var sdateTimeFormatted = Sugar.Date.format(cmptInputSdate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');
		$("#cmptInputSdate").val(sdateTimeFormatted);		
		
		var cmptInputEdate = new Date(( $("#cmptInputEday").val() + " " +  $("#cmptInputEhour").val() +":" + $("#cmptInputEminute").val() + ":00" ).replace(/-/g, '/'));   		
		var edateTimeFormatted = Sugar.Date.format(cmptInputEdate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');
		$("#cmptInputEdate").val(edateTimeFormatted);
		//console.log(sdateTimeFormatted + "\n" + edateTimeFormatted);
    		
		if($("#closingDay").val() != "")
		{
			var closingDate = new Date(( $("#closingDay").val() + " " +  $("#closingHour").val() +":" + $("#closingMinute").val() + ":00" ).replace(/-/g, '/'));
			var closingTimeFormatted = Sugar.Date.format(closingDate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');
			$("#closingDate").val(closingTimeFormatted);
		}else{
			$("#closingDate").val(edateTimeFormatted);
		}
		
	}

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
<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${searchVO.bsnsPblanc }"/>
<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbSpmg/bsnsplancWrite.do'/>" />
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지원사업 등록</h2>
			<div class="rbtn"></div>
		</div>

		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn"
					onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn"
					onClick="javascript:fn_egov_go_suprealm_Write();">다음</button>
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<div class="writepagetxt fr">
				<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
			</div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>지원사업정보
			</h3>
			<!-- 문서검색 팝업 (선택값 전송) -->
			<input type="hidden" name="tt" />
			<input type="hidden" name="tt1" />
			<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
			<!-- //문서검색 팝업 (선택값 전송) -->			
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
								<input type="text" class="inputText popuptext disabled"	style="width: calc(100% - 50px)" name="taskReqstName" id="taskReqstName" readonly/>
								<input type="hidden" name="taskReqstSeq" id="taskReqstSeq" value="${searchVO.taskReqstSeq}"/>
								<button type="button" class="btn popuplink" onclick="fn_egov_go_Popup()">검색</button>
							</div>
							<script>
							if("${searchVO.bsnsPblanc}" != ''){

								var taskReqstSeq = "${searchVO.taskReqstSeq}";
							$.ajax({
								url : "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstInfo.do'/>",
								data : {"taskReqstSeq" : taskReqstSeq},
								dataType : 'json',
								type : 'POST',
								contentType : "application/x-www-form-urlencoded; charset=UTF-8",
								success : function(data) {
									$("#taskReqstName").val(data.taskName);
									console.log(data.taskName);
								}
							});
							}
							
							</script>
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
									<option value="${i}" <c:if test="${sysYear eq i}">selected</c:if>>${i}</option>
								</c:forEach>
							</select> &nbsp;년도
							<script>if("${searchVO.bsnsPblanc}" != '') $("#bsnsNum").val("${searchVO.bsnsNum}")</script>
						</td>
						<th>사업상태</th>
						<td>
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<label>
									<input type="radio" name="bsnsStatusCd" id="bsnsStatusCd" value="${comCodeList.code}"><c:out value="${comCodeList.codeNm}"/>
								</label>								
							</c:forEach>
							<script>document.subForm.bsnsStatusCd.valu ="${searchVO.bsnsStatusCd }";</script>
						</td>
					</tr>
					<tr>
						<th>
							지원사업명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="bsnsName" id="bsnsName" value="${searchVO.bsnsName}">
						</td>
					</tr>
					<tr>
						<th>
							전산입력기간 <i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">							
							<input type="hidden" name="cmptInputSdate" id="cmptInputSdate">							
							<input type="text" class="inputText datepic" readonly style="width: calc(50% - 180px);" name="cmptInputSday" id="cmptInputSday"">
							<a href="#">
								<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
							</a> 
							<select class="selectText width50" name="cmptInputShour" id="cmptInputShour">
								<option>00</option>
								<option selected>09</option>
								<option>10</option>
								<option>11</option>
								<option>12</option>
								<option>13</option>
								<option>14</option>
								<option>15</option>
								<option>16</option>
								<option>17</option>
								<option>18</option>
								<option>19</option>
								<option>20</option>
								<option>21</option>
								<option>22</option>
								<option>23</option>
							</select> &nbsp;시&nbsp; 
							<select class="selectText width50" name="cmptInputSminute" id="cmptInputSminute">
								<option title="00" value="00" selected>00</option>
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
							<script>
							if("${searchVO.bsnsPblanc}" != '')
							var cmptInputSdate ="${searchVO.cmptInputSdate}";
							$("#cmptInputSday").val(cmptInputSdate.substring(0,10));
							$("#cmptInputShour").val(cmptInputSdate.substring(11,13));
							$("#cmptInputSminute").val(cmptInputSdate.substring(14,16));
							</script>
							&nbsp;분 &nbsp;~&nbsp;							
							<input type="hidden" class="inputText" style="width: calc(50% - 180px);" name="cmptInputEdate" id="cmptInputEdate">
							<input type="text" class="inputText datepic2" style="width: calc(50% - 180px);" name="cmptInputEday" id="cmptInputEday" readonly="readonly"> 
							<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
							</a> 
							<select	class="selectText width50" name="cmptInputEhour" id="cmptInputEhour">
								<option>00</option>
								<option>09</option>
								<option>10</option>
								<option>11</option>
								<option>12</option>
								<option>13</option>
								<option>14</option>
								<option>15</option>
								<option>16</option>
								<option>17</option>
								<option selected>18</option>
								<option>19</option>
								<option>20</option>
								<option>21</option>
								<option>22</option>
								<option>23</option>
							</select> 
							&nbsp;시&nbsp; 
							<select class="selectText width50" name="cmptInputEminute" id="cmptInputEminute">
								<option title="00" value="00" selected>00</option>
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
							<script>
							if("${searchVO.bsnsPblanc}" != '')
							var cmptInputEdate ="${searchVO.cmptInputEdate}";
							$("#cmptInputEday").val(cmptInputEdate.substring(0,10));
							$("#cmptInputEhour").val(cmptInputEdate.substring(11,13));
							$("#cmptInputEminute").val(cmptInputEdate.substring(14,16));
							</script>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>사업기간</th>
						<td>
							<input type="text" class="inputText datepic3" style="width: calc(50% - 30px);" name="bsnsSdate" id="bsnsSdate" readonly="readonly" value="${searchVO.bsnsSdate}"> 
							<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic3').datepicker('show');"></i></a> ~ 
							<input type="text" class="inputText datepic4" style="width: calc(50% - 30px);" name="bsnsEdate" id="bsnsEdate" readonly="readonly" value="${searchVO.bsnsEdate}">
							<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic4').datepicker('show');"></i></a>
						</td>
						<th>신청 마감<!-- <i class="fa fa-check" aria-hidden="true"> --></i></th>
						<td>
							<input type="hidden" name="closingDate" id="closingDate">	
							<input type="text" class="inputText datepic5" style="width: calc(100% - 170px);" name="closingDay" id="closingDay" readonly="readonly"> 
							<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic5').datepicker('show');"></i></a> 
							<select	class="selectText width50" name="closingHour" id="closingHour">
								<option>00</option>
								<option>09</option>
								<option>10</option>
								<option>11</option>
								<option>12</option>
								<option>13</option>
								<option>14</option>
								<option>15</option>
								<option>16</option>
								<option>17</option>
								<option>18</option>
								<option>19</option>
								<option>20</option>
								<option>21</option>
								<option>22</option>
								<option>23</option>
							</select>
							&nbsp;시&nbsp; 
							<select class="selectText width50" name="closingMinute" id="closingMinute">
								<option title="00" value="00" selected>00</option>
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
							<script>
							if("${searchVO.bsnsPblanc}" != '')
							var closingDate ="${searchVO.closingDate}";
							$("#closingDay").val(closingDate.substring(0,10));
							$("#closingHour").val(closingDate.substring(11,13));
							$("#closingMinute").val(closingDate.substring(14,16));
							</script>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>지원대상기업</th>
						<td>
							<input type="text" class="inputText width100p" name="supTrget" id="supTrget" value="${searchVO.supTrget }">
						</td>
						<th>접수처</th>
						<td>
							<input type="text" class="inputText width100p" name="infofc" id="infofc" value="${searchVO.infofc }">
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
					<tr>
						<td align="center">
							<select name="tbBsnsProgressCmtVOList[0].year">
									<c:forEach begin="${ sysYear-5}" end="${sysYear+10 }" varStatus="status">
										<option value="<c:out value='${status.index}'/>"  <c:if test='${result.year eq status.index }'>selected="selected"</c:if>> <c:out value='${status.index}'/></option>
									</c:forEach>
							</select>년																	
						</td>
						<td align="center"> 
							<select name="tbBsnsProgressCmtVOList[0].month">
								<c:forEach begin="1" end="12" varStatus="status">
										<option value="${status.index }" <c:if test='${result.month eq status.index }'>selected="selected"</c:if>><c:out value='${status.index}'/></option>
									</c:forEach>	
							</select>월		
						</td>
						<td align="center">
							<textarea rows="" cols="" name="tbBsnsProgressCmtVOList[0].comment" class="width800"></textarea>
						</td>
						<td align="center">
							<input type="button" value="추가" class="btn" onclick="javascript:fn_addLine()">
						</td>
					</tr>					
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
						<td><textarea class="textArea width100p height300" name="pblancCn" id="ckeditor"></textarea></td>
						<script>if("${searchVO.bsnsPblanc}" != '')$("#ckeditor").val("${searchVO.pblancCn }")</script>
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
					<tr>
						<th>첨부파일</th>
						<td>
							<div class="inline">								
								<input type="file" class="inputFile width300 atchFile" name="file_1" id="egovComFileUploader" title="첨부파일입력" />								
								<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
		</div>		
		<!-- <div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_suprealm_Write();">다음</button>
			</div>
		</div> -->
	</div>
</form>
<!-- 컨텐츠영역 //-->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
