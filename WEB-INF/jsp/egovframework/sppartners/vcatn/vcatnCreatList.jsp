<%@page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@page import="java.util.List"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO loginVO = (LoginVO) session.getAttribute("loginVO");
	List<AdbCts> adbCtsList = loginVO.getAdbCtsList();
	StringBuffer sb = new StringBuffer();
	for (AdbCts adbCts : adbCtsList) {
		sb.append(adbCts.getCtsEsntlId()).append(",");
	}
	pageContext.setAttribute("author", loginVO.getAuthor());
	pageContext.setAttribute("uniqId", loginVO.getUniqId());
	pageContext.setAttribute("adbCtsList", sb.toString());
%>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 생성 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/sppartners/vcatnCreat/selectCmnuseAssets.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${vcatnCreatVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${vcatnCreatVO.pageIndex}">
			<input type="hidden" name="vcatnCreatId" value="">
		<div class="fl">
			<select class="selectText fl width150" name="searchVcatnCreatSe">
				<option value="0" <c:if test="${vcatnCreatVO.searchVcatnCreatSe eq '0'}"></c:if>>전체</option>
				<c:forEach var="vcatnCreatSeInfo" items="${vcatnCreatSe }" varStatus="status">
					<option value="${vcatnCreatSeInfo.code}" <c:if test="${vcatnCreatVO.searchVcatnCreatSe eq vcatnCreatSeInfo.code}">selected</c:if> <c:if test="${vcatnCreatVO.searchVcatnCreatSe ne vcatnCreatSeInfo.code}"></c:if> >${vcatnCreatSeInfo.codeNm }</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${vcatnCreatVO.searchCondition eq '0'}">selected</c:if>>전체</option>
				<option value="1" <c:if test="${vcatnCreatVO.searchCondition eq '1'}">selected</c:if>>업무사용자</option>
				<option value="2" <c:if test="${vcatnCreatVO.searchCondition eq '2'}">selected</c:if>>생성년도</option>
			</select>
			<input type="text" class="inputText fl width200" name="searchKeyword" placeholder="검색어 입력" onkeydown="javascript:fncSearchEnter();" value="${vcatnCreatVO.searchKeyword}"/>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<c:if test="${author.indexOf('A') > -1 or author.indexOf('F') > -1}">
				<button type="button" class="btn_search width110 bgcolor13 xls">엑셀파일저장</button>
			</c:if>
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
		</div>
		</form>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
		<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
		<div class="page"> 목록 
			<a href="#" onclick="fncPageUnit(20);" <c:if test="${vcatnCreatVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
			| <a href="#" onclick="fncPageUnit(40);" <c:if test="${vcatnCreatVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
			| <a href="#" onclick="fncPageUnit(60);" <c:if test="${vcatnCreatVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
			| <a href="#" onclick="fncPageUnit(80);" <c:if test="${vcatnCreatVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
			| <a href="#" onclick="fncPageUnit(100);" <c:if test="${vcatnCreatVO.pageUnit eq 100 }">class="actived"</c:if>>100</a> </div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50"/>
				<col class="width70"/>
				<col class="width70"/>
				<col class="width100"/>
				<col class="width150"/>
				<col class="width150"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>생성휴가일수</th>
					<th>업무사용자</th>
					<th>생성년도</th>
					<th>생성휴가구분</th>
					<th>일수</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="vcatnCreat" items="${vcatnCreatList}" varStatus="status">
				<tr>
					<td rowspan="4"><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
					<td rowspan="4">${vcatnCreat.vcatnCreatDaycnt}</td>
					<td rowspan="4">
						<a href="#" vcatnCreatId="${vcatnCreat.vcatnCreatId}">${vcatnCreat.userNm}</a>
					</td>
					<td rowspan="4" style="border-right:1px solid #e5e5e5;">${vcatnCreat.creatYear}</td>
					<td style="border-right:1px solid #e5e5e5;">
						정기생성휴가<br>
					</td>
					<td>
						<c:choose>
							<c:when test="${vcatnCreat.regular != null}">
								${vcatnCreat.regular}<br>
							</c:when>
							<c:otherwise>
								0<br>
							</c:otherwise>
						</c:choose>
					</td>
				</tr>
				<tr>
				<td style="border-right:1px solid #e5e5e5;">대체생성휴가</td>
				<td><c:choose>
							<c:when test="${vcatnCreat.special != null}">
								${vcatnCreat.special}<br>
							</c:when>
							<c:otherwise>
								0<br>
							</c:otherwise>
						</c:choose></td>
				</tr>
				<tr>
					<td style="border-right:1px solid #e5e5e5;">이월생성휴가</td>
					<td><c:choose>
							<c:when test="${vcatnCreat.yearbefore != null}">
								${vcatnCreat.yearbefore}<br>
							</c:when>
							<c:otherwise>
								0<br>
							</c:otherwise>
						</c:choose></td>
				</tr>
				<tr>
				<td style="border-right:1px solid #e5e5e5;">기타휴가</td>
				<td><c:choose>
							<c:when test="${vcatnCreat.etc != null}">
								${vcatnCreat.etc}<br>
							</c:when>
							<c:otherwise>
								0<br>
							</c:otherwise>
						</c:choose></td>
				</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {
	/* 엑셀파일저장 버튼 클릭 */
	$('.xls').click(function() {
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatn/excel.do"/>');
		$('[name=listForm]').submit();
	});

	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/insertViewVcatnCreat.do'/>";
	});

	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		location.href('<c:url value="/sppartners/vcatnCreat/selectVcatnCreatList.do?"/>' +  $('[name=listForm]').serialize());
	});

	/* 상세조회 */
	$('.tablelist').on('click', 'a', function() {
		var vcatnCreatId = $(this).attr('vcatnCreatId');
		$('[name=vcatnCreatId]').val(vcatnCreatId);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatnCreat/selectVcatnCreat.do"/>');
		$('[name=listForm]').submit();
	});
})();
/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>";
   	document.listForm.submit();
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />