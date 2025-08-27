<%@page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@page import="java.util.List"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="egovframework.rte.fdl.string.EgovDateUtil"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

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

	int year = EgovDateUtil.getCurrentYearAsInt();
	pageContext.setAttribute("year", year);
%>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>당직 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" id="listForm" action="<c:url value=''/>" method="post">
		<input type="hidden" name="pageUnit" value="${bndtVO.pageUnit}">
		<input type="hidden" name="pageIndex" value="${bndtVO.pageIndex}">
		<div class="fl">
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${bndtVO.searchCondition eq '0'}">selected</c:if>>전체</option>
				<option value="1" <c:if test="${bndtVO.searchCondition eq '1'}">selected</c:if>>당직 날짜</option>
				<option value="2" <c:if test="${bndtVO.searchCondition eq '2'}">selected</c:if>>당직자</option>
				<option value="3" <c:if test="${bndtVO.searchCondition eq '3'}">selected</c:if>>수행자</option>
			</select>

			<select class="selectText fl width150" name="searchYear" style="display: none;">
				<option value="${year - 5}" <c:if test="${bndtVO.searchYear eq (year - 5)}">selected</c:if>>${year - 5}년</option>
				<option value="${year - 4}" <c:if test="${bndtVO.searchYear eq (year - 4)}">selected</c:if>>${year - 4}년</option>
				<option value="${year - 3}" <c:if test="${bndtVO.searchYear eq (year - 3)}">selected</c:if>>${year - 3}년</option>
				<option value="${year - 2}" <c:if test="${bndtVO.searchYear eq (year - 2)}">selected</c:if>>${year - 2}년</option>
				<option value="${year - 1}" <c:if test="${bndtVO.searchYear eq (year - 1)}">selected</c:if>>${year - 1}년</option>
				<option value="${year}" <c:if test="${bndtVO.searchYear eq year}">selected</c:if>>${year}년</option>
				<option value="${year + 1}" <c:if test="${bndtVO.searchYear eq (year + 1)}">selected</c:if>>${year + 1}년</option>
				<option value="${year + 2}" <c:if test="${bndtVO.searchYear eq (year + 2)}">selected</c:if>>${year + 2}년</option>
			</select>
			<select class="selectText fl width150" name="searchMonth" style="display: none;">
				<option value="01" <c:if test="${bndtVO.searchMonth eq '01'}">selected</c:if>>1월</option>
				<option value="02" <c:if test="${bndtVO.searchMonth eq '02'}">selected</c:if>>2월</option>
				<option value="03" <c:if test="${bndtVO.searchMonth eq '03'}">selected</c:if>>3월</option>
				<option value="04" <c:if test="${bndtVO.searchMonth eq '04'}">selected</c:if>>4월</option>
				<option value="05" <c:if test="${bndtVO.searchMonth eq '05'}">selected</c:if>>5월</option>
				<option value="06" <c:if test="${bndtVO.searchMonth eq '06'}">selected</c:if>>6월</option>
				<option value="07" <c:if test="${bndtVO.searchMonth eq '07'}">selected</c:if>>7월</option>
				<option value="08" <c:if test="${bndtVO.searchMonth eq '08'}">selected</c:if>>8월</option>
				<option value="09" <c:if test="${bndtVO.searchMonth eq '09'}">selected</c:if>>9월</option>
				<option value="10" <c:if test="${bndtVO.searchMonth eq '10'}">selected</c:if>>10월</option>
				<option value="11" <c:if test="${bndtVO.searchMonth eq '11'}">selected</c:if>>11월</option>
				<option value="12" <c:if test="${bndtVO.searchMonth eq '12'}">selected</c:if>>12월</option>
			</select>

			<input type="text" class="inputText width200" name="searchKeyword" placeholder="검색어 입력" onkeydown="javascript:fncSearchEnter();" value="${bndtVO.searchKeyword}"/>

			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width120 bgcolor13 excel">엑셀다운로드</button>
			<c:if test="${author.indexOf('Q') > -1 || author.indexOf('A') > -1}">
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
			</c:if>
		</div>
		</form>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
		<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
		<div class="page"> 목록 
			<a href="#" onclick="fncPageUnit(20);" <c:if test="${bndtVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
			| <a href="#" onclick="fncPageUnit(40);" <c:if test="${bndtVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
			| <a href="#" onclick="fncPageUnit(60);" <c:if test="${bndtVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
			| <a href="#" onclick="fncPageUnit(80);" <c:if test="${bndtVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
			| <a href="#" onclick="fncPageUnit(100);" <c:if test="${bndtVO.pageUnit eq 100 }">class="actived"</c:if>>100</a></div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width120">
				<col class="width100"><!-- 결재상태 -->
				<col class="width70">
				<col class="width70"><!-- 제목 -->
				<col class="width100"><!-- 상신일 -->
				<col class="widthauto">
			</colgroup>
		<thead>
			<tr>
				<th>당직날짜</th>
				<th>결재상태</th>
				<th>당직자</th>
				<th>수행자</th>
				<th>결재</th>
				<th>비고</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="bndt" items="${bndtList}">
			<tr>
				<td>
					<a href="#" bndtId="${bndt.bndtId}">${bndt.dtycmmndDate}</a>
				</td>
				<td>
					<c:if test="${bndt.sanctnSttus eq 0}">당직명령</c:if>
					<c:if test="${bndt.sanctnSttus eq 1}">결재요청</c:if>
					<c:if test="${bndt.sanctnSttus eq 2}">담당자승인</c:if>
					<c:if test="${bndt.sanctnSttus eq 3}">결재자승인</c:if>
				</td>
				<td>${bndt.dtycmmndUserNm}</td>
				<td>${bndt.excUserNm}</td>
				<td>
					<c:if test="${bndt.sanctnSttus eq 0}">
					<c:set var="sanctnSttusNm" value="수행자 지정"></c:set>
					</c:if>
					<c:if test="${bndt.sanctnSttus eq 1}">
					<c:set var="sanctnSttusNm" value="담당자 승인"></c:set>
					</c:if>
					<c:if test="${bndt.sanctnSttus eq 2}">
					<c:set var="sanctnSttusNm" value="부서장 승인"></c:set>
					</c:if>
					<c:if test="${bndt.sanctnSttus eq 3}">
					<c:set var="sanctnSttusNm" value="결재완료"></c:set>
					</c:if>

					<button type="button" class="btn_search width80 bgcolor13 procs"
						bndtId="${bndt.bndtId}"
						dtycmmndDate="${bndt.dtycmmndDate}"
						dtycmmndUserId="${bndt.dtycmmndUserId}"
						charger="${bndt.charger}"
						sanctnSttus="${bndt.sanctnSttus}">${sanctnSttusNm}</button>

					<c:if test="${(bndt.sanctnSttus eq 1) or (bndt.sanctnSttus eq 2)}">
					<button type="button" class="btn_search width80 bgcolor13 return"
						bndtId="${bndt.bndtId}"
						charger="${bndt.charger}"
						sanctnSttus="${bndt.sanctnSttus}">반려</button>
					</c:if>
				</td>
				<td class="textcenteralign">${bndt.rm}</td>
			</tr>
			</c:forEach>
	
			<c:if test="${empty bndtList}">
			<tr>
				<td colspan="6" class="alignC">데이터가 없습니다.</td>
			</tr>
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
</div>

<iframe id="hidden" name="hiddenifr" src="" style="display:none;"></iframe>

<script>
var uniqId = '${uniqId}';
var author = '${author}';

function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
	document.listForm.pageUnit.value = 20;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/bndt/list.do'/>";
	document.listForm.submit();
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/bndt/list.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/bndt/list.do'/>";
	document.listForm.submit();
}

$(document).ready(function() {
	var searchCondition = '${bndtVO.searchCondition}';
	if (searchCondition == 1) {
		$('[name=searchYear]').show();
		$('[name=searchMonth]').show();
		$('[name=searchKeyword]').hide();
	} else {
		$('[name=searchYear]').hide();
		$('[name=searchMonth]').hide();
		$('[name=searchKeyword]').show();
	}
});
</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/bndt/bndt.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />

