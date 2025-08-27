<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 생성 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
			<form id="vcatnCreatVO" name="vcatnCreatVO" method="post" action="<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>">
				<!-- 검색조건 유지 -->
				<input type="hidden" name="searchCondition" value="<c:out value='${vcatnCreatVO.searchCondition}'/>" >
				<input type="hidden" name="searchKeyword" value="<c:out value='${vcatnCreatVO.searchKeyword}'/>" >
				<input type="hidden" name="pageIndex" value="<c:out value='${vcatnCreatVO.pageIndex}'/>" >
				<input type="hidden" name="vcatnCreatId" value="<c:out value='${vcatnCreatVO.vcatnCreatId}'/>">
			</form>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 update">수정</button>
			<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
		</div>
	</div>

	<div class="subcontents">
		<div class="space10"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>휴가 생성 상세</h3>

		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>생성 휴가 일수</th>
					<td>${result.vcatnCreatDaycnt}</td>
				</tr>
				<tr>
					<th>업무 사용자</th>
					<td>${result.userNm}</td>
				</tr>
				<tr>
					<th>생성년도</th>
					<td>${result.creatYear}</td>
				</tr>
				<tr>
					<th>생성 휴가 구분</th>
					<td>
						<c:if test="${result.vcatnCreatSe eq 'REGULAR'}">정기생성휴가</c:if>
						<c:if test="${result.vcatnCreatSe eq 'SPECIAL'}">대체생성휴가</c:if>
						<c:if test="${result.vcatnCreatSe eq 'YEARBEFORE'}">이월생성휴가</c:if>
						<c:if test="${vcatnCreat.vcatnCreatSe eq 'ETC'}">기타휴가</c:if>
					</td>
				</tr>
			</tbody>
		</table>
	</div>

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		$('#vcatnCreatVO').submit();
	});

	/* 수정 버튼 클릭 */
	$('.update').click(function() {
		$('#vcatnCreatVO').attr('action', '<c:url value="/sppartners/vcatnCreat/updateViewVcatnCreat.do"/>');
		$('#vcatnCreatVO').submit();
	});

	/* 삭제 버튼 클릭 */
	$('.delete').click(function() {
		if (confirm('삭제하시겠습니까?')) {
			$('#vcatnCreatVO').attr('action', '<c:url value="/sppartners/vcatnCreat/deleteVcatnCreat.do"/>');
			$('#vcatnCreatVO').submit();
		}
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />