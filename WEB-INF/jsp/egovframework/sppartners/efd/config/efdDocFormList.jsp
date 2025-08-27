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
  * @Class Name  : docFormList.jsp
  * @Description : docFormList 화면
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

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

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
		document.listForm.action = "<c:url value='/efd/config/DocFormList.do'/>";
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
		document.listForm.action = "<c:url value='/efd/config/DocFormRegistView.do' />";
		document.listForm.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fnDetail(id){
		document.listForm.action = "<c:url value='/efd/config/DocFormView.do'/>";
		document.listForm.docFormId.value = id;
	   	document.listForm.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.listForm.pageUnit.value = unit;
		document.listForm.pageIndex.value = 1;
		document.listForm.action = "<c:url value='/efd/config/DocFormList.do'/>";
	   	document.listForm.submit();
	}
</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/efd/config/DocFormList.do'/>" method="get">
	<input type="hidden" name="docFormId" />
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>문서양식관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="searchCondition">
				<option value='1' <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>양식명</option>
			</select> 
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${searchVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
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
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${searchVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${searchVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${searchVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${searchVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${searchVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50">
				<col class="widthauto">
				<col class="width120">
				<col class="width120">
				<col class="width120">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>양식명</th>
					<th>양식유형</th>
					<th>보존연한</th>
					<th>보안구분</th>
					<th>사용여부</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td class="alignL"><a href="#" onclick="fnDetail('${item.docFormId}');">${item.formSj }</a></td>
						<td>${item.formTyNm }</td>
						<td>
							<c:choose>
								<c:when test="${item.prsrvTrm == 99}">영구</c:when>
								<c:otherwise>${item.prsrvTrm }&nbsp;년</c:otherwise>
							</c:choose>
						</td>
						<td>
							<c:if test="${item.scrtyAt eq 'Y'}">공개</c:if>
							<c:if test="${item.scrtyAt eq 'N'}">비공개</c:if>
						</td>
						<td>
							<c:if test="${item.useAt == 'Y'}">사용</c:if>
					    	<c:if test="${item.useAt == 'N'}">미사용</c:if>
						</td>
					</tr>
				</c:forEach>
							
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty resultList}">
					<tr> 
						<td class="alignC" colspan="6">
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