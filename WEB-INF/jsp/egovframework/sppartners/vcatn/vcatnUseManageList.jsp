<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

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
		<h2>휴가 등록 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${vcatnCreatVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${vcatnCreatVO.pageIndex}">
			<input type="hidden" name="vcatnUseId" value="">
		<div class="fl">
			<select class="selectText width100" name="searchYear">
				<option value="0" >년도</option>
				<option value="${nowYear-3}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-3 }">selected</c:if>>${nowYear-3}년</option>
				<option value="${nowYear-2}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-2 }">selected</c:if>>${nowYear-2}년</option>
				<option value="${nowYear-1}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-1 }">selected</c:if>>${nowYear-1}년</option>
				<option value="${nowYear}" <c:if test="${vcatnCreatVO.searchYear eq nowYear }">selected</c:if>>${nowYear}년</option>
				<option value="${nowYear+1}" <c:if test="${vcatnCreatVO.searchYear eq nowYear+1 }">selected</c:if>>${nowYear+1}년</option>
			</select>
			<select class="selectText width100" name="searchMonth">
				<option value="0">월</option>
				<option value="01" <c:if test="${vcatnCreatVO.searchMonth eq '01' }">selected</c:if>>1월</option>
				<option value="02" <c:if test="${vcatnCreatVO.searchMonth eq '02' }">selected</c:if>>2월</option>
				<option value="03" <c:if test="${vcatnCreatVO.searchMonth eq '03' }">selected</c:if>>3월</option>
				<option value="04" <c:if test="${vcatnCreatVO.searchMonth eq '04' }">selected</c:if>>4월</option>
				<option value="05" <c:if test="${vcatnCreatVO.searchMonth eq '05' }">selected</c:if>>5월</option>
				<option value="06" <c:if test="${vcatnCreatVO.searchMonth eq '06' }">selected</c:if>>6월</option>
				<option value="07" <c:if test="${vcatnCreatVO.searchMonth eq '07' }">selected</c:if>>7월</option>
				<option value="08" <c:if test="${vcatnCreatVO.searchMonth eq '08' }">selected</c:if>>8월</option>
				<option value="09" <c:if test="${vcatnCreatVO.searchMonth eq '09' }">selected</c:if>>9월</option>
				<option value="10" <c:if test="${vcatnCreatVO.searchMonth eq '10' }">selected</c:if>>10월</option>
				<option value="11" <c:if test="${vcatnCreatVO.searchMonth eq '11' }">selected</c:if>>11월</option>
				<option value="12" <c:if test="${vcatnCreatVO.searchMonth eq '12' }">selected</c:if>>12월</option>
			</select>
			<!-- <select class="selectText width100" name="searchCondition">
				<option value="0">전체</option>
				<option value="0">등록자</option>
			</select> -->
			<input type="text" class="inputText width200" name="searchKeyword" value="${vcatnCreatVO.searchKeyword }" placeholder="검색어 입력"/>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<c:if test="${author.indexOf('A') > -1 or author.indexOf('F') > -1}">
				<button type="button" class="btn_search width100 bgcolor13 xls">엑셀파일저장</button>
			</c:if>
			<button type="button" class="btn_search width80 bgcolor13 cancel">취소등록</button>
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
				<col class="width100"/>
				<col class="width100"/>
				<col class="width80"/>
				<col class="width50"/>
				<col class="width100"/>
				<col class="width100"/>
				<col class="width100"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>구분</th>
					<th>시작일</th>
					<th>종료일</th>
					<th>휴가 구분</th>
					<th>일수</th>
					<th>사용자</th>
					<th>신청일</th>
					<th>상태</th>
				</tr>
				<c:forEach var="vcatnUseInfo" items="${vcatnUseList }" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/>
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U'}">
									<div class="btn_s_c width90 bgcolor06">휴가신청</div>
								</c:when>
								<c:otherwise>
									<div class="btn_s_c width90 bgcolor09">취소신청</div>
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.vcatnBgnde}" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.vcatnEndde}" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<c:forEach var="vcatnSeCodeInfo" items="${vcatnSeCode }"  varStatus="status">
								<c:if test="${vcatnSeCodeInfo.code eq vcatnUseInfo.vcatnSe}">
									${vcatnSeCodeInfo.codeNm }
								</c:if>
							</c:forEach>
						</td>
						<td>
							${vcatnUseInfo.vcatnUseDaycnt}
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U'}">
									<a href="#" cancelGb="U" vcatnUseId="${vcatnUseInfo.vcatnUseId}" >${vcatnUseInfo.userNm}</a>
									<%-- <c:if test="${vcatnUseInfo.sanctnSttus ne 02}">${vcatnUseInfo.userNm}</c:if>
									<c:if test="${vcatnUseInfo.sanctnSttus eq 02}"><a href="#" cancelGb="U" vcatnUseId="${vcatnUseInfo.vcatnUseId}" >${vcatnUseInfo.userNm}</a></c:if> --%>
								</c:when>
								<c:otherwise>
									<a href="#" cancelGb="C" vcatnUseId="${vcatnUseInfo.vcatnUseId}" >${vcatnUseInfo.userNm}</a>
									<%-- <c:if test="${vcatnUseInfo.sanctnSttus ne 02}">${vcatnUseInfo.userNm}</c:if>
									<c:if test="${vcatnUseInfo.sanctnSttus eq 02}"><a href="#" cancelGb="C" vcatnUseId="${vcatnUseInfo.vcatnUseId}" >${vcatnUseInfo.userNm}</a></c:if> --%>
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.firstRegistPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString}" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U' }">
									<c:choose>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 02}">
											<div class="btn_s_c width90 bgcolor05">결재대기</div>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 03}">
											<div class="btn_s_c width90 bgcolor09">반려</div>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 04}">
											<div class="btn_s_c width90 bgcolor10">최종승인</div>
										</c:when>
									</c:choose>
								</c:when>
								<c:otherwise>
									<c:choose>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 02 }">
											<div class="btn_s_c width90 bgcolor05">취소대기</div>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 03}">
											<div class="btn_s_c width90 bgcolor09">취소반려</div>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq 04}">
											<div class="btn_s_c width90 bgcolor10">취소승인</div>
										</c:when>
									</c:choose>
								</c:otherwise>
							</c:choose>
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty vcatnUseList}">
					<tr>
						<td colspan="9">데이터가 없습니다.</td>
					</tr>
				</c:if>
			</thead>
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
	/* 취소 등록 */
	$('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/CancelVcatnUseRegistView.do'/>";
	});
	
	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/vcatnUseRegistView.do'/>";
	});

	/* 검색 버튼 클릭 */
	$('.search').click(fncSearchVcatn);
	
	/* 상세조회 */
	$('.tablelist').on('click', 'a', function() {
		var vcatnUseId = $(this).attr('vcatnUseId');
		$('[name=vcatnUseId]').val(vcatnUseId);
		if( $(this).attr('cancelGb') == 'U' ) {
			$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnUseView.do"/>');
		} else {
			$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatnCreat/CancelVcatnUseRegistView.do"/>');
		}
		$('[name=listForm]').submit();
	});
	
	function fncSearchVcatn() {
		location.href('<c:url value="/sppartners/vcatnCreat/selectVcatnUseManageList.do?"/>' +  $('[name=listForm]').serialize());
	}
	
	/* 엑셀파일저장 버튼 클릭 */
	$('.xls').click(function() {
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatn/excel.do"/>');
		$('[name=listForm]').submit();
	});
	
})();

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />