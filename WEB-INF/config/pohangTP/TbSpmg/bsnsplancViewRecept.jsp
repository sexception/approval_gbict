<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"
		document.subForm.submit();
	}
	
	function fn_goDetail(i) {
		document.subForm.taskSeq.value = i;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/task/tbSpmgTaskView.do'/>";
		document.subForm.submit();
	}

	function fn_egov_go_task_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/task/taskList.do'/>";
		document.subForm.submit();
	}
	
	function fn_goView() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancView.do'/>";
		document.subForm.submit();
	}
	
	function exceldown(){
		document.subForm.action = "<c:url value='/tbspmg/ReceptListExcelDownload.do'/>";
		document.subForm.submit();
	}
	
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.subForm.pageIndex.value = pageIndex;
		if (pageUnit)
			document.subForm.pageUnit.value = pageUnit;
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancViewRecept.do'/>"
		document.subForm.submit();
	}
	
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>접수현황</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:exceldown();">엑셀 다운로드</button>
		</div>
		<form name="searchForm" method="post">
			<div class="fl">
				<select class="selectText width120" name="searchCondition">
					<option value="0">선택</option>
					<option value="1">기업명</option>
					<option value="2">과제명</option>
					<option value="3">실무자명</option>
				</select>
				<input type="text" class="inputText width200" placeholder="검색어 입력" name="searchKeyword">
				<button type="submit" class="btn">검색</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">목록</button>
			</div>
		</form>
	</div>
	<form name="subForm" method="post">
		<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${bsnspblancVO.bsnsPblanc}"/>
		<input type="hidden" name="taskSeq" />
		<input type="hidden" name="pageTp" value="${bsnspblancVO.pageTp}" />
		<input type="hidden" name="pageUnit" value="${tbSpmgEvlVO.pageUnit}">
		<input type="hidden" name="pageIndex" value="${tbSpmgEvlVO.pageIndex}" />
	</form>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<li><a href="#;" onclick="javascript:fn_goView();">공고정보</a></li>
			<li class="actived"><a href="#">접수현황</a></li>
		</ul>
		<div class="tabmenuline"></div>
		<div class="space20"></div>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>사업연도</th>
						<td>
							<c:out value="${bsnspblancVO.bsnsNum}" />년도
						</td>
						<th>사업상태</th>
						<td>
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
									<c:if test='${bsnspblancVO.bsnsStatusCd == comCodeList.code}'>
										<c:out value='${comCodeList.codeNm}'/>
									</c:if>
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th>사업명${bsnspblancVO.pageTp}</th>
						<td colspan="3"><c:out value="${bsnspblancVO.bsnsName}" />
						</td>
					</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount}
			</div>
			<div class="fr">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 40)"<c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 60)"  <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a>
				| <a href="#" onclick="fn_egov_select_noticeList(1, 80)"  <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width70">
				<col class="width100">
				<col class="widthauto">
				<col class="width80">
				<col class="width120">
				<col class="widthauto">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>기업명</th>
					<th>과제명</th>
					<th>실무자명</th>
					<th>연락처</th>
					<th>이메일</th>
					<th>접수일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
							<td>
								<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
							</td>
							<td>
								<c:out value="${result.esntlId }" />
							</td>
							<td class="alignL">
								<a href="#" onclick="javascript:fn_goDetail('<c:out value="${result.taskSeq}"/>')"><c:out value="${result.pblancSj }" /></a>
							</td>
							<td>
								<c:out value="${result.chargerNm }" />
							</td>
							<td>
								<c:out value="${result.chargerTel }" />
							</td>
							<td>
								<c:out value="${result.chargerEmail }" />
							</td>
							<td>
								<fmt:formatDate value="${result.RCEPT_DATE}" var="ddd" pattern="yyyy.MM.dd HH.mm" />
								<fmt:parseDate value="${ddd}" />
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
