<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<script type="text/javascript">

	function fn_egov_go_detail(dtiSeq) {
		document.subForm.dtiSeq.value = dtiSeq;
		document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiView.do'/>"
		document.subForm.submit();
	}

	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.searchForm.pageIndex.value = pageIndex;
		if (pageUnit)
			document.searchForm.pageUnit.value = pageUnit;
		document.searchForm.action = "<c:url value='/pohangTP/TbDti/tbDtiList.do'/>";
		document.searchForm.submit();
	}
	
	function fn_egov_go_insert() {
		document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiWrite.do'/>"
		document.subForm.submit();
	}
	
	function fn_goTaskList(dtiSeq){
		document.subForm.dtiSeq.value = dtiSeq;
		document.subForm.action = "<c:url value='/pohangTP/TbDti/task/tbDtiTaskList.do'/>"
		document.subForm.submit();
	}
	
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>수요조사 관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
		</div>
		<form name="subForm" method="post">
			<input type="hidden" name="dtiSeq" value="" />
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
		</form>											   
		<form name="searchForm" method="post">
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
			<div class="fl">
				<select class="selectText width120" name="searchCondition2">
					<option value=""> 상태</option>
					<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
						<option value="${comCodeList.code}"<c:if test="${searchVO.searchCondition2 == comCodeList.code}">selected="selected"</c:if>>${comCodeList.codeNm}</option>
					</c:forEach>
				</select>
				<select class="selectText width120" name="searchCondition">
					<option value="">전체공고</option>
					<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>사업명</option>
					<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>담당자</option>
				</select>
				<input type="text" class="inputText width200" placeholder="검색어 입력" name="searchKeyword" value="${searchVO.searchKeyword}">
				<button type="submit" class="btn">검색</button>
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
				<col class="width60">
				<col class="width80">
				<col class="widthauto">
				<col class="width120">
				<col class="width120">
				<col class="width60">
				<col class="width60">
				<col class="width80">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>상태</th>
					<th>사업명</th>
					<th>모집시작일</th>
					<th>모집종료일</th>
					<th>접수현황</th>
					<th>담당자명</th>
					<th>등록일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
						</td>
						<td>
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<c:if test='${result.dtiStatusCd == comCodeList.code}'>
									<c:choose>
										<c:when test="${result.dtiStatusCd eq 'BS001'}">
											<div class="btn_s bgcolor03">${comCodeList.codeNm}</div>
										</c:when>
										<c:otherwise>
											<div class="btn_s bgcolor07">${comCodeList.codeNm}</div>
										</c:otherwise>
									</c:choose>
								</c:if>
							</c:forEach>
						</td>
						<td class="alignL">
							<a href="javascript:fn_egov_go_detail('<c:out value='${result.dtiSeq}'/>')"><c:out value="${result.dtiName}" /></a>
						</td>
						<td>
							<fmt:formatDate value="${result.cmptInputSdate}" pattern="yy.MM.dd HH:mm" />
						</td>
						<td>
							<fmt:formatDate value="${result.cmptInputEdate}" pattern="yy.MM.dd HH:mm" />
						</td>
						<td>
							<a href="javascript:fn_goTaskList('<c:out value='${result.dtiSeq}'/>')"><c:out value="${result.total}" /></a>
						</td>
						<td>
							<c:out value='${result.cname}'/>
						</td>
						<td>
							<fmt:formatDate value="${result.cdate}" pattern="yy.MM.dd" />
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
