<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />
<%
	/*
	 * 날짜 : 20160810
	 * 작성자 : 채종욱
	 * 목적 : 지원사업관리 공고 리스트
	 * 변경내용 : 디자인 작성
	 * 
	 * 날짜 : 20160812
	 * 작성자 : 채종욱 
	 * 변경내용 : 게시글수, 현재 페이지, 총페이지 표시
	 *        페이징 처리 
	 *
	 * 날짜 : 20160815
	 * 작성자 : 채종욱 
	 * 변경내용 : 상태, 사업년도, 사업명, 모직시작일, 모집종료일, 당당자명,  등록일 
	 * 작업 필요한 내용 : 접수현황,
	 *
	 * 날짜 : 20160817
	 * 작성자 : 채종욱 
	 * 변경내용 : 날짜를 표현하기 위해 수정
	 *        VO 중  cmpt_input_sdate 을 Timestap에서 String으로 변경
	 *        Mysql의 Datetime 으로는 24시간제로 저장 
	 *		<fmt:formatDate	value="${result.cmpt_input_sdate}" pattern="yyyy.MM.dd HH:mm" />
	 *       pattern 중 시간 형태를 hh에서 HH로 변경
	 *
	 * 날짜 : 20160829
	 * 작성자 : 채종욱
	 * 변경내용 : <form>~</form>이 아래와 같이 걸려 있어 동작이 제대로 되지 않아 <form>을 상단, </form>을 하단으로 이동
	 * 변경전 내용:
	 *<form name="subForm" method="post">
	 *	<c:if test='${searchVO.pageTp eq "01"}'>
	 *	<select class="selectText width120">
	 *		<option>전체공고</option>
	 *		<option>모집공고</option>
	 *		<option>모집완료공고</option>
	 *	</select>
	 *</c:if>
	 *<select class="selectText width120">
	 *	<option>선택</option>
	 *	<option>사업연도</option>
	 *	<option>사업명</option>
	 *	<option>담당자</option>
	 *</select>
	 *<input type="text" class="inputText width200" placeholder="검색어 입력">
	 *<button type="button" class="btn">검색</button>
	 *</form>
	 *
	 * 날짜 : 20160830 
	 * 작성자 : 채종욱
	 * 변경내용 :
	 *  지원사업 진행, 완료 관리를 가는 함수 추가
	 *
	 * 날짜 : 20160831 
	 * 작성자 : 채종욱
	 * 변경내용 :
	 *  사업상태 코드화 변경
	 */
%>
<script type="text/javascript">
	function fn_egov_go_insert() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancWrite.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_detail(i) {
		document.subForm.bsnsPblanc.value = i;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancView.do'/>"
		document.subForm.submit();
	}

	function fnEgovGoTbSpmgTaskProgressManageList(i) {
		document.subForm.bsnsPblanc.value = i;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/progressive/tbSpmgTaskProgressManageList.do'/>"
		document.subForm.submit();
	}

	function fnEgovGoTbSpmgBudgetitemWrite(i) {
		document.subForm.bsnsPblanc.value = i;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/progressive/tbSpmgBudgetitemWrite.do'/>"
		document.subForm.submit();
	}

	/* 사업 성과 리스트 */
	function fnEgovGoTbSpmgRstlList(i) {
		document.subForm.bsnsPblanc.value = i
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/businessResult/tbSpmgRstlList.do'/>"
		document.subForm.submit();
	}

	/* 관련 자료 리스트 바로 가기*/
	function fnEgovGoTbSpmgSupbsnsrecsList(i) {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsList.do'/>";
		document.subForm.submit();
	}

	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.subForm.pageIndex.value = pageIndex;
		if (pageUnit)
			document.subForm.pageUnit.value = pageUnit;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>";
		document.subForm.submit();
	}
	
	function search(){
		document.subForm.pageIndex.value = 1;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>";
		document.subForm.submit();
	}
	
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<c:if test='${searchVO.pageTp eq "01"}'>
			<h2>지원사업공고 관리</h2>
		</c:if>
		<c:if test='${searchVO.pageTp eq "03"}'>
			<h2>지원사업진행 관리</h2>
		</c:if>
		<c:if test='${searchVO.pageTp eq "04"}'>
			<h2>지원사업완료 관리</h2>
		</c:if>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<c:if test='${searchVO.pageTp eq "01"}'>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
			</c:if>
		</div>
		<form name="subForm" method="post">
			<input type="hidden" name="bsnsPblanc" />
			<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
			<div class="fl">
				<c:if test='${searchVO.pageTp eq "01"}'>
					<select class="selectText width120" name="searchCondition">
						<option value="">전체공고</option>
						<option value="4" <c:if test="${searchVO.searchCondition == '4'}">selected="selected"</c:if>>모집공고</option>
						<option value="5" <c:if test="${searchVO.searchCondition == '5'}">selected="selected"</c:if>>모집완료공고</option>
					</select>
				</c:if>
				<select class="selectText width120" name="searchCondition2">
					<option value="0">선택</option>
					<option value="1" <c:if test="${searchVO.searchCondition2 == '1'}">selected="selected"</c:if>>사업연도</option>
					<option value="2" <c:if test="${searchVO.searchCondition2 == '2'}">selected="selected"</c:if>>사업명</option>
					<option value="3" <c:if test="${searchVO.searchCondition2 == '3'}">selected="selected"</c:if>>담당자</option>
				</select>
				<input type="text" class="inputText width200" placeholder="검색어 입력" name="searchKeyword" value="${searchVO.searchKeyword}">
				<button type="button" onclick="javascript:search();" class="btn">검색</button>
			</div>
		</form>
	</div>
	<div class="subcontents top110 calc160">
		<div class="boardinfo">
			<div class="fl">
				총&nbsp;:&nbsp;<strong><c:out value="${paginationInfo.totalRecordCount }" /></strong>건, 쪽번호&nbsp;:&nbsp;<strong><c:out value="${paginationInfo.currentPageNo }" /></strong> &nbsp;/&nbsp;
				<c:out value="${paginationInfo.totalPageCount }" />
			</div>
			<div class="page">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a>
				| <a href="#" onclick="fn_egov_select_noticeList(1, 40)"<c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a>
				| <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 100)"
					<c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width70">
				<c:if test='${searchVO.pageTp eq "01"}'>
					<col class="width80">
					<col class="width80">
					<col class="widthauto">
					<col class="width120">
					<col class="width120">
					<col class="width70">
					<col class="width80">
					<col class="width100">
				</c:if>
				<c:if test='${searchVO.pageTp ne "01"}'>
					<col class="width100">
					<col class="widthauto">
				</c:if>
				<c:if test='${searchVO.pageTp eq "03"}'>
					<col class="width160">
					<col class="width80">
					<col class="width80">
					<col class="width80">
				</c:if>
				<c:if test='${searchVO.pageTp eq "04"}'>
					<col class="width160">
					<col class="width60">
					<col class="width60">
					<col class="width60">
				</c:if>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<c:if test='${searchVO.pageTp eq "01"}'>
						<th>상태</th>
					</c:if>
					<th>사업연도</th>
					<th>사업명</th>
					<c:if test='${searchVO.pageTp eq "01"}'>
						<th>모집시작일</th>
						<th>모집종료일</th>
						<th>접수현황</th>
					</c:if>
					<c:if test='${searchVO.pageTp eq "01"}'>
						<th>담당자명</th>
						<th>등록일</th>
					</c:if>
					<c:if test='${searchVO.pageTp eq "03"}'>
						<th>사업기간</th>
						<th>예산항목</th>
						<th>선정업체 수</th>
						<th>관련자료</th>
					</c:if>
					<c:if test='${searchVO.pageTp eq "04"}'>
						<th>사업기간</th>
						<th>성공</th>
						<th>성실실패</th>
						<th>실패</th>
					</c:if>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
						</td>
						<c:if test='${searchVO.pageTp eq "01"}'>
							<td>
								<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
									<c:if test='${result.bsnsStatusCd == comCodeList.code}'>
										<c:choose>
											<c:when test="${result.bsnsStatusCd eq 'BS001'}">
												<div class="btn_s bgcolor03">${comCodeList.codeNm}</div>
											</c:when>
											<c:otherwise>
												<div class="btn_s bgcolor07">${comCodeList.codeNm}</div>
											</c:otherwise>
										</c:choose>
									</c:if>
								</c:forEach>
							</td>
						</c:if>
						<td>
							<c:out value="${result.bsnsNum}" />
							년
						</td>
						<td class="alignL">
							<c:choose>
								<c:when test="${searchVO.pageTp eq '01'}">
									<a href="javascript:fn_egov_go_detail('<c:out value='${result.bsnsPblanc}'/>')"><c:out value="${result.bsnsName}" /></a>
								</c:when>
								<c:when test="${searchVO.pageTp eq '02'}">
									<a href="javascript:fn_egov_go_detail('<c:out value='${result.bsnsPblanc}'/>')"><c:out value="${result.bsnsName}" /></a>
								</c:when>
								<c:when test="${searchVO.pageTp eq '03'}">
									<a href="javascript:fnEgovGoTbSpmgTaskProgressManageList('<c:out value='${result.bsnsPblanc}'/>')"><c:out value="${result.bsnsName}" /></a>
								</c:when>
								<c:when test="${searchVO.pageTp eq '04'}">
									<a href="javascript:fnEgovGoTbSpmgRstlList('<c:out value='${result.bsnsPblanc}'/>')"><c:out value="${result.bsnsName}" /></a>
								</c:when>
							</c:choose>
						</td>
						<c:if test='${searchVO.pageTp eq "01"}'>
							<td>
								<fmt:formatDate value="${result.cmptInputSdate}" pattern="yy.MM.dd HH:mm" />
							</td>
							<td>
								<fmt:formatDate value="${result.cmptInputEdate}" pattern="yy.MM.dd HH:mm" />
							</td>
							<td>
								<c:out value='${result.taskCount}' />
							</td>
						</c:if>
						<c:if test='${searchVO.pageTp eq "01"}'>
							<td>
								<c:out value="${result.cname}" />
							</td>
							<td>
								<fmt:formatDate value="${result.cdate}" pattern="yy.MM.dd" />
							</td>
						</c:if>
						<c:if test='${searchVO.pageTp eq "03"}'>
							<td>
								<fmt:parseDate var="bsns_start_date" value="${result.bsnsSdate}" pattern="yyyyMMdd" />
								<fmt:parseDate var="bsns_end_date" value="${result.bsnsEdate}" pattern="yyyyMMdd" />
								<fmt:formatDate value="${bsns_start_date}" pattern="yyyy.MM.dd" />
								~
								<fmt:formatDate value="${bsns_end_date}" pattern="yyyy.MM.dd" />
							</td>							
							<td>
								<a class="btn" type="button" class="btn" onClick="javascript:fnEgovGoTbSpmgBudgetitemWrite('<c:out value='${result.bsnsPblanc}'/>');">설정</a>
							</td>
							<td>선정업체 수</td>
							<td>
								<a href="javascript:fnEgovGoTbSpmgSupbsnsrecsList('<c:out value='${result.bsnsPblanc}'/>','<c:out value='${result.taskReqstSeq}'/>');">관련자료</a>
							</td>
						</c:if>
						<c:if test='${searchVO.pageTp eq "04"}'>
							<td>
								<fmt:parseDate var="bsns_start_date" value="${result.bsnsSdate}" pattern="yyyyMMdd" />
								<fmt:parseDate var="bsns_end_date" value="${result.bsnsEdate}" pattern="yyyyMMdd" />
								<fmt:formatDate value="${bsns_start_date}" pattern="yyyy.MM.dd" />
								~
								<fmt:formatDate value="${bsns_end_date}" pattern="yyyy.MM.dd" />
							</td>
							<td><c:out value="${result.staus01}" /></td>
							<td><c:out value="${result.staus02}" /></td>
							<td><c:out value="${result.staus03}" /></td>
						</c:if>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
			</ul>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
