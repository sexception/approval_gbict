<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	function fn_egov_go_insert() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancWrite.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_detail(i) {
		document.subForm.pblancseq.value = i;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancView.do'/>"
		document.subForm.submit();
	}
	
	function pagechange(p){
		document.subForm.recordCountPerPage.value = p;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.subForm.pageIndex.value = pageIndex;
		if(pageUnit) document.subForm.pageUnit.value = pageUnit;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancList.do'/>";
		document.subForm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공고 정보 관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
		</div>
		<form name="subForm" method="post">
			<input type="hidden" name="pblancseq" />
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
			
			<div class="fl">
				<select class="selectText width120" name="searchCondition">
					<option value="0">선택</option>
					<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>사업연도</option>
					<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>지원기관</option>
					<option value="3" <c:if test="${searchVO.searchCondition == '3'}">selected="selected"</c:if>>사업명</option>
				</select>
				<input type="text" class="inputText width200" placeholder="검색어 입력" name="searchKeyword" value="${searchVO.searchKeyword}">
				<button type="submit" class="btn">검색</button>
			</div>
		</form>
	</div>
	<div class="subcontents top110 calc160">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong><c:out value="${paginationInfo.totalRecordCount }" /></strong>건, 쪽번호 : <strong><c:out value="${paginationInfo.currentPageNo }" /></strong> /
				<c:out value="${paginationInfo.totalPageCount }" />
			</div>
			<div class="page">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width70">
      			<col class="width80">
      			<col class="width80">
      			<col class="width120">
      			<col class="widthauto">
      			<col class="width160">
      			<col class="width100">
      			<col class="width100">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
          			<th>상태</th>
          			<th>사업연도</th>
          			<th>지원기관</th>
          			<th>사업명</th>
          			<th>총 사업기간</th>
          			<th>작성자</th>
          			<th>등록일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
						</td>
					
					<c:choose>
						<c:when test="${result.sanctnCode eq '01'}">
							<td><div class="btn_s bgcolor04">작성</div></td>
						</c:when>
						<c:when test="${result.sanctnCode eq '02'}">
							<td><div class="btn_s bgcolor03">상신</div></td>
						</c:when>
						<c:when test="${result.sanctnCode eq '03'}">
							<td><div class="btn_s bgcolor06">반려</div></td>
						</c:when>
						<c:when test="${result.sanctnCode eq '04'}">
							<td><div class="btn_s bgcolor07">결재완료</div></td>
						</c:when>
						<c:otherwise>
							<td><div class="btn_s bgcolor04">작성</div></td>
						</c:otherwise>
					</c:choose>	
						<td>
							<c:out value="${result.bsnsnum}" />
						</td>
						<td>
							<c:out value="${result.spnt}" />
						</td>
						<td class="alignL">
							<a href="javascript:fn_egov_go_detail('<c:out value='${result.pblancseq}'/>')"><c:out value="${result.bsnsname}" /></a>
						</td>
						<td>
							<fmt:parseDate var="sdate" value="${result.bsnstotsdate}" pattern="yyyyMMdd" />
							<fmt:parseDate var="edate" value="${result.bsnstotedate}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${sdate}" pattern="yy.MM.dd" />
							~
							<fmt:formatDate value="${edate}" pattern="yy.MM.dd" />
						</td>
						<td>
							<c:out value="${result.cname}" />
						</td>
						<td>
							<fmt:formatDate value="${result.cdate}" pattern="yyyy.MM.dd" />
						</td>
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
