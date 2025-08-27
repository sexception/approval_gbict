<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_go_insert() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultWrite.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_detail(seq) {
		document.subForm.resultseq.value = seq;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultView.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO1.pageTp}.do'/>"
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
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.subForm.pageIndexR.value = pageIndex;
		if(pageUnit) document.subForm.pageUnitR.value = pageUnit;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>";
		document.subForm.submit();
	}
	
	function fn_egov_go_complate(){
		if(confirm("과제를 완료하시겠습니까?")){
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/taskReqstComplate.do'/>"
			document.subForm.submit();
		}
	}
</script>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<form name="subForm" method="post">
		<input type="hidden" name="resultseq"/>
		<input type="hidden" name="taskReqstSeq" value="${pSearchVO.taskReqstSeq}">
		<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
		
		<input type="hidden" name="pageUnitR" value="${pSearchVO.pageUnitR}">
		<input type="hidden" name="pageIndexR" value="${pSearchVO.pageIndexR}" />
		
		<input type="hidden" name="pageUnit" value="${searchVO1.pageUnit}">
		<input type="hidden" name="pageIndex" value="${searchVO1.pageIndex}" />
		<input type="hidden" name="searchCondition2" value="${searchVO1.searchCondition2}" />
		<input type="hidden" name="searchCondition" value="${searchVO1.searchCondition}" />
		<input type="hidden" name="searchKeyword" value="${searchVO1.searchKeyword}" />
				
	</form>
	<div class="topbtngroup">
		<div class="fr">
		<c:if test="${tbSdrsComListVO.progrsSttus eq 'PS003'}">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_complate();">과제완료처리</button>
		</c:if>
			<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
		</div>
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">			
			<c:if test='${searchVO1.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO1.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li class="actived"><a href="#">성과</a></li>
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
					<td><c:out value="${tbSdrsComListVO.bsnsNum}"/> 년도</td>
					<th>지원기관</th>
					<td><c:out value="${tbSdrsComListVO.spnt}"/></td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3"><c:out value="${tbSdrsComListVO.bsnsName}"/></td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3"><c:out value="${tbSdrsComListVO.taskNameKo}"/></td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<div class="boardinfo">
			총 : <strong><c:out value="${paginationInfo.totalRecordCount }" /></strong>건, 쪽번호 : <strong><c:out value="${paginationInfo.currentPageNo }" /></strong> /
			<c:out value="${paginationInfo.totalPageCount }" />
			<div class="page">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${pSearchVO.pageUnitR eq 20 }'>class="actived"</c:if>>20</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${pSearchVO.pageUnitR eq 40 }'>class="actived"</c:if>>40</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${pSearchVO.pageUnitR eq 60 }'>class="actived"</c:if>>60</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${pSearchVO.pageUnitR eq 80 }'>class="actived"</c:if>>80</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${pSearchVO.pageUnitR eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width70">
				<col class="width100">
				<col class="widthauto">
				<col class="width80">
				<col class="width80">
				<col class="width200">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>구분</th>
					<th>지표명</th>
					<th>목표치</th>
					<th>달성치</th>
					<th>산출근거</th>
					<th>작성일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td><c:out value="${status.count}"/></td>
						<td>
							<c:if test="${result.se eq '1'}">실적지표</c:if>
							<c:if test="${result.se eq '2'}">성과지표</c:if>
						</td>
						<td class="alignL">
							<a href="javascript:fn_egov_go_detail('${result.resultseq}');">
<%-- 							<c:out value="${result.idx}"/> --%>
<%-- 								<c:if test="${result.idx eq 8}"><c:out value="${result.idxrm}"/></c:if> --%>
								${result.idxNm}
 							</a>
						</td>
						<td><c:out value="${result.goalpt}"/></td>
						<td><c:out value="${result.achivpt}"/></td>
						<td><c:out value="${result.computbasis}"/></td>
						<td><fmt:formatDate value="${result.cdate}" pattern="yy.MM.dd"/></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="bottombtngroup">
			<div class="pageNum">
				<ul class="pagination pagination-sm">
					<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
				</ul>
			</div>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
