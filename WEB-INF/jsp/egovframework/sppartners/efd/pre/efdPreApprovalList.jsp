<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo){
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/efd/pre/PreApprovalList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리
	 ******************************************************** */
	function fncSearch(){
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/pre/PreApprovalList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 상세화면 처리
	 ******************************************************** */
	function fncDetail(id){
		/* document.frmList.action = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		document.frmList.documentId.value = id;
	   	document.frmList.submit(); */
		var pUrl = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		if (id != null) {
			pUrl += '?documentId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 개시물 건수 처리
	 ******************************************************** */
	function fncPageUnit(unit){
		document.frmList.pageUnit.value = unit;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/pre/PreApprovalList.do'/>";
	   	document.frmList.submit();
	}
	function fncSearchKey() {
		if(event.keyCode == 13) { fncSearch(); };
	}
</script>

<!-- 컨텐츠영역 -->
<form name="frmList" action="<c:url value='/efd/pre/PreApprovalList.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="${preApprovalVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${preApprovalVO.pageIndex }" />
	<input type="hidden" name="documentId" />

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>이전데이터</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="formId">
				<option value="">문서양식 전체</option>
				<c:forEach var="item" items="${formList }">
					<option value="${item.FormId}" <c:if test="${item.FormId eq preApprovalVO.formId }"> selected</c:if>>${item.Name }</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${preApprovalVO.searchCondition eq 0 }"> selected</c:if>>전체</option>
				<option value="1" <c:if test="${preApprovalVO.searchCondition eq 1 }"> selected</c:if>>제목</option>
				<option value="2" <c:if test="${preApprovalVO.searchCondition eq 2 }"> selected</c:if>>작성자</option>
			</select>
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${preApprovalVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${preApprovalVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${preApprovalVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${preApprovalVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${preApprovalVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${preApprovalVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list" style="table-layout:fixed">
			<colgroup>
				<col class="width50">
				<col class="width220">
				<col class="width130">
				<col class="widthauto">
				<col class="width120">
				<col class="width70">
				<col class="width150">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>문서번호</th>
					<th>문서양식</th>
					<th>제목</th>
					<th>상신일</th>
					<th>작성자</th>
					<th>부서</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td>${item.docNumber }</td>
						<td>${item.number3 }</td>
						<td class="alignL"><a href="#" onclick="fncDetail('${item.documentId }')">${item.subject }</a></td>
						<td>
							<fmt:parseDate var="dateString" value="${item.writeTime }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
						</td>
						<td>${item.accountUserName }</td>
						<td>${item.accountDeptName }</td>
					</tr>
				</c:forEach>

				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->
				<c:if test="${empty resultList}">
					<tr>
						<td colspan="7">
							<spring:message code="common.nodata.msg" />
						</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />