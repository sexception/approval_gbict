<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />
<script>

	function fn_egov_searchList(pageNo) {
		document.frm.pageIndex.value = pageNo;
		document.frm.action = "<c:url value='/eplatform/gscc/context/companylist.do'/>";
		document.frm.submit();
	}
	
	function fn_egov_selectCompany(cname, ceo, fdate, cid) {
		document.subForm.pageIndex.value = 1;
		document.subForm.companynm.value = cname;
		document.subForm.ceo.value = ceo;
		document.subForm.startdate.value = fdate;
		document.subForm.cid.value = cid;
		document.subForm.action = "<c:url value='/eplatform/gscc/context/selectCompanyinfoView.do'/>";
		document.subForm.submit();
	}
	
	function fn_startWrite() {
		document.subForm.pageIndex.value = 1;
		document.subForm.action = "<c:url value='/eplatform/gscc/context/addTbCompanyinfoView.do'/>";
		document.subForm.submit();
	}
	
</script>
<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>기업편람</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
			<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">기업편람</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<!-- 전체 게시물 수와 쪽번호 -->
					<div class="fleft totalpage">
						총 : <span class="currentnum">${paginationInfo.totalRecordCount}</span>건, 쪽번호 : <span class="currentnum">${paginationInfo.currentPageNo}</span> / ${paginationInfo.totalPageCount}
					</div>
					<!-- //전체 게시물 수와 쪽번호 -->
					<!-- 게시판 상단 검색 -->
					<form name="frm" method="post" onSubmit="fn_egov_searchList('1'); return false;">
						<input name="pageIndex" type="hidden">
						<div class="bsch fright">
							<select name="searchCondition" class="width100" title="검색조건선택">
								<option value="0" <c:if test="${searchVO.searchCondition == '0'}">selected="selected"</c:if>>전체</option>
								<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>기업명</option>
								<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>대표자명</option>
							</select>
							<input type="text" name="searchKeyword" class="width230" placeholder="검색어 입력" value='<c:out value="${searchVO.searchKeyword}"/>'>
							<button type="button" class="btn02 bgcolor01" onclick="fn_egov_searchList('1');">검색</button>
						</div>
					</form>
					<!-- //게시판 상단 검색 -->
					<div class="space10"></div>
					<!-- 테이블 리스트 -->
					<table class="tablelist">
						<colgroup>
							<col class="width60">
							<col class="width350">
							<col class="width150">
							<col class="width120">
							<col class="width90">
						</colgroup>
						<thead>
							<tr>
								<th>번호</th>
								<th>기업명</th>
								<th>대표자명</th>
								<th>대표번호</th>
								<th>홈페이지</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="result" items="${resultList}" varStatus="status">
								<tr>
									<td>
										<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
									</td>
									<td class="textleft">
										<a href="#"
											onclick="fn_egov_selectCompany('<c:out value='${result.companynm}'/>', '<c:out value='${result.ceo}'/>', '<c:out value='${result.startdate}'/>', '<c:out value='${result.cid}'/>');" title="${result.companynm}">
											 <c:choose>
												<c:when test="${fn:length(result.companynm) > 25}">
													<c:out value="${fn:substring(result.companynm,0,25)}" />....
        							   			</c:when>
												<c:otherwise>
													<c:out value="${result.companynm}" />
												</c:otherwise>
											</c:choose>
										</a>
									</td>
									<td>
										<c:out value='${result.ceo}' />
									</td>
									<td>
										<c:out value='${result.firstTel}' />
									</td>
									<td>
										<c:if test="${not empty result.homepage}">
											<a href="<c:out value='${result.homepage}'/>" target="_blank"><i class="fa fa-external-link" aria-hidden="true"></i></a>
										</c:if>
									</td>
								</tr>
							</c:forEach>
							<!-- 등록된 데이터가 없을 경우 -->
							<c:if test="${empty resultList}">
								<tr class="nodata">
									<td colspan="5">등록된 내용이 없습니다.</td>
								</tr>
							</c:if>
							<!-- //등록된 데이터가 없을 경우 -->
						</tbody>
					</table>

					<form name="subForm" method="post">
						<input type="hidden" name="pageIndex" value="">
						<input type="hidden" name="companynm" value=""/>
						<input type="hidden" name="ceo" value=""/>
						<input type="hidden" name="startdate" value=""/>
						<input type="hidden" name="cid" value=""/>
					</form>
					<div class="pageNum">
						<ul class="pagination pagination-sm">
							<ui:pagination paginationInfo="${paginationInfo}" type="image" jsFunction="fn_egov_searchList" />
						</ul>
					</div>
					<!-- //페이수 최대 5개 -->
					<c:if test="${isAuth eq true}">
						<div class="btngroup fright">
							<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_startWrite()">등록</button>
						</div>
					</c:if>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />