<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	
	pageContext.setAttribute("author", user.getAuthor());
%>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공용자산관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 update">수정</button>
			<button type="button" class="btn_search width50 bgcolor13 delete">삭제</button>
		</div>
	</div>
	
	<div class="subcontents" style="padding:10px;">
		<div class="space10"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>공용자산</h3>
		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>자산명</th>
					<td>${cmnuseAssets.assetsNm}</td>
				</tr>
				<tr>
					<th>자산코드</th>
					<td>${cmnuseAssets.assetsCode}</td>
				</tr>
				<tr>
					<th>소유부서</th>
					<td>${cmnuseAssets.manageDeptNm}</td>
				</tr>
			</tbody>
		</table>

		<div class="space10"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>공용자산현황</h3>
		<c:import url="/sppartners/cmnuse/assets/insertViewAssetsHist.do" charEncoding="utf-8">
			<c:param name="cmnuseassetsId" value="${cmnuseAssets.cmnuseassetsId}" />
		</c:import>
	</div>

	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn update">수정</button>
			<button type="button" class="btn delete">삭제</button>
		</div>
	</div> -->

	<form:form commandName="cmnuseAssets" name="cmnuseAssets" method="post" action="">
		<!-- 검색조건 유지 -->
		<input type="hidden" name="searchCondition" value="<c:out value='${cmnuseAssetsVO.searchCondition}'/>" >
		<input type="hidden" name="searchKeyword"   value="<c:out value='${cmnuseAssetsVO.searchKeyword}'/>" >
		<input type="hidden" name="pageIndex"       value="<c:out value='${cmnuseAssetsVO.pageIndex}'/>" >
		<input type="hidden" name="cmnuseassetsId"  value="<c:out value='${cmnuseAssetsVO.cmnuseassetsId}'/>">
	</form:form>

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {
	/* 수정 버튼 클릭 */
	$('.update').click(function() {
		var varFrom = document.getElementById("cmnuseAssets");
		varFrom.action = "<c:url value='/sppartners/cmnuse/assets/updateViewCmnuseAssets.do'/>";
		varFrom.submit();
	});

	/* 삭제 버튼 클릭 */
	$('.delete').click(function() {
		var varFrom = document.getElementById("cmnuseAssets");
		varFrom.action = "<c:url value='/sppartners/cmnuse/assets/deleteCmnuseAssets.do'/>";
		if (confirm('삭제하시겠습니까?')) {
			varFrom.submit();
		}
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		//location.href = "/sppartners/cmnuse/assets/selectCmnuseAssetsList.do?searchCondition=1";
		$('[name=cmnuseAssets]').attr('action', '<c:url value="/sppartners/cmnuse/assets/selectCmnuseAssetsList.do"/>');
		$('[name=cmnuseAssets]').submit();
	});
	
	/* 버튼 권한 체크 */
	if ('${author}'.indexOf('A') < 0 && '${author}'.indexOf('E') < 0) {
		$('.topbtngroup .fl').hide();
		//$('.bottombtngroup .fl').hide();
	}
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />

