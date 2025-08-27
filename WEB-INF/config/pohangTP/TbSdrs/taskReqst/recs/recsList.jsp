<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	function fn_egov_go_insert() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsWrite.do'/>";
		document.searchForm.submit();
	}

	function fn_egov_go_detail(i) {
		document.searchForm.recsseq.value= i;
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsView.do'/>"
		document.searchForm.submit();
	}

	function fn_egov_go_list() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO1.pageTp}.do'/>"
		document.searchForm.submit();
	}
	
	function fn_egov_go_taskReqstView() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.searchForm.submit();
	}
	
	function fn_egov_go_taskReqstViewBsns() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns.do'/>"
		document.searchForm.submit();
	}
	
	function fn_egov_go_taskReqstBudget() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do'/>"
		document.searchForm.submit();
	}
	
	function fn_egov_go_taskReqstPartcptn() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>"
		document.searchForm.submit();
	}
	
	function fn_egov_go_recsList() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.searchForm.submit();
	}
	
	function fn_egov_go_resultList() {
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.searchForm.submit();
	}
	function fn_egov_search()
	{
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.searchForm.submit();
	}
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.searchForm.pageIndexC.value = pageIndex;
		if(pageUnit) document.searchForm.pageUnitC.value = pageUnit;
		document.searchForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>";
		document.searchForm.submit();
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
		
		<input type="hidden" name="taskReqstSeq" value="${tbSdrsRecsVO.taskReqstSeq}">
		<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
	</form>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
		</div>
		<div class="fl">
			<form name="searchForm" method="post" onsubmit="fn_egov_search(); return false;")>
				<input type="hidden" name="taskReqstSeq" value="${tbSdrsRecsVO.taskReqstSeq}"/>
				<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
				<input type="hidden" name="pageUnitC" value="${pSearchVO.pageUnitC}">
				<input type="hidden" name="pageIndexC" value="${pSearchVO.pageIndexC}" />
				<input type="hidden" name="recsseq"/>				
				<select class="selectText width120" name="searchConditionC">
					<option value="">선택</option>
					<option value="1" <c:if test="${pSearchVO.searchConditionC == '1'}">selected="selected"</c:if>>제목</option>
					<option value="2" <c:if test="${pSearchVO.searchConditionC == '2'}">selected="selected"</c:if>>작성자</option>
				</select>
				<input type="text" class="inputText width200" placeholder="검색어 입력" name="searchKeywordC" value="${pSearchVO.searchKeywordC}">
				<button type="submit" class="btn">검색</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
				
				
				<input type="hidden" name="pageUnit" value="${searchVO1.pageUnit}">
				<input type="hidden" name="pageIndex" value="${searchVO1.pageIndex}" />
				<input type="hidden" name="searchCondition2" value="${searchVO1.searchCondition2}" />
				<input type="hidden" name="searchCondition" value="${searchVO1.searchCondition}" />
				<input type="hidden" name="searchKeyword" value="${searchVO1.searchKeyword}" />
			</form>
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
				<li class="actived"><a href="#">자료실</a></li>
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
			<div class="fl">
				총 : <strong><c:out value="${paginationInfo.totalRecordCount }" /></strong>건, 쪽번호 : <strong><c:out value="${paginationInfo.currentPageNo }" /></strong> /
				<c:out value="${paginationInfo.totalPageCount }" />
			</div>
			<div class="page">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${pSearchVO.pageUnitC eq 20 }'>class="actived"</c:if>>20</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${pSearchVO.pageUnitC eq 40 }'>class="actived"</c:if>>40</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${pSearchVO.pageUnitC eq 60 }'>class="actived"</c:if>>60</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${pSearchVO.pageUnitC eq 80 }'>class="actived"</c:if>>80</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${pSearchVO.pageUnitC eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist" style="table-layout:fixed">
			<colgroup>
				<col class="width70">
				<col class="widthauto">
				<col class="width50">
				<col class="width80">
				<col class="width120">
				<col class="width80">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>제목</th>
					<th>첨부</th>
					<th>작성자</th>
					<th>작성일</th>
					<th>조회수</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
						</td>
						<td class="alignL">
							<a href="javascript:fn_egov_go_detail('<c:out value="${result.recsseq}"/>');"><c:out value="${result.sj}" /></a>
						</td>
						<td>
							<c:if test="${result.currentFileCnt > 0}">
								<i class="fa fa-file-o" aria-hidden="true"></i>
							</c:if>
						</td>
						<td>
							<c:out value="${result.cname}" />
						</td>
						<td>
							<fmt:formatDate value="${result.cdate}" pattern="yy.MM.dd HH:mm" />
						</td>
						<td>
							<c:out value="${result.rdcnt}" />
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
			</ul>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
