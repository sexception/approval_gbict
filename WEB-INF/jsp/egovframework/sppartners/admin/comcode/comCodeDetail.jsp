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

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공통코드관리 상세</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 updt">수정</button>
			<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
	</div>

	<div class="subcontents">
		<input type="hidden" id="codeId" value="${comCodeVO.codeId}" />
		<input type="hidden" id="code" value="${comCodeVO.code}" />
		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>코드 ID명</th>
					<td>${comCodeVO.codeIdNm}</td>
				</tr>
				<tr>
					<th>코드</th>
					<td>${comCodeVO.code}</td>
				</tr>
				<tr>
					<th>코드명</th>
					<td>${comCodeVO.codeNm}</td>
				</tr>
				<tr>
					<th>코드설명</th>
					<td>${comCodeVO.codeDc}</td>
				</tr>
				<tr>
					<th>사용여부</th>
					<td>
						<select class="selectText fl width150">
							<option value="Y" <c:if test="${comCodeVO.useAt eq 'Y' }">selected</c:if>>Yes</option>
							<option value="N" <c:if test="${comCodeVO.useAt eq 'N' }">selected</c:if>>No</option>
							
						</select>
					</td>
				</tr>
			</tbody>
		</table>
	</div>

	 <div class="bottombtngroup">

	</div> 
</div>
<!-- //컨텐츠영역 -->

<script>
(function() {
	/* 수정버튼 클릭 */
	$('.updt').click(function() {
		var codeId = $('#codeId').val();
		var code = $('#code').val();
		var param = '?codeId=' + codeId;
		param += '&code=' + code;
		location.href = '${pageContext.request.contextPath}' + '/admin/comcode/updateViewComCodeDetail.do' + param;
	});

	/* 삭제버튼 클릭 */
	$('.delete').click(function() {
		var codeId = $('#codeId').val();
		var code = $('#code').val();
		var param = '?codeId=' + codeId;
		param += '&code=' + code;
		location.href = '${pageContext.request.contextPath}' + '/admin/comcode/deleteComCodeDetail.do' + param;
	});

	/* 목록버튼 클릭 */
	$('.list').click(function() {
		location.href = '<c:url value="/admin/comcode/ComCodeDetailList.do" />';
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />