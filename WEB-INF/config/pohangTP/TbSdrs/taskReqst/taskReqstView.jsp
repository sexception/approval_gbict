<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	$(window).load(function() {
		var isModify = "${isModify}";
		if(isModify == "Save"){
			alert("수정 되었습니다.");
		}
		
	});
	function fn_egov_go_modify() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_delete() {
		if(confirm("삭제 하시겠습니까?")){
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstDelete.do'/>"
			document.subForm.submit();
		}else{
			return;
		}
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
<form name="subForm" method="post">
	<input type="hidden" name="taskReqstSeq" value="${tbSdrsTaskReqstInfo.taskReqstSeq}">
	<input type="hidden" name="task_reqst_seq" value="${tbSdrsTaskReqstInfo.taskReqstSeq}">
	<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
	
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}" />
	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
	
	
</form>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_go_delete();">삭제</button>
		</div>
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO.pageTp != "01"}'>
				<li class="actived"><a href="#">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li><a href="#" onclick="fn_egov_go_resultList()">성과</a></li>
				
			</c:if>
		</ul>
		<div class="tabmenuline"></div>
		<div class="space20"></div>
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
					<th>공고명</th>
					<td colspan="3">${tbSdrsTaskReqstInfo.pblancName}</td>
				</tr>
				<tr>
					<th rowspan="2">과제명</th>
					<td colspan="3">${tbSdrsTaskReqstInfo.taskNameKo }</td>
				</tr>
				<tr>
					<td colspan="3">${tbSdrsTaskReqstInfo.taskNameEn }</td>
				</tr>
				<tr>
					<th>당해연도 사업기간</th>
					<td>
						<fmt:parseDate var="bsnsSdate" value="${tbSdrsTaskReqstInfo.bsnsSdate }" pattern="yyyyMMdd" />
						<fmt:parseDate var="bsnsEdate" value="${tbSdrsTaskReqstInfo.bsnsEdate }" pattern="yyyyMMdd" />
						<fmt:formatDate value="${bsnsSdate}" pattern="yyyy.MM.dd" />
						~
						<fmt:formatDate value="${bsnsEdate}" pattern="yyyy.MM.dd" />
					</td>
					<th>보안등급</th>
					<td>
						<c:choose>
							<c:when test="${tbSdrsTaskReqstInfo.scrtyGrad eq '1'}">
								보안과제
							</c:when>
							<c:when test="${tbSdrsTaskReqstInfo.scrtyGrad eq '2'}">
								일반과제
							</c:when>
						</c:choose>
					</td>
				</tr>
				<tr>
					<th>과제신청일</th>
					<td>
						<fmt:parseDate var="taskRqstdt" value="${tbSdrsTaskReqstInfo.taskRqstdt }" pattern="yyyyMMdd" />
						<fmt:formatDate value="${taskRqstdt}" pattern="yyyy.MM.dd" />
					</td>
					<th>과제접수번호</th>
					<td>${tbSdrsTaskReqstInfo.rceptNum }</td>
				</tr>
				<tr>
					<th rowspan="2">핵심키워드</th>
					<td colspan="3">${tbSdrsTaskReqstInfo.coreKwrdKo }</td>
				</tr>
				<tr>
					<td colspan="3">${tbSdrsTaskReqstInfo.coreKwrdEn }</td>
				</tr>
				<tr>
					<th>과제진행상태</th>
					<td colspan="3">
						${tbSdrsTaskReqstInfo.progrsSttusNm}
					</td>
				</tr>
				<tr>
					<th>과제메모</th>
					<td colspan="3">
						${tbSdrsTaskReqstInfo.memo}
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>사업비 정보
		</h3>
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
					<td><fmt:formatNumber type="currency" currencySymbol=""  value="${tbSdrsTaskReqstInfo.wctGd }"/> 천원</td>
					<td><fmt:formatNumber type="currency" currencySymbol=""  value="${tbSdrsTaskReqstInfo.wctCash }"/> 천원</td>
					<td><fmt:formatNumber type="currency" currencySymbol=""  value="${tbSdrsTaskReqstInfo.wctActhng }"/> 천원</td>
					<td><fmt:formatNumber type="currency" currencySymbol=""  value="${tbSdrsTaskReqstInfo.wctSmCoat }"/> 천원</td>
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
					<td>${tbSdrsTaskReqstInfo.insttNm }</td>
					<th>사업자 등록번호</th>
					<td>${tbSdrsTaskReqstInfo.insttBsnsNum }</td>
				</tr>
				<tr>
					<th>주소</th>
					<td colspan="3">${tbSdrsTaskReqstInfo.insttAddr }</td>
				</tr>
				<tr>
					<th>총괄책임자 성명</th>
					<td>${tbSdrsTaskReqstInfo.insttRspnberNm }</td>
					<th>총괄책임자 지위</th>
					<td>${tbSdrsTaskReqstInfo.insttRspnberPsitn }</td>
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
					<td>${tbSdrsTaskReqstInfo.prcafsNm }</td>
					<th>부서/직위</th>
					<td>${tbSdrsTaskReqstInfo.prcafsPsitn }</td>
				</tr>
				<tr>
					<th>전화번호</th>
					<td>${tbSdrsTaskReqstInfo.prcafsTel }</td>
					<th>휴대전화</th>
					<td>${tbSdrsTaskReqstInfo.prcafsPhone }</td>
				</tr>
				<tr>
					<th>팩스번호</th>
					<td>${tbSdrsTaskReqstInfo.prcafsFax }</td>
					<th>이메일</th>
					<td>${tbSdrsTaskReqstInfo.prcafsEmail }</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>참여기관
		</h3>
		<table class="tablewriteline">
			<colgroup>
				<col class="width200">
				<col class="width200">
				<col class="width200">
				<col class="width250">
			</colgroup>
			<thead>
				<tr>
					<th>기관명</th>
					<th>책임자</th>
					<th>연락처</th>
					<th>비고</th>
				</tr>
			</thead>
			<tbody>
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
						</tr>
					</c:forEach>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${tbSdrsTaskReqstInfo.atchFileId}" />
				</c:import>
			</tbody>
		</table>
	</div>
	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_go_delete();">삭제</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
