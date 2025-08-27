<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%
 /**
  * @Class Name  : issueRequestList.jsp
  * @Description : issueRequestList 화면
  * @Modification Information
  * @
  * @  수정일     수정자                   수정내용
  * @ -------    --------    ---------------------------
  * @ 2016.07.06  임종호                  최초 생성
  *
  *  @author 임종호 
  *  @since 2016.07.06
  *  @version 1.0
  *  @see
  *  
  */
%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javaScript">
	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	function fnInit(){
	}
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function linkPage(pageNo){
		document.listForm.pageIndex.value = pageNo;
		document.listForm.action = "<c:url value='/issue/IssueRequestList.do'/>";
	   	document.listForm.submit();
	}
	/* ********************************************************
	 * 조회 처리 
	 ******************************************************** */
	function fncSearch(){
		document.listForm.pageIndex.value = 1;
	   	document.listForm.submit();
	}

	/* ********************************************************
	 * 등록 처리 함수 
	 ******************************************************** */
	function fnRegist(){
		document.listForm.action = "<c:url value='/issue/IssueRequestRegistView.do' />";
		document.listForm.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fnDetail(id){
		document.listForm.action = "<c:url value='/issue/IssueRequestRegistView.do'/>";
		document.listForm.reqId.value = id;
	   	document.listForm.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.listForm.pageUnit.value = unit;
		document.listForm.pageIndex.value = 1;
		document.listForm.action = "<c:url value='/issue/IssueRequestList.do'/>";
	   	document.listForm.submit();
	}
	
	/* ********************************************************
	 * 승인 처리 
	 ******************************************************** */
	function fncConfirm(reqId, reqCnt, issueId) {
		if( confirm("승인하시겠습니까?") ) {
			var url = "<c:url value='/issue/IssueRequestConfirm.do'/>";
			var param = {
				reqId: reqId
				, reqSttus: '04'
				, reqCnt: reqCnt
				, issueId: issueId
			};
			$.post(url, param, function(data) {
				alert('승인되었습니다.');
				location.reload(true);
			});
		}
	}
	
	/* ********************************************************
	 * 반려 처리 
	 ******************************************************** */
	function fncReturn(reqId) {
		if( confirm("반려하시겠습니까?") ) {
			var url = "<c:url value='/issue/IssueRequestConfirm.do'/>";
			var param = {
				reqId: reqId
				, reqSttus: '03'
			};
			$.post(url, param, function(data) {
				alert('반려되었습니다.');
				location.reload(true);
			});
		}
	}
</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/issue/IssueRequestList.do'/>" method="get">
	<input type="hidden" name="reqId" />
	<input type="hidden" name="pageUnit" value="${issueRequestVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="<c:out value='${issueRequestVO.pageIndex}'/>">
	<input type="hidden" name="codeGb" value="${issueRequestVO.codeGb }" />
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>
			<c:choose>
				<c:when test="${issueRequestVO.codeGb eq 'SER' }">
					신청(인감,등본)
				</c:when>
				<c:otherwise>
					신청(기념품)
				</c:otherwise>
			</c:choose>
		</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="searchCondition">
				<option value="">전체</option>
				<c:forEach var="item" items="${issueList }">
					<option value="${item.issueId }" <c:if test="${param.searchCondition eq item.issueId }">selected</c:if>>${item.issueNm }</option>
				</c:forEach>
			</select> 
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${issueRequestVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnRegist();">등록</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${issueRequestVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${issueRequestVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${issueRequestVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${issueRequestVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${issueRequestVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50">
				<col class="widthauto">
				<col class="width70">
				<col class="width70">
				<col class="width100">
				<col class="width120">
			<c:if test="${author.indexOf('A') > -1 or author.indexOf('N') > -1 or author.indexOf('P') > -1 }">
				<col class="width120">
			</c:if>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>발급명</th>
					<th>신청개수</th>
					<th>신청자명</th>
					<th>상태</th>
					<th>신청일시</th>
				<c:if test="${author.indexOf('A') > -1 or author.indexOf('N') > -1 or author.indexOf('P') > -1}">
					<th></th>
				</c:if>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td><a href="#" onclick="fnDetail('${item.reqId}');">${item.issueNm }</a></td>
						<td>${item.reqCnt }</td>
						<td>${item.requesterNm }</td>
						<td>
							<c:choose>
								<c:when test="${item.reqSttus eq 02 }"><div class="btn_s bgcolor02">신청중</div></c:when>
								<c:when test="${item.reqSttus eq 03 }"><div class="btn_s bgcolor06">반려</div></c:when>
								<c:when test="${item.reqSttus eq 04 }"><div class="btn_s bgcolor07">신청완료</div></c:when>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${item.reqPnttm }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd HH:mm"/>
						</td>
						<c:if test="${author.indexOf('A') > -1 or author.indexOf('N') > -1 or author.indexOf('P') > -1}">
						<td>
							<c:if test="${item.reqSttus eq 02}">
								<button type="button" class="btn" onclick="fncConfirm('${item.reqId}', '${item.reqCnt }', '${item.issueId }');">승인</button>
								<button type="button" class="btn" onclick="fncReturn('${item.reqId}');">반려</button>
							</c:if>
						</td>
						</c:if>
					</tr>
				</c:forEach>
							
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty resultList}">
					<tr> 
						<td class="alignC" colspan="7">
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