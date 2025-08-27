<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<base target="_self">
<script type="text/javascript">
	function fn_egov_insert() {
		document.subForm.partcptnsdate.value = document.subForm.partcptnsdate.value.replace(/-/gi, "");
		document.subForm.partcptnedate.value = document.subForm.partcptnedate.value.replace(/-/gi, "");
		if (document.subForm.usernm.value == "") {
			alert("참여인의 성명이 없습니다.");
			return;
		}
		if (document.subForm.partcptnpt.value == "") {
			alert("참여율을 입력해 주세요.");
			document.subForm.partcptnpt.focus();
			return;
		}
		if (document.subForm.partcptnsdate.value == "") {
			alert("참여기간 시작일을 선택해 주세요.");
			return;
		}
		if (document.subForm.partcptnedate.value == "") {
			alert("참여기간 종료일을 선택해 주세요.");
			return;
		}
		if (document.subForm.partcptnsdate.value > document.subForm.partcptnedate.value) {
			alert("참여기간 시작일이 종료일보다 클 수 없습니다.");
			return;
		}
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_insert.do'/>";
		document.subForm.submit();
	}
	
	function search_name() {
		//document.subForm.usernm.value = "홍길동";
		var retVal;
		var url = '<c:url value="/pohangTP/TbSdrs/taskReqst/taskReqstUserPopup.do"/>';
		var varParam = new Object();		
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 950px; dialogHeight: 500px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, varParam, openParam);
	
		if(retVal)
		{
			var tmp = retVal.split("|");
			//	alert(tmp[0] + " " + tmp[1]);
				document.subForm.esntlid.value = tmp[0];
				document.subForm.usernm.value = tmp[1];
			}
	}
	
	function showModalDialogCallback(retVal) {

		if (retVal != null) {
			var tmp = retVal.split("|");
		//	alert(tmp[0] + " " + tmp[1]);
			document.subForm.esntlid.value = tmp[0];
			document.subForm.usernm.value = tmp[1];
		}
	}
	
	function fn_egov_visible_modify(a, b, c, d, e,f) {
		document.subForm.usernm.value = a;
		document.subForm.partcptnpt.value = b;
		document.subForm.partcptnsdate.value = c.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		document.subForm.partcptnedate.value = d.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		document.subForm.partcptnseq.value = e;
		document.subForm.esntlid.value = f;
		$("#modify").show();
		$("#cancel").show();
		$("#insert").hide();
	}

	function fn_cancel() {
		$("#modify").hide();
		$("#cancel").hide();
		$("#insert").show();
		document.subForm.usernm.value = "";
		document.subForm.partcptnpt.value = "";
		document.subForm.partcptnsdate.value = "";
		document.subForm.partcptnedate.value = "";
	}

	function fn_egov_modyfy() {
		document.subForm.partcptnsdate.value = document.subForm.partcptnsdate.value.replace(/-/gi, "");
		document.subForm.partcptnedate.value = document.subForm.partcptnedate.value.replace(/-/gi, "");
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_insert.do'/>";
// 		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_modify.do'/>";
		document.subForm.submit();
	}

	function fn_egov_delete(seq) {
		if(confirm("삭제 하시겠습니까?")){
			document.subForm.partcptnseq.value = seq;
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_delete.do'/>";
			document.subForm.submit();
		}
	}

	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_taskReqstView() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.subForm.submit();
	}

	function fn_egov_go_taskReqstViewBsns() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_taskReqstBudget() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_taskReqstPartcptn() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_recsList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_resultList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.subForm.submit();
	}

	function numlock(evt) {
		
		var _value = event.srcElement.value;
		if ($("#partcptnpt").val() > 100) {
			alert("참여율은 100%를 넘길 수 없습니다.");
			event.srcElement.value = event.srcElement.value.substring(0, event.srcElement.value.length - 1);
			event.srcElement.focus();
		}
		
	}
	
	function fn_goLast(){

		if($("#isLast").val() == 1){
			$("#last").val(1);
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>";
			document.subForm.submit();
		}else if($("#isLast").val() == 0){
			$("#last").val(0);
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>";
			document.subForm.submit();
		}
	}
	
	$(function(){
		$(".datepic, .datepic2").datepicker({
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
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="fn_egov_go_list();">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li class="actived"><a href="#">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li><a href="#" onclick="fn_egov_go_resultList()">성과</a></li>

			</c:if>
		</ul>
		<div class="tabmenuline"></div>
		<div class="space20"></div>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>연도</th>
					<td>
						<c:out value="${tbSdrsComListVO.bsnsNum}" />
						년도
					</td>
					<th>지원기관</th>
					<td>
						<c:out value="${tbSdrsComListVO.spnt}" />
					</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.bsnsName}" />
					</td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.taskNameKo}" />
					</td>
				</tr>
				<tr>
					<th>참여율 등록</th>
					<td colspan="3">
						<div class="inline">
							<form name="subForm" method="post">
								<input type="hidden" name="partcptnseq">
								<input type="hidden" name="esntlid" />
								<input type="hidden" name="isLast" id="last" value="${searchVO.isLast}"/>
								<input type="hidden" name="taskReqstSeq" value="${searchVO.taskReqstSeq}">
								<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
								<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
								
								<input type="hidden" name="pageUnit" value="${searchVO1.pageUnit}">
								<input type="hidden" name="pageIndex" value="${searchVO1.pageIndex}" />
								<input type="hidden" name="searchCondition2" value="${searchVO1.searchCondition2}" />
								<input type="hidden" name="searchCondition" value="${searchVO1.searchCondition}" />
								<input type="hidden" name="searchKeyword" value="${searchVO1.searchKeyword}" />
								
								성명
								<input type="text" class="inputText width150" name="usernm" readonly="readonly">
								<button type="button" class="btn" onclick="javascript:search_name();">검색</button>
								&nbsp; 참여율
								<input type="text" class="inputText width100" name="partcptnpt" id="partcptnpt" onkeydown='return onlyNumber(event)' onkeyup='removeChar(event);numlock(event);'>
								% &nbsp; 참여기간
								<input type="text" class="inputText width100 datepic" name="partcptnsdate" readonly>
								<a href="#"><i class="fa fa-calendar" onclick="$('.datepic').datepicker('show');"></i></a> ~
								<input type="text" class="inputText width100 datepic2" name="partcptnedate" readonly>
								<a href="#"><i class="fa fa-calendar" onclick="$('.datepic2').datepicker('show');"></i></a>
								<button type="button" id="insert" onclick="javascript:fn_egov_insert();" class="btn">등록</button>
								<button type="button" style="display: none;" id="modify" onclick="javascript:fn_egov_modyfy();" class="btn">수정</button>
								<button type="button" style="display: none;" id="cancel" onclick="javascript:fn_cancel();" class="btn">취소</button>
							</form>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<div class="boardinfo">
			<div class="widel">
				총 : <strong><c:out value="${fn:length(partcptnList)} " /></strong>건, <strong><c:out value="${fn:length(total)}" /></strong> 명
			</div>
			<div class="fr">
				<select class="selectText width120" id="isLast" onchange="javascript:fn_goLast();">
					<option value="0">전체이력보기</option>
					<option value="1">최종참여율</option>
				</select>
			</div>
			<script>
				$("#isLast").val("${searchVO.isLast}");
			</script>
		</div>
		<form name="dataform" method="post">
			<table class="tablewriteline">
				<colgroup>
					<col class="width60">
					<col class="width80">
					<col class="width100">
					<col>
					<col class="width80">
					<col>
					<col class="width120">
				</colgroup>
				<thead>
					<tr>
						<th>번호</th>
						<th>성명</th>
						<th>참여율(%)</th>
						<th>참여기간</th>
						<th>비고</th>
						<th>등록일</th>
						<th>관리</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="result" items="${partcptnList}" varStatus="status">
						<tr>
							<td>
								<c:out value="${fn:length(partcptnList) - status.index }" />
							</td>
							<td>
								<c:out value="${result.usernm}" />
							</td>
							<td>
								<c:out value="${result.partcptnpt}" />
								%
							</td>
							<td>
								<fmt:parseDate var="sdate" value="${result.partcptnsdate}" pattern="yyyyMMdd" />
								<fmt:parseDate var="edate" value="${result.partcptnedate}" pattern="yyyyMMdd" />
								<fmt:formatDate value="${sdate}" pattern="yy.MM.dd" />
								~
								<fmt:formatDate value="${edate}" pattern="yy.MM.dd" />
							<td>
								<c:out value="${result.rm}" />
							</td>
							<td>
								<fmt:formatDate value="${result.cdate}" pattern="yy.MM.dd" />
							</td>
							<td>
								<button type="button" class="btn"
									onclick="javascript:fn_egov_visible_modify('${result.usernm}','${result.partcptnpt}','${result.partcptnsdate}','${result.partcptnedate}','${result.partcptnseq}','${result.esntlid}');">수정</button>
<%-- 								<button type="button" class="btn" onclick="javascript:fn_egov_delete('${result.partcptnseq}');">삭제</button> --%>
							</td>
						</tr>
						<%-- 						<tr id="modify_${status.count}" style="display: none;"> --%>
						<!-- 							<th colspan="2">참여율 수정</th> -->
						<!-- 							<td colspan="5"> -->
						<!-- 								<input type="hidden" name="esntl_id" value="esntl_id01" /> -->
						<%-- 								<input type="hidden" name="taskReqstSeq" value="${tbPartcptnVO.taskReqstSeq}" /> --%>
						<%-- 								<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" /> --%>
						<!-- 								성명 -->
						<%-- 								<input type="text" class="inputText width150" name="user_nm" value="${result.user_nm}"> --%>
						<!-- 								<button type="button" class="btn" onclick="javascript:search_name();">검색</button> -->
						<!-- 								&nbsp; 참여율 -->
						<%-- 								<input type="text" class="inputText width100" name="partcptn_pt" value="${result.partcptn_pt}"> --%>
						<!-- 								&nbsp; 참여기간 -->
						<%-- 								<input type="text" class="inputText width100" name="partcptn_sdate" readonly value="${result.partcptn_sdate}"> --%>
						<!-- 								<a href="javascript:fn_egov_NormalCalendar(document.dataform, document.dataform.partcptn_sdate, document.dataform.partcptn_sdate);"><i class="fa fa-calendar"></i></a> ~ ~ -->
						<%-- 								<input type="text" class="inputText width100" name="partcptn_edate" readonly value="${result.partcptn_edate}"> --%>
						<!-- 								<a href="javascript:fn_egov_NormalCalendar(document.dataform, document.dataform.partcptn_edate, document.dataform.partcptn_edate);"><i class="fa fa-calendar"></i></a> ~ -->
						<!-- 								<button type="button" onclick="javascript:fn_egov_modyfy();" class="btn">수정</button> -->
						<!-- 							</td> -->
						<!-- 						</tr> -->
					</c:forEach>
				</tbody>
			</table>
		</form>
	</div>
<!-- 	<div class="bottombtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="fn_egov_go_list();">목록</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
