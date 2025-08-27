<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialog.js'/>" ></script>
<script type="text/javascript">
	//리스트 페이지로 이동
	function fn_egov_go_prev() {
		if(document.subForm.taskReqstSeq.value == "")
		{
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>";
		}else{
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		}
		document.subForm.submit();
	}

	//게시물 저장
	function fn_bsnsWrite() {
		if($("input[name='pblancSeq']").val() == "")
		{
			alert("공고명을 선택해 주세요.");
			$("input[name='pblancSeq']").focus();
			return;
		}
		if($("input[name='taskNameKo']").val() == "")
		{
			alert("과제명의 국문을 입력해 주세요.");
			$("input[name='taskNameKo']").focus();
			return;
		}
		if($("input[name='taskNameEn']").val() == "")
		{
			alert("과제명의 영문을 입력해 주세요.");
			$("input[name='taskNameEn']").focus();
			return;
		}
		if($("input[name='bsnsSdate']").val() == "")
		{
			alert("당해연도 사업기간 시작일을 입력해 주세요.");
			$("input[name='bsnsSdate']").focus();
			return;
		}else{
			if($("input[name='bsnsSdate']").val().replace(/-/g, "").length != 8)
			{
				alert("당해연도 사업기간 시작일 날짜 형식이 정확하지 않습니다.");
				$("input[name='bsnsSdate']").focus();
				return;
			}
		}
		if($("input[name='bsnsEdate']").val() == "")
		{
			alert("당해연도 사업기간 마지막일을 입력해 주세요.");
			$("input[name='bsnsEdate']").focus();
			return;
		}else{
			if($("input[name='bsnsEdate']").val().replace(/-/g, "").length != 8)
			{
				alert("당해연도 사업기간 마지막일 날짜 형식이 정확하지 않습니다.");
				$("input[name='bsnsEdate']").focus();
				return;
			}
		}
		if($("select[name='progrsSttus']").val() == "PS008" && $("input[name='reason']").val() == "") 
		{
			alert("과제진행상태가 중단일 경우 사유를 입력해야 합니다.");
			$("input[name='reason']").focus();
			return;
		}
		if($("input[name='taskRqstdt']").val() != "")
		{
			if($("input[name='taskRqstdt']").val().replace(/-/g, "").length != 8)
			{
				alert("과제신청일 날짜 형식이 정확하지 않습니다.");
				$("input[name='taskRqstdt']").focus();
				return;
			}
		}
		if($("input[name='coreKwrdKo']").val() == "")
		{
			alert("핵심키워드의 국문을 입력해 주세요.");
			$("input[name='coreKwrdKo']").focus();
			return;
		}
		if($("input[name='coreKwrdEn']").val() == "")
		{
			alert("핵심키워드의 영문을 입력해 주세요.");
			$("input[name='coreKwrdEn']").focus();
			return;
		}
		if($("select[name='progrsSttus']").val() == null ){
			$("select[name='progrsSttus']").val('PS001');
		}
		
		reNametbSdrsRelgOagForm();
		reNameAtchFile();
		document.subForm.bsnsSdate.value = document.subForm.bsnsSdate.value.replace(/-/g, "");
		document.subForm.bsnsEdate.value = document.subForm.bsnsEdate.value.replace(/-/g, "");
		document.subForm.taskRqstdt.value = document.subForm.taskRqstdt.value.replace(/-/g, "");
		
		if(document.subForm.taskReqstSeq.value == "")
		{
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstInsert.do'/>"
		}else{		
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModify.do'/>"	
		}
		$('#memo').val($('#memo').val().replace(/\n/g, "<br>"));
		document.subForm.submit();
	}
	function reNametbSdrsRelgOagForm()
	{
		for(i=0; i < $(".relgoagInsttNm").length; i++)
		{
			$(".relgoagInsttNm:eq("+i+")").attr("name", "TbSdrsRelgOagList["+i+"].insttNm");
			$(".relgoagrSpnberNm:eq("+i+")").attr("name", "TbSdrsRelgOagList["+i+"].rspnberNm");
			$(".relgoagCttpc:eq("+i+")").attr("name", "TbSdrsRelgOagList["+i+"].cttpc");
			$(".relgoagRm:eq("+i+")").attr("name", "TbSdrsRelgOagList["+i+"].rm");
		}
	}
	function addSdrsRelgoag()
	{
		var template  = "<tr>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p relgoagInsttNm\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p relgoagrSpnberNm\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p relgoagCttpc\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p relgoagRm\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<button type=\"button\" onclick=\"deletetSdrsRelgoag(this)\" class=\"btn\">삭제</button>";
			template += "	</td>";
			template += "</tr>";
			
		$("#tbSdrsRelgoag tbody").append(template);
	}
	
	function deletetSdrsRelgoag(obj)
	{
		$(obj).parent().parent().remove();
	}
	
	function deleteRelgOag(taskReqstSeq, relgoagSeq)
	{
		if(confirm("삭제 하시겠습니까?"))
		{
			document.subForm.taskReqstSeq.value = taskReqstSeq;
			document.subForm.relgoagSeq.value = relgoagSeq;
			document.subForm.action="<c:url value='/pohangTP/TbSdrs/taskReqst/RelgOagDelete.do'/>";
			document.subForm.submit();	
		}
	}
	
	
	function goTaskReqstWriteBsns(taskReqstSeq)
	{
		if(taskReqstSeq == "")
		{
			alert("[과제 정보]를 먼저 등록해 주세요.");
		}else{
			document.subForm.taskReqstSeq.value = taskReqstSeq;
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do'/>";
			document.subForm.submit();
		}
	}
	function fnPblancPopup() {
		var retVal;
		var url = "<c:url value='/pohangTP/TbSdrs/popupPblancList.do' />";
		var varParam = new Object();
		var openParam = "scrollbars:auto;menubar:no;dialogWidth: 850px; dialogHeight: 780px; toolbar:no;location:no;status:no; resizable: 0, scroll: 1, center: 1";
		retVal = window.showModalDialog(url, varParam, openParam);
		
		if(retVal)
		{
			var tmp = retVal.split("|");
			document.subForm.pblancSeq.value = tmp[0];
			document.subForm.pblancName.value = tmp[1];
		}
	}
	function showModalDialogCallback(retVal) {
		if (retVal) {
			var tmp = retVal.split("|");
			document.subForm.pblancSeq.value = tmp[0];
			document.subForm.pblancName.value = tmp[1];
		}
	}
	
	function relgoagrFirstDel()
	{
		$(".relgoagInsttNm:eq(0)").val("");
		$(".relgoagrSpnberNm:eq(0)").val("");
		$(".relgoagCttpc:eq(0)").val("");
		$(".relgoagRm:eq(0)").val("");
	}
	
	$(function(){
		$(".datepic, .datepic2, .datepic3").datepicker({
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
</script>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 정보
			<c:choose>
					<c:when test="${tbSdrsTaskReqstInfo.taskReqstSeq == null}">등록</c:when>
					<c:otherwise>수정</c:otherwise>
				</c:choose>
		</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_prev();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_bsnsWrite();">
				<c:choose>
					<c:when test="${tbSdrsTaskReqstInfo.taskReqstSeq == null}">다음</c:when>
					<c:otherwise>저장</c:otherwise>
				</c:choose>
			</button>
		</div>
	</div>
	
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<li class="actived"><a href="#">과제 정보</a></li>
			<li><a href="#" onclick="goTaskReqstWriteBsns('${tbSdrsTaskReqstInfo.taskReqstSeq}')">사업계획서</a></li>
		</ul>		
		<div class="tabmenuline"></div>
		
		<form name="subForm" method="post" enctype="multipart/form-data">
		<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do'/>" />
		<input type="hidden" name="taskReqstSeq" value="${tbSdrsTaskReqstInfo.taskReqstSeq}">
		<input type="hidden" name="relgoagSeq">
		<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
		<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
		
		<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
		<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
		<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}" />
		<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
		<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
		
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>공고정보
		</h3>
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
						공고명<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<div class="inline">
							<input type="text" name="pblancName" class="inputText popuptext disabled" style="width: calc(100% - 50px)" value="${tbSdrsTaskReqstInfo.pblancName }" readonly>
							<input type="hidden" name="pblancSeq" value="${tbSdrsTaskReqstInfo.pblancSeq }">
							<button type="button" class="btn popuplink" onclick="fnPblancPopup()">검색</button>
						</div>
					</td>
				</tr>
				<tr>
					<th rowspan="2">
						과제명<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<input type="text" name="taskNameKo" value="${tbSdrsTaskReqstInfo.taskNameKo }" class="inputText width100p" placeholder="국문">
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<input type="text" name="taskNameEn" value="${tbSdrsTaskReqstInfo.taskNameEn }" class="inputText width100p" placeholder="영문">
					</td>
				</tr>
				<tr>
					<th>
						당해연도 사업기간<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td>
						<fmt:parseDate var="bsnsSdate" value="${tbSdrsTaskReqstInfo.bsnsSdate}" pattern="yyyyMMdd" />
						<fmt:parseDate var="bsnsEdate" value="${tbSdrsTaskReqstInfo.bsnsEdate}" pattern="yyyyMMdd" />
						<input type="text" name="bsnsSdate" readonly value="<fmt:formatDate value="${bsnsSdate}" pattern="yyyy-MM-dd" />" class="inputText datepic" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i></a>
						<input type="text" name="bsnsEdate" readonly value="<fmt:formatDate value="${bsnsEdate}" pattern="yyyy-MM-dd" />" class="inputText datepic2" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i></a>
					</td>
					<th>보안등급</th>
					<td>
						<label> 
							<input type="radio" name="scrtyGrad" value="1" id="RadioGroup1_0" checked> 보안과제
						</label> 
						<label> 
							<input type="radio" name="scrtyGrad" value="2" id="RadioGroup1_1"> 일반과제
						</label>
						<script>document.subForm.scrtyGrad.value = "${tbSdrsTaskReqstInfo.scrtyGrad }"</script>
					</td>
				</tr>
				<tr>
					<th>과제신청일</th>
					<td>
						<fmt:parseDate var="taskRqstdt" value="${tbSdrsTaskReqstInfo.taskRqstdt}" pattern="yyyyMMdd" />
						<input type="text" name="taskRqstdt" readonly value="<fmt:formatDate value="${taskRqstdt}" pattern="yyyy-MM-dd" />" class="inputText datepic3" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i></a>
					</td>
					<th>과제접수번호</th>
					<td>
						<input type="text" name="rceptNum" value="${tbSdrsTaskReqstInfo.rceptNum }" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th rowspan="2">
						핵심키워드<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<input type="text" name="coreKwrdKo" value="${tbSdrsTaskReqstInfo.coreKwrdKo }" class="inputText width100p" placeholder="국문">
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<input type="text" name="coreKwrdEn" value="${tbSdrsTaskReqstInfo.coreKwrdEn }" class="inputText width100p" placeholder="영문">
					</td>
				</tr>
				<tr>
					<th>과제진행상태</th>
					<td colspan="3">
						<div class="inline">
							<select name="progrsSttus" class="selectText width150" onchange="getval(this);">
<!-- 								<option value="">선택</option> -->
								<c:forEach items="${comCode200}" var="comCodeList" varStatus="status">
									<option value="${comCodeList.code}">${comCodeList.codeNm}</option>
								</c:forEach>
							</select>
							<!-- 중단사유 활성화 -->
							<script type="text/javascript">
								document.subForm.progrsSttus.value = "${tbSdrsTaskReqstInfo.progrsSttus}"
								
								function getval(sel) {
									if (sel.value == "PS008") {
										$(".reason").removeClass("disabled");
										$('.reason').attr("readonly", false);
										$(".reason").attr("placeholder", "중단사유").placeholder();
									} else {
										$(".reason").addClass("disabled");
										$('.reason').attr("readonly", true);
										$('.reason').val("");
										$(".reason").attr("placeholder", "").placeholder();
									}
								}
							</script>
							<!-- //중단사유 활성화 -->
							<input type="text" name="reason" value="${tbSdrsTaskReqstInfo.reason }" class="inputText reason disabled" style="width: calc(100% - 154px)" placeholder="" readonly>
						</div>
					</td>
				</tr>
				<tr>
					<th>과제메모</th>
					<td colspan="3"><textarea name="memo" id="memo" rows="" cols="" class="width100p inputText height70"><c:out value='${tbSdrsTaskReqstInfo.memo }'/></textarea> </td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>사업비 정보
		</h3>
		<div class="writepagetxt2 fr">단위:천원</div>
		<script>
			// 자동 합계
			$(document).ready(function() {

				//iterate through each textboxes and add keyup
				//handler to trigger sum event
				$(".snumber").each(function() {

					$(this).keyup(function() {
						calculateSum();
					});
				});

			});

			function calculateSum() {

				var sum = 0;
				//iterate through each textboxes and add the values
				$(".snumber").each(function() {

					//add only if the value is number
					if (!isNaN(this.value) && this.value.length != 0) {
						sum += parseFloat(this.value);
					}

				});
				//.toFixed() method will roundoff the final sum to 2 decimal places
				$(".sum").val(sum.toFixed(0));
			}
		</script>
		<table class="tablewriteline">
			<colgroup>
				<col class="width150">
				<col class="width200">
				<col class="width200">
				<col class="width200">
				<col class="width200">
			</colgroup>
			<tbody>
				<tr>
					<th rowspan="3">사업비</th>
					<th rowspan="2">정부출연금</th>
					<th colspan="2">민간부담금(지방비 포함)</th>
					<th rowspan="2">총 사업비</th>
				</tr>
				<tr>
					<th>현금</th>
					<th>현물</th>
				</tr>
				<tr>
					<td>
						<input type="text" name="wctGd" value="${tbSdrsTaskReqstInfo.wctGd }" class="inputText width100p snumber" value="0">
					</td>
					<td>
						<input type="text" name="wctCash" value="${tbSdrsTaskReqstInfo.wctCash }" class="inputText width100p snumber" value="0">
					</td>
					<td>
						<input type="text" name="wctActhng" value="${tbSdrsTaskReqstInfo.wctActhng }" class="inputText width100p snumber" value="0">
					</td>
					<td>
						<input type="text" name="wctSmCoat" value="${tbSdrsTaskReqstInfo.wctSmCoat }" class="inputText width100p sum" value="0" readonly>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>주관기관
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>주관기관명</th>
					<td>
						<input type="text" name="insttNm" value="${tbSdrsTaskReqstInfo.insttNm }" class="inputText width100p">
					</td>
					<th>사업자 등록번호</th>
					<td>
						<input type="text" name="insttBsnsNum" value="${tbSdrsTaskReqstInfo.insttBsnsNum }" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>주소</th>
					<td colspan="3">
						<input type="text" name="insttAddr" value="${tbSdrsTaskReqstInfo.insttAddr }" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>총괄책임자 성명</th>
					<td>
						<input type="text" name="insttRspnberNm" value="${tbSdrsTaskReqstInfo.insttRspnberNm }" class="inputText width100p">
					</td>
					<th>총괄책임자 지위</th>
					<td>
						<input type="text" name="insttRspnberPsitn" value="${tbSdrsTaskReqstInfo.insttRspnberPsitn }" class="inputText width100p">
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>실무담당자
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>성명</th>
					<td>
						<input type="text" name="prcafsNm" value="${tbSdrsTaskReqstInfo.prcafsNm }" class="inputText width100p">
					</td>
					<th>부서/직위</th>
					<td>
						<input type="text" name="prcafsPsitn" value="${tbSdrsTaskReqstInfo.prcafsPsitn }" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>전화번호</th>
					<td>
						<input type="text" name="prcafsTel" value="${tbSdrsTaskReqstInfo.prcafsTel }" class="inputText width100p">
					</td>
					<th>휴대전화</th>
					<td>
						<input type="text" name="prcafsPhone" value="${tbSdrsTaskReqstInfo.prcafsPhone }" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>팩스번호</th>
					<td>
						<input type="text" name="prcafsFax" value="${tbSdrsTaskReqstInfo.prcafsFax }" class="inputText width100p">
					</td>
					<th>이메일</th>
					<td>
						<input type="text" name="prcafsEmail" value="${tbSdrsTaskReqstInfo.prcafsEmail }" class="inputText width100p">
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>참여기관
		</h3>
		<div class="fr topbtn">
			<button type="button" onClick="addSdrsRelgoag()" class="btn">참여기관 추가</button>
		</div>
		<table class="tablewriteline" id="tbSdrsRelgoag">
			<colgroup>
				<col class="width200">
				<col class="width200">
				<col class="width200">
				<col class="width250">
				<col class="width80">
			</colgroup>
			<thead>
				<tr>
					<th>기관명</th>
					<th>책임자</th>
					<th>연락처</th>
					<th>비고</th>
					<th>삭제</th>
				</tr>
			</thead>
			<tbody>
				<c:if test="${tbSdrsRelgOagList != null}">
					<c:forEach var="result" items="${tbSdrsRelgOagList}" varStatus="status">
						<tr>
							<td>
								${result.insttNm}
							</td>
							<td>
								${result.rspnberNm}
							</td>
							<td>
								${result.cttpc}
							</td>
							<td>
								${result.rm}
							</td>
							<td>
								<button type="button" onclick="deleteRelgOag('${result.taskReqstSeq }', '${result.relgoagSeq }')" class="btn">삭제</button>
							</td>
						</tr>
					</c:forEach>
				</c:if>
				<tr>
					<td>
						<input type="text" name = "" class="inputText width100p relgoagInsttNm">
					</td>
					<td>
						<input type="text" name = "" class="inputText width100p relgoagrSpnberNm" >
					</td>
					<td>
						<input type="text" name = "" class="inputText width100p relgoagCttpc">
					</td>
					<td>
						<input type="text" name = "" class="inputText width100p relgoagRm">
					</td>
					<td>
						<button type="button" class="btn" onclick="relgoagrFirstDel();">삭제</button>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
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
					<c:param name="param_atchFileId" value="${tbSdrsTaskReqstInfo.atchFileId}" />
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
	  	</form>
	</div>
	
<%-- 	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_prev();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_bsnsWrite();">
				<c:choose>
					<c:when test="${tbSdrsTaskReqstInfo.taskReqstSeq == null}">다음</c:when>
					<c:otherwise>저장</c:otherwise>
				</c:choose>
			</button>
		</div>
	</div> --%>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
