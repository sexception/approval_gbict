<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>"></script>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/sugar-custom.js'/>"></script>

<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiList.do'/>"
		document.subForm.submit();
	}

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

	fn_egov_go_insert = function() {

		if ($("#dtiName").val() == "") {
			alert("수요조사명을 입력해주세요.");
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

		if ($("#closingDay").val() == "") {
			alert("신청 마감일을 넣어주세요.");
			return false;
		}

		evlDateFormat();

		if ($("#cmptInputSdate").val() >= $("#cmptInputEdate").val()) {
			alert("평가 시작일이 평가 종료일보다 클 수 없습니다.");
			return;
		}

		$("#bsnsSdate").val($("#bsnsSdate").val().replace(/-/gi, ""));
		$("#bsnsEdate").val($("#bsnsEdate").val().replace(/-/gi, ""));

		reNameAtchFile();

		$("#subForm").attr("action", "<c:url value='/pohangTP/TbDti/tbDtiInsert.do'/>");
		$("#subForm").submit();
	}

	function evlDateFormat() {
		var cmptInputSdate = new Date(($("#cmptInputSday").val() + " " + $("#cmptInputShour").val() + ":" + $("#cmptInputSminute").val() + ":00").replace(/-/g, '/'));
		var cmptInputEdate = new Date(($("#cmptInputEday").val() + " " + $("#cmptInputEhour").val() + ":" + $("#cmptInputEminute").val() + ":00").replace(/-/g, '/'));
		var closingDate = new Date(($("#closingDay").val() + " " + $("#closingHour").val() + ":" + $("#closingMinute").val() + ":00").replace(/-/g, '/'));

		var sdateTimeFormatted = Sugar.Date.format(cmptInputSdate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');
		var edateTimeFormatted = Sugar.Date.format(cmptInputEdate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');
		var closingTimeFormatted = Sugar.Date.format(closingDate, '{yyyy}-{MM}-{dd} {HH}:{mm}:{ss}');

		//console.log(sdateTimeFormatted + "\n" + edateTimeFormatted);

		$("#cmptInputSdate").val(sdateTimeFormatted);
		$("#cmptInputEdate").val(edateTimeFormatted);
		$("#closingDate").val(closingTimeFormatted);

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

<!-- 컨텐츠영역 -->
<form name="subForm" id="subForm" method="post" enctype="multipart/form-data">
	<input type="hidden" name="dtiSeq" id="dtiSeq" value="${searchVO.dtiSeq }" />
	<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbDti/dtiWrite.do'/>" />
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>수요조사 등록</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn"
					onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn"
					onClick="javascript:fn_egov_go_insert();">저장</button>
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<div class="writepagetxt fr">
				<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
			</div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>공고내용
			</h3>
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
						<th>상태</th>
						<td colspan="3">
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<label> 
									<input type="radio" name="dtiStatusCd" id="dtiStatusCd" value="${comCodeList.code}" <c:if test="${searchVO.dtiStatusCd eq comCodeList.code}">checked</c:if>>
									<c:out value="${comCodeList.codeNm}" />
								</label>
							</c:forEach>
							<script>
							if("<c:out value='${searchVO.dtiSeq}'/>" == ""){
								$("input:radio[name='dtiStatusCd']:radio[value='BS001']").attr("checked",true);							
							}else{
								document.subForm.dtiStatusCd.value = "${searchVO.dtiStatusCd }";
							}
							</script>
						</td>
					</tr>
					<tr>
						<th>
							수요조사명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="dtiName" id="dtiName" value="${searchVO.dtiName}">
						</td>
					</tr>
					<tr>
						<th>
							전산입력기간 <i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="hidden" name="cmptInputSdate" id="cmptInputSdate">
							<input type="text" class="inputText datepic" readonly style="width: calc(50% - 180px);" name="cmptInputSday" id="cmptInputSday"">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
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
							</select>
							&nbsp;시&nbsp;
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
								if ("${searchVO.dtiSeq}" != '')
									var cmptInputSdate = "${searchVO.cmptInputSdate}";
								$("#cmptInputSday").val(cmptInputSdate.substring(0, 10));
								$("#cmptInputShour").val(cmptInputSdate.substring(11, 13));
								$("#cmptInputSminute").val(cmptInputSdate.substring(14, 16));
							</script>
							&nbsp;분 &nbsp;~&nbsp;
							<input type="hidden" class="inputText" style="width: calc(50% - 180px);" name="cmptInputEdate" id="cmptInputEdate">
							<input type="text" class="inputText datepic2" style="width: calc(50% - 180px);" name="cmptInputEday" id="cmptInputEday" readonly="readonly">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i>
							</a>
							<select class="selectText width50" name="cmptInputEhour" id="cmptInputEhour">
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
								if ("${searchVO.dtiSeq}" != '')
									var cmptInputEdate = "${searchVO.cmptInputEdate}";
								$("#cmptInputEday").val(cmptInputEdate.substring(0, 10));
								$("#cmptInputEhour").val(cmptInputEdate.substring(11, 13));
								$("#cmptInputEminute").val(cmptInputEdate.substring(14, 16));
							</script>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>사업기간</th>
						<td>
							<input type="text" class="inputText datepic3" style="width: calc(50% - 30px);" name="bsnsSdate" id="bsnsSdate" readonly="readonly" value="${searchVO.bsnsSdate}">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic3').datepicker('show');"></i></a> ~
							<input type="text" class="inputText datepic4" style="width: calc(50% - 30px);" name="bsnsEdate" id="bsnsEdate" readonly="readonly" value="${searchVO.bsnsEdate}">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic4').datepicker('show');"></i></a>
						</td>
						<th>
							신청 마감<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<input type="hidden" name="closingDate" id="closingDate">
							<input type="text" class="inputText datepic5" style="width: calc(100% - 170px);" name="closingDay" id="closingDay" readonly="readonly">
							<a href="#"> <i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic5').datepicker('show');"></i></a>
							<select class="selectText width50" name="closingHour" id="closingHour">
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
								if ("${searchVO.dtiSeq}" != '')
									var closingDate = "${searchVO.closingDate}";
								$("#closingDay").val(closingDate.substring(0, 10));
								$("#closingHour").val(closingDate.substring(11, 13));
								$("#closingMinute").val(closingDate.substring(14, 16));
							</script>
							&nbsp;분
						</td>
					</tr>
					<tr>
						<th>지원기업</th>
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
							<textarea class="textArea width100p height300" name="dtiCn" id="ckeditor"></textarea>
							<script>
								if ("${searchVO.dtiSeq}" != '')
									$("#ckeditor").val("${searchVO.dtiCn }")
							</script>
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
					<tr>
						<th>첨부파일</th>
						<td>
							<div class="inline">
								<input type="file" class="inputFile width300 atchFile" name="file_1" id="egovComFileUploader" title="첨부파일입력" />
								<button type="button" class="btn fileplus" onclick="addAtchFile();">추가</button>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		<div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">저장</button>
			</div>
		</div>
	</div>
</form>
<!-- 컨텐츠영역 //-->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
