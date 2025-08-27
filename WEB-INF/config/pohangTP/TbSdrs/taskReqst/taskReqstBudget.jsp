<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>"
		document.subForm.submit();
	}

	function fn_egov_insert() {
		if ($("#taskdetail").val() == '') {
			alert("세부과제명을 입력해주세요");
			$("#taskdetail").focus();
			return;
		}
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget_insert.do'/>";
		document.subForm.submit();
	}

	function fn_egov_visible_modify(a, b, c, d, e, f) {
		document.subForm.budgetseq.value = a;
		document.subForm.taskdetail.value = b;
		document.subForm.cn.value = c;
		document.subForm.nxndr.value = d;
		document.subForm.cash.value = e;
		document.subForm.acthng.value = f;
		fn_sum();
		$("#modify").show();
		$("#cancel").show();
		$("#insert").hide();
	}

	function fn_cancel() {
		$("#modify").hide();
		$("#cancel").hide();
		$("#insert").show();
		$("#smcoat").val("");
		$("#acthng").val("");
		$("#cash").val("");
		$("#nxndr").val("");
		document.subForm.taskdetail.value = "";
		document.subForm.cn.value = "";
	}

	function fn_sum() {
		//		console.log(Number($("#acthng").val()) + Number($("#cash").val()));
		$("#smcoat").val(Number($("#acthng").val()) + Number($("#cash").val()) + Number($("#nxndr").val()));
	}

	function fn_egov_modyfy() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget_modify.do'/>";
		document.subForm.submit();
	}

	function fn_egov_delete(seq) {
		if (confirm("예산정보가 삭제됩니다. 삭제 하시겠습니까?")) {

			document.subForm.budgetseq.value = seq;
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget_delete.do'/>";
			document.subForm.submit();
		}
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
			<button type="button" class="btn" onClick="fn_egov_go_list()">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO.pageTp != ""}'>
				<li class="actived"><a href="#">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li><a href="#" onclick="fn_egov_go_resultList()">성과</a></li>

			</c:if>
		</ul>
		<div class="tabmenuline"></div>
		<div class="space20"></div>
		<form name="subForm" method="post">
			<input type="hidden" name="budgetseq" />
			<input type="hidden" name="taskReqstSeq" value="${budgetVO.taskReqstSeq}">
			<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
			<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}" />
			<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
			<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
	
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
						<th>과제메모</th>
						<td colspan="3">${tbSdrsTaskReqstInfo.memo }</td>
					</tr>
					<tr>
						<th>
							세부과제명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="taskdetail" id="taskdetail">
						</td>
					</tr>
					<tr>
						<th>주요내용</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="cn">
						</td>
					</tr>
					<tr>
						<th>사업비</th>
						<td colspan="3">
							<div class="inline">
								국비
								<input type="text" class="inputText width100" onkeydown='onlyNumber(event)' onkeyup="removeChar(event);fn_sum();" id="nxndr" name="nxndr">
								천원&nbsp; / &nbsp;민간부담금(현금)
								<input type="text" class="inputText width100" onkeydown='onlyNumber(event)' onkeyup="removeChar(event);fn_sum();" id="cash" name="cash">
								천원&nbsp; / &nbsp;민간부담금(현물)
								<input type="text" class="inputText width100" onkeydown='onlyNumber(event)' onkeyup="removeChar(event);fn_sum();" id="acthng" name="acthng">
								천원&nbsp; / &nbsp;합계
								<input type="text" class="inputText width120" readonly id="smcoat" name="smcoat">
								천원
								<button type="button" id="insert" onclick="javascript:fn_egov_insert();" class="btn">등록</button>
								<button type="button" style="display: none;" id="modify" onclick="javascript:fn_egov_modyfy();" class="btn">수정</button>
								<button type="button" style="display: none;" id="cancel" onclick="javascript:fn_cancel();" class="btn">취소</button>
							</div>
						</td>
					</tr>					
				</tbody>
			</table>
		</form>
		<div class="space40"></div>
		<table class="tablewriteline pd05">
			<colgroup>
				<col class="width70">
				<col class="widthauto">
				<col class="widthauto">
				<col class="width100">
				<col class="width100">
				<col class="width100">
				<col class="width100">
				<col class="width100">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th rowspan="2">번호</th>
					<th rowspan="2">세부과제명</th>
					<th rowspan="2">주요내용</th>
					<th rowspan="2">국비</th>
					<th colspan="2">민간부담금</th>
					<th rowspan="2">합계</th>
					<th rowspan="2">등록일</th>
					<th rowspan="2">관리</th>
				</tr>
				<tr>
					<th>현금</th>
					<th>현물</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${budgetList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${status.count}" />
						</td>
						<td>
							<c:out value="${result.taskdetail}" />
						</td>
						<td>
							<c:out value="${result.cn}" />
						</td>
						<td>
							<c:out value="${result.nxndr}" />
						</td>
						<td>
							<c:out value='${result.cash}' />
						</td>
						<td>
							<c:out value='${result.acthng}' />
						</td>
						<td>
							<c:out value='${result.smcoat}' />
						</td>
						<td>
							<fmt:formatDate value="${result.cdate}" pattern="yyyy.MM.dd" />
						</td>
						<td>
							<button type="button" class="btn" onclick="javascript:fn_egov_visible_modify('${result.budgetseq}','${result.taskdetail}','${result.cn}','${result.nxndr}','${result.cash}','${result.acthng}');">수정</button>
							<button type="button" class="btn" onclick="javascript:fn_egov_delete('${result.budgetseq}');">삭제</button>
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
<!-- 	<div class="bottombtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="fn_egov_go_list()">목록</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
