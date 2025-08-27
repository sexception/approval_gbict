<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("author", user.getAuthor());
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공용자산관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<form name="listForm" action="<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>" method="post">
				<select class="selectText fl width150" name="searchCondition">
					<option value="ALL" <c:if test="${cmnuseAssetsVO.searchCondition eq 'ALL'}">selected</c:if>>전체</option>
					<option value="CODE" <c:if test="${cmnuseAssetsVO.searchCondition eq 'CODE'}">selected</c:if>>자산코드</option>
					<option value="NAME" <c:if test="${cmnuseAssetsVO.searchCondition eq 'NAME'}">selected</c:if>>자산명</option>
				</select>
				<input type="hidden" name="cmnuseassetsId" />
				<input type="hidden" name="pageUnit" value="${cmnuseAssetsVO.pageUnit}" />
				<input type="hidden" name="pageIndex" value="${cmnuseAssetsVO.pageIndex}">
				<input type="text" class="inputText fl width200" name="searchKeyword" placeholder="검색어 입력"  onkeydown="javascript:fncSearchEnter()" value="${cmnuseAssetsVO.searchKeyword}"/>
				<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
			</form>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
			<button type="button" class="btn_search width120 bgcolor13 excel">엑셀파일로저장</button>
		</div>
	</div>
	
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
			<div class="page"> 목록 
				<a href="#" onclick="fncPageUnit(20);" <c:if test="${cmnuseAssetsVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${cmnuseAssetsVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${cmnuseAssetsVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${cmnuseAssetsVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${cmnuseAssetsVO.pageUnit eq 100 }">class="actived"</c:if>>100</a> 
			</div>
		</div>
	<table class="table_list" style="table-layout:fixed">
		<colgroup>
			<col class="width50"/>
			<col class="width100"/>
			<col class="widthauto"/>
			<col class="width150"/>
			<col class="width120"/>
		</colgroup>
		<thead>
			<tr>
				<th>번호</th>
				<th>자산코드</th>
				<th>자산명</th>
				<th>소유부서</th>
				<th>등록일</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="cmnuseAssets" items="${cmnuseAssetsList}" varStatus="status">
			<tr>
				<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
				<td><c:out value="${cmnuseAssets.assetsCode}"/></td>
				<td class="alignL">
					<a href="#" cmnuseassetsId="${cmnuseAssets.cmnuseassetsId}">${cmnuseAssets.assetsNm}</a>
				</td>
				<td class="lt_text3" nowrap><c:out value="${cmnuseAssets.manageDeptNm}"/></td>
				<td class="lt_text3" nowrap>
					<fmt:parseDate var="dateString" value="${cmnuseAssets.frstRegistPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
					<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
				</td>
			</tr>
		</c:forEach>
		<c:if test="${empty cmnuseAssetsList}">
			<tr><td colspan="5">데이터가 없습니다.</td></tr>
		</c:if>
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

	<form name="excelForm" action="<c:url value='/sppartners/cmnuse/assets/cmnuAssetsExcel.do'/>"></form>
	<iframe id="hidden" name="hiddenifr" src="" class="displaynone"></iframe>
</div>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
<script type="text/javascript">
/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>";
   	document.listForm.submit();
}

(function() {
	
	/* 권한에 따라 버튼 보이기 */
	var author = '${author}';
	if (author.indexOf('A') < 0 && author.indexOf('E') < 0) {
		$('.topbtngroup .fl button').hide();
	} 
	
	/* 공용자산 상세조회 */
	$('.table_list').on('click', 'a', function() {
		var cmnuseassetsId = $(this).attr('cmnuseassetsId');
		$('[name=cmnuseassetsId]').val(cmnuseassetsId);
		$('[name=listForm]').attr('action', "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssets.do'/>");
		$('[name=listForm]').submit();
	});

	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		location.href = "<c:url value='/sppartners/cmnuse/assets/insertViewCmnuseAssets.do'/>";
	});

	/* 엑셀 버튼 클릭 */
	$('.excel').click(function() {
		var $form = $('[name=excelForm]');
		$form.target = 'hiddenifr';
		$form.submit();
	});

	/* 조회 버튼 클릭 */
	$('.search').click(function() {
		selectCmnuseAssetsList();
	});
// 	$('[name=searchKeyword]').keypress(function(key) {
// 		if (key.keyCode == 13){
// 			selectCmnuseAssetsList();
// 		}
// 	});

	function selectCmnuseAssetsList() {
		var searchKeyword = $('[name=searchKeyword]').val();
		var param = $('[name=listForm]').serialize();
		var url = "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do?'/>" + param;
		location.href = url;
	}
})();

// 게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>";
	document.listForm.submit();
}

// 페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />