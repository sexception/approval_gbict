<%@page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@page import="java.util.List"%>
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
		<h2>휴가 등록 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form name="listForm" action="<c:url value='/sppartners/vacation/list.do'/>" method="post">
			<input type="hidden" name="pageUnit" value="${vcatnCreatVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${vcatnCreatVO.pageIndex}">
			<input type="hidden" name="vcatnUseId" value="">
			<input type="hidden" name="vcatnBgnde" />
			<input type="hidden" name="vcatnEndde" />
			<input type="hidden" name="esntlId" />
			<input type="hidden" name="userNm" />
			<input type="hidden" name="codeNm" />
			<textarea name="vcatnDc" style="display:none"></textarea>
		<div class="fl">
			<select class="selectText fl width150" name="searchYear">
				<option value="0" >년도</option>
				<option value="${nowYear-3}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-3 }">selected</c:if>>${nowYear-3}년</option>
				<option value="${nowYear-2}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-2 }">selected</c:if>>${nowYear-2}년</option>
				<option value="${nowYear-1}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-1 }">selected</c:if>>${nowYear-1}년</option>
				<option value="${nowYear}" <c:if test="${vcatnCreatVO.searchYear eq nowYear }">selected</c:if>>${nowYear}년</option>
				<option value="${nowYear+1}" <c:if test="${vcatnCreatVO.searchYear eq nowYear+1 }">selected</c:if>>${nowYear+1}년</option>
			</select>
			<select class="selectText fl width150" name="searchMonth">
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
			<select class="selectText fl width150" name="searchCode">
				<option value="0">휴가 구분</option>
				<option value="전일" <c:if test="${vcatnCreatVO.searchCode eq '전일' }">selected</c:if>>전일</option>
				<option value="반일(오전)" <c:if test="${vcatnCreatVO.searchCode eq '반일(오전)' }">selected</c:if>>반일(오전)</option>
				<option value="반일(오후)" <c:if test="${vcatnCreatVO.searchCode eq '반일(오후)' }">selected</c:if>>반일(오후)</option>
				<option value="공가" <c:if test="${vcatnCreatVO.searchCode eq '공가' }">selected</c:if>>공가</option>
				<option value="특별휴가" <c:if test="${vcatnCreatVO.searchCode eq '특별휴가' }">selected</c:if>>특별휴가</option>
				<option value="대체휴가" <c:if test="${vcatnCreatVO.searchCode eq '대체휴가' }">selected</c:if>>대체휴가</option>
				<option value="병가" <c:if test="${vcatnCreatVO.searchCode eq '병가' }">selected</c:if>>병가</option>
				<option value="기타" <c:if test="${vcatnCreatVO.searchCode eq '기타' }">selected</c:if>>기타</option>
			</select>
			<input type="text" class="inputText fl width200" name="searchKeyword" value="${vcatnCreatVO.searchKeyword }" placeholder="검색어 입력"/>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
		<div class="fr">
			<c:if test="${author.indexOf('A') > -1 or author.indexOf('F') > -1}">
				<button type="button" class="btn_search width110 bgcolor13 xls">엑셀파일저장</button>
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
				<col class="width100"/>
				<col class="width130"/>
				<col class="width130"/>
				<col class="widthauto"/>
				<col class="width50"/>
				<col class="width70"/>
				<col class="width130"/>
				<col class="width130"/>
				<col class="width300"/>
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
					<th>승인일</th>
					<th>결재</th>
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
									<c:set var="codeNm" value="${vcatnSeCodeInfo.codeNm }"></c:set>
									${vcatnSeCodeInfo.codeNm }
								</c:if>
							</c:forEach>
						</td>
						<td>
							${vcatnUseInfo.vcatnUseDaycnt}
						</td>
						<td class="userlist">
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U' && (vcatnUseInfo.esntlId == uniqId || vcatnUseInfo.sanctnerId == uniqId)}">
									<a href="#" cancelGb="U" vcatnUseId="${vcatnUseInfo.vcatnUseId}" >${vcatnUseInfo.orgnztNm} - ${vcatnUseInfo.userNm}</a>
								</c:when>
								<c:otherwise>
									${vcatnUseInfo.orgnztNm} - ${vcatnUseInfo.userNm}
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.firstRegistPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString}" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<fmt:parseDate var="dateString2" value="${vcatnUseInfo.sanctnPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString2}" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U' }">
									<c:choose>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '02'}">
											<c:set var="sanctnSttusNm" value="결재승인"></c:set>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '03'}">
											<c:set var="sanctnSttusNm" value="반려"></c:set>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '04'}">
											<c:set var="sanctnSttusNm" value="최종승인"></c:set>
										</c:when>
									</c:choose>
								</c:when>
								<c:otherwise>
									<c:choose>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '02' }">
											<c:set var="sanctnSttusNm" value="취소승인"></c:set>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '03'}">
											<c:set var="sanctnSttusNm" value="취소반려"></c:set>
										</c:when>
										<c:when test="${vcatnUseInfo.sanctnSttus eq '04'}">
											<c:set var="sanctnSttusNm" value="취소승인"></c:set>
										</c:when>
									</c:choose>
								</c:otherwise>
							</c:choose>
							
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U' && (vcatnUseInfo.sanctnSttus != '04' && vcatnUseInfo.sanctnSttus != '03')}">
									<button type="button" class="btn_search width80 bgcolor13 procs"
										cancelGb="${vcatnUseInfo.cancelGb}"
										vcatnUseId="${vcatnUseInfo.vcatnUseId}"
										vcatnBgnde="${vcatnUseInfo.vcatnBgnde}"
										vcatnEndde="${vcatnUseInfo.vcatnEndde}"
										esntlId="${vcatnUseInfo.esntlId}"
										userNm="${vcatnUseInfo.userNm}"
										codeNm="${codeNm}"
										sanctnSttus="${vcatnUseInfo.sanctnSttus}">${sanctnSttusNm}</button>
				
									<c:if test="${(vcatnUseInfo.sanctnSttus eq '02')}">
									<button type="button" class="btn_search width80 bgcolor13 return"
										cancelGb="${vcatnUseInfo.cancelGb}"
										vcatnUseId="${vcatnUseInfo.vcatnUseId}"
										vcatnBgnde="${vcatnUseInfo.vcatnBgnde}"
										vcatnEndde="${vcatnUseInfo.vcatnEndde}"
										esntlId="${vcatnUseInfo.esntlId}"
										userNm="${vcatnUseInfo.userNm}"
										codeNm="${codeNm}"
										sanctnSttus="${vcatnUseInfo.sanctnSttus}">반려</button>
									</c:if>
								</c:when>
								<c:otherwise>
								<jsp:useBean id="today" class="java.util.Date" />
								<fmt:formatDate value="${today}" pattern="yyyy.MM.dd" var="start"/>
								<fmt:parseDate var="dateString" value="${vcatnUseInfo.vcatnBgnde}" pattern="yyyyMMdd"/>
								<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd" var="bgnde"/>
									<c:choose>
										<c:when test="${bgnde > start  && (vcatnUseInfo.sanctnSttus != '04' && vcatnUseInfo.sanctnSttus != '03')}">
											<button type="button" class="btn_search width80 bgcolor13 procs"
												cancelGb="${vcatnUseInfo.cancelGb}"
												vcatnUseId="${vcatnUseInfo.vcatnUseId}"
												vcatnBgnde="${vcatnUseInfo.vcatnBgnde}"
												vcatnEndde="${vcatnUseInfo.vcatnEndde}"
												esntlId="${vcatnUseInfo.esntlId}"
												userNm="${vcatnUseInfo.userNm}"
												codeNm="${codeNm}"
												sanctnSttus="${vcatnUseInfo.sanctnSttus}">${sanctnSttusNm}</button>
						
											<c:if test="${(vcatnUseInfo.sanctnSttus eq '02')}">
											<button type="button" class="btn_search width80 bgcolor13 return"
												cancelGb="${vcatnUseInfo.cancelGb}"
												vcatnUseId="${vcatnUseInfo.vcatnUseId}"
												vcatnBgnde="${vcatnUseInfo.vcatnBgnde}"
												vcatnEndde="${vcatnUseInfo.vcatnEndde}"
												esntlId="${vcatnUseInfo.esntlId}"
												userNm="${vcatnUseInfo.userNm}"
												codeNm="${codeNm}"
												sanctnSttus="${vcatnUseInfo.sanctnSttus}">반려</button>
											</c:if>
										</c:when>
										<c:otherwise>
											-
										</c:otherwise>
									</c:choose>
								</c:otherwise>
							</c:choose>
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
var uniqId = '${uniqId}';
var author = '${author}';

(function() {
	/* 엑셀파일저장 버튼 클릭 */
	$('.xls').click(function() {
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/vacation/excel.do"/>');
		$('[name=listForm]').submit();
	});
})();

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/vacation/list.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/vacation/list.do'/>";
	document.listForm.submit();
}
</script>

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/vacation/vacation.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />