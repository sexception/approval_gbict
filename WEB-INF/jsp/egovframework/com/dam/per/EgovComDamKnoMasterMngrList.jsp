<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu03" />

<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<script type="text/javascript" language="javascript">

jQuery(document).ready(function(){
	jQuery("#allCheck").click(function() {
		if(jQuery("input:checkbox[id='allCheck']").is(":checked")==true)
			jQuery("input[name=knoId]:checkbox").each(function() {
				jQuery(this).prop("checked", true);
		});
		if(jQuery("input:checkbox[id='allCheck']").is(":checked")==false)
			jQuery("input[name=knoId]:checkbox").each(function() {
				jQuery(this).prop("checked", false);
		});
	});
});
/* ********************************************************
 * 일괄 삭제/복구/폐기 처리 함수 
 ******************************************************** */
function fnKnoListRemove(check){
	if(check == 1){
		var coment = "삭제하시겠습니까?";
	}
	else if(check == 2){
		var coment = "복구하시겠습니까?";
	}
	if (confirm(coment)) {
		var varForm			= document.all["listForm"];
		varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalListRemove.do'/>";
		varForm.submit();
	}
}
function fnKnoListDsuse(){
	if (confirm("폐기하시겠습니까?")) {
		var varForm			= document.all["listForm"];
		varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalListDsuse.do'/>";
		varForm.submit();
	}
}
/* ********************************************************
 * 초기화
 ******************************************************** */
function fnInit(){
}
/* ********************************************************
 * 페이징 처리 함수
 ******************************************************** */
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do'/>";
   	document.listForm.submit();
}
/* ********************************************************
 * 조회 처리 
 ******************************************************** */
function fnSearch(){
	document.listForm.pageIndex.value = 1;
   	document.listForm.submit();
}
/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do'/>";
   	document.listForm.submit();
}
/* ********************************************************
 * 개시물 건수 처리 
 ******************************************************** */
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do'/>";
	document.listForm.submit();
}
</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do'/>" method="post">
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit }" />
	<input type="hidden" name="knoListKind" value="${searchVO.knoListKind }"/>
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지식마스터(관리자모드)</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<select name="knoTypeCd" class="selectText fl width150">
					<option value=''>지식유형선택</option>
					<c:forEach var="codeResultList" items="${codeResultList}" varStatus="status">
						<option value="${codeResultList.knoTypeCd}" <c:if test="${searchVO.knoTypeCd eq codeResultList.knoTypeCd}">selected="selected"</c:if> <c:if test="${searchVO.knoTypeCd ne codeResultList.knoTypeCd}"> </c:if>  >${codeResultList.knoTypeNm}</option>
					</c:forEach>
				</select>
				<select name="searchCondition" class="selectText fl width150">
					<option value=''>검색범위선택</option>
					<option value='1' <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>지식명</option>
					<option value='2' <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>작성자</option>
					<option value='3' <c:if test="${searchVO.searchCondition == '3'}">selected="selected"</c:if>>태그</option>
				</select>
				<input type="text" name="searchKeyword" class="inputText fl width200" value="${searchVO.searchKeyword}"  onkeydown="javascript:fncSearchEnter();"  placeholder="검색어 입력" />
				<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnSearch();">검색</button>
			</div>
			<div class="fr">
				<c:if test="${param.knoListKind eq 12}">
					<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoListDsuse();">폐기</button>
					<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoListRemove(2);">복구</button>
				</c:if>
				<c:if test="${param.knoListKind eq 13}">
					<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoListRemove(1);">삭제</button>
				</c:if>
			</div>
		</div>
		<div class="subcontents">
			<ul class="tabmenu">
				<li <c:if test="${param.knoListKind eq 11}">class="actived"</c:if> ><a href="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind=11'/>">전체보기</a></li>
				<li <c:if test="${param.knoListKind eq 12}">class="actived"</c:if> ><a href="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind=12'/>">삭제목록</a></li>
				<li <c:if test="${param.knoListKind eq 13}">class="actived"</c:if> ><a href="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind=13'/>">신고목록</a></li>
			</ul>
			<div class="tabmenuline"></div>
			<div class="space10"></div>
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
					<c:if test="${param.knoListKind ne 11}"><col class="width50"></c:if>
					<col class="width50">
					<col class="width80">
					<col class="width100">
					<col class="widthauto">
					<col class="width80">
					<col class="width120">
				</colgroup>
				<thead>
					<tr>
						<c:if test="${param.knoListKind ne 11}">
							<th><input id="allCheck" type="checkbox"/></th>
						</c:if>
						<th>번호</th>
						<th>구분</th>
						<th>지식유형</th>
						<th>지식명</th>
						<th>작성자</th>
						<th>수집일자</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var ="resultInfo" items="${resultList}" varStatus="status">
						<tr>
							<c:if test="${param.knoListKind ne 11}">
								<td><input name="knoId" type="checkbox" value="${resultInfo.knoId}"/></td>
							</c:if>
							<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
							<td>
								<c:if test="${resultInfo.knoSe eq 'knoPersenal'}">지식공유</c:if>
								<c:if test="${resultInfo.knoSe eq 'knoQnA'}">지식요청</c:if>
							</td>
							<td>
								<c:set var="knoTypeCd" value="${fn:split(resultInfo.knoTypeCd,',')}"/>
								<c:forEach var="typeCd" items="${knoTypeCd}" varStatus="status">
									<c:forEach var="codeResultList" items="${codeResultList}" varStatus="status">
										<c:if test="${codeResultList.knoTypeCd eq typeCd}">
											${codeResultList.knoTypeNm}
										</c:if>
									</c:forEach>
								</c:forEach>
							</td>
							<td class="alignL">
								<span style="width:500px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left; display: block;">
								<c:if test="${resultInfo.knoSe eq 'knoPersenal'}"><a href="<c:url value='/dam/per/EgovComDamPersonal.do'/>?pageIndex=${searchVO.pageIndex}&amp;knoId=${resultInfo.knoId}&amp;knoListKind=${searchVO.knoListKind}">${resultInfo.knoNm}</a></c:if>
								<c:if test="${resultInfo.knoSe eq 'knoQnA'}"><a href="<c:url value='/dam/per/EgovComDamKnoQnA.do'/>?pageIndex=${searchVO.pageIndex}&amp;knoId=${resultInfo.knoId}&amp;knoListKind=${searchVO.knoListKind}">${resultInfo.knoNm}</a></c:if>
								</span>
							</td>
							<td>${resultInfo.userNm}</td>
							<td>
								<fmt:parseDate var="dateString" value="${resultInfo.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
								<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
							</td>
						</tr>
					</c:forEach>
					<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
					<c:if test="${fn:length(resultList) == 0}">
						<tr> 
							<td class="lt_text3" colspan="7">
								<spring:message code="common.nodata.msg" />
							</td>
						</tr>
					</c:if> 
				</tbody>
			</table>
		</div>
		<!-- //페이징 시작-->
		<div class="bottombtngroup">
			<div class="page_num">
				<ul class="pagination pagination-sm">
					<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
				</ul>
			</div>
		</div>
		<!-- //페이징 끝-->
	</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
