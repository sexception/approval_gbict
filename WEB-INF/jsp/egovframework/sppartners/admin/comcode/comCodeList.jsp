<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu10" />

<script>

function searchkeydown(event) {
	if(event.keyCode == 13) { fncSearch(); };
}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공통코드관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
		</div>
		<div class="fr">
			<form id="listForm" name="listForm" action="">
				<select class="selectText width150" name="searchCondition">
					<option value="ALL" <c:if test="${comCodeVO.searchCondition eq 'ALL'}">selected</c:if>>전체</option>
					<option value="CODE" <c:if test="${comCodeVO.searchCondition eq 'CODE'}">selected</c:if>>코드ID</option>
					<option value="NAME" <c:if test="${comCodeVO.searchCondition eq 'NAME'}">selected</c:if>>코드명</option>
				</select>
				<input type="text" name="searchKeyword" class="inputText width200" placeholder="검색어 입력" value="${ComCodeVO.searchKeyword }" onkeydown="searchkeydown(this);"></input>
				<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
			</form>
		</div>
	</div>
	<div class="subcontents">
		<table class="table_list">
			<colgroup>
				<col class="width70">
				<col class="width100">
				<col class="width100">
				<col class="width100">
				<col class="width200">
				<col class="width100">
			</colgroup>
			<thead>
				<tr>
					<th>코드ID</th>
					<th>코드ID명</th>
					<th>코드</th>
					<th>코드명</th>
					<th>사용여부</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="code" items="${codeDetailList}">
				<tr>
					<td>${code.codeId}</td>
					<td>${code.codeIdNm}</td>
					<td>${code.code}</td>
					<td><a href="#" codeId="${code.codeId}" code="${code.code}">${code.codeNm}</a></td>
					<td>${code.useAt}</td>
				</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">

	</div>
</div>
<!-- //컨텐츠영역 -->

<script>
(function() {
	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		location.href = '<c:url value="/admin/comcode/insertViewComCodeDetail.do" />';
	});

	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		$('#listForm').attr('action', '<c:url value="/admin/comcode/ComCodeDetailList.do" />');
		$('#listForm').submit();
	});

	/* 상세보기 클릭 */
	$('.table_list a').click(function() {
		var codeId = $(this).attr('codeId');
		var code = $(this).attr('code');
		var param = '?codeId=' + codeId;
		param += '&code=' + code;
		location.href = '${pageContext.request.contextPath}' + '/admin/comcode/selectComCodeDetail.do' + param;
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />