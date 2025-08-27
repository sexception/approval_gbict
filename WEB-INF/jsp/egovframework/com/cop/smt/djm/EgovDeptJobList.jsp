<% 
/**
 * @Class Name : EgovDeptJobList.jsp
 * @Description : 부서업무 목록조회
 * @Modification Information
 * @
 * @  수정일      수정자            수정내용
 * @ -------        --------    ---------------------------
 * @ 2010.07.09   장철호          최초 생성
 *
 *  @author 공통컴포넌트개발팀 장철호
 *  @since 2010.07.09
 *  @version 1.0 
 *  @see
 *  
 */
%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<c:if test="${searchVO.searchDeptId eq '1'}">
			<h2>요청업무</h2>
		</c:if>
		<c:if test="${searchVO.searchDeptId eq '2'}">
			<h2>담당업무</h2>
		</c:if>
		<c:if test="${searchVO.searchDeptId eq '3'}">
			<h2>즐겨찾기</h2>
		</c:if>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<form name="frm" method="post" action="<c:url value='/cop/smt/djm/selectDeptJobList.do'/>">
				<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}" />
				<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>">
				<input type="hidden" id="deptJobId" name="deptJobId">
				<input type="hidden" id="searchDeptId" name="searchDeptId" value="<c:out value='${searchVO.searchDeptId}'/>">
				<input type="hidden" id="searchDeptJobBxId" name="searchDeptJobBxId" value="<c:out value='${searchVO.searchDeptJobBxId}'/>">
				<input type="hidden" id="deptJobBxNm" name="deptJobBxNm" value="<c:out value='${searchVO.deptJobBxNm}'/>">
				<select class="selectText fl width150" name="searchCnd">
					<option value="0" <c:if test="${searchVO.searchCnd eq 0}">selected</c:if>>전체</option>
					<option value="1" <c:if test="${searchVO.searchCnd eq 1}">selected</c:if>>제목</option>
					<option value="2" <c:if test="${searchVO.searchCnd eq 2}">selected</c:if>>작성자</option>
				</select>
				
				<input type="text" value="${searchVO.searchWrd}" class="inputText fl width200" name="searchWrd" placeholder="검색어 입력"/>
				<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
			</form>
		</div>
		<div class="fr">
			<c:if test="${searchVO.searchDeptId eq '1'}">
				<button type="button" class="btn_search width50 bgcolor13 create">등록</button>
			</c:if>
		</div>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
			<div class="page">
				목록 <a href="#" class="actived">20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${searchVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${searchVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${searchVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${searchVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>

		<table class="table_list">
			<colgroup>
				<col class="width50">
				<col class="width100">
				<col class="width70">
				<col class="widthauto">
				<col class="width120">
				<col class="width120">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>상태</th>
					<th>보안</th>
					<th>업무명</th>
					<th>작성일</th>
					<th>업무 요청자</th>
					<th>업무 담당자</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
				<tr>
					<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
					<td>
						<c:if test="${result.status eq 0}">
							<div class="btn_s bgcolor03">진행중</div>
						</c:if>
						<c:if test="${result.status eq 1}">
							<div class="btn_s bgcolor08">요청완료</div>
						</c:if>
						
					</td>
					<td>
						<c:if test="${result.scrtCode eq 1}">
						<i class="fa fa-unlock" aria-hidden="true"></i>
						</c:if>
						<c:if test="${result.scrtCode eq 2}">
						<i class="fa fa-lock" aria-hidden="true"></i>
						</c:if>
					</td>
					<td class="alignL">
						<form name="deptJobVO" method="post" action="<c:url value='/cop/smt/djm/selectDeptJob.do'/>">
							<input type="hidden" name="searchDeptId" value="<c:out value='${searchVO.searchDeptId}'/>">
							<input type="hidden" name="searchDeptJobBxId" value="<c:out value='${searchVO.searchDeptJobBxId}'/>">
							<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>">
							<input name="searchCnd" type="hidden" value="<c:out value='${searchVO.searchCnd}'/>">
							<input name="searchWrd" type="hidden" value="<c:out value='${searchVO.searchWrd}'/>">
							<input type="hidden" name="deptJobId" value="<c:out value="${result.deptJobId}"/>">
							<a href="#" deptJobId="${result.deptJobId}" scrtCode="${result.scrtCode}">${result.deptJobNm}</a>
						</form>
					</td>
					<td>
						<fmt:parseDate var="dateString" value="${result.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
						<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
					</td>
					<td>${result.deptJobRqesterNm}</td>
					<td title="${result.chargerNmAll}">${result.chargerNm}</td>
				</tr>
				</c:forEach>
				<c:if test="${empty resultList }">
				<tr><td colspan="7">데이터가 없습니다.</td></tr>
				</c:if>
			</tbody>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
</div>

<script>
(function() {
	/* 등록 버튼 클릭 */
	$('.create').click(function() {
		fn_egov_insert_deptjob();
	});

	/* 업무명 클릭 */
	$('form[name=deptJobVO]').on('click', 'a', function() {
		var deptJobId = $(this).attr('deptJobId');
		var scrtCode = $(this).attr('scrtCode');
		if (scrtCode == 2) {
			/* $.post('/cop/smt/djm/selectScrtPw.do', param, function(data) {
				fn_egov_inqire_deptjob(deptJobId);
			}); */
			
			var searchDeptId = '${searchVO.searchDeptId}';
// 			var url = '<c:url value="/cop/smt/djm/selectScrtPwPopup.do?deptJobId="/>' + deptJobId + "&searchDeptId=" + searchDeptId;
// 			window.open(url,'','width=300, height=200, menubar=no, status=no, toolbar=no, location=no');
			var retVal;
			var url = '<c:url value="/cop/smt/djm/selectScrtPwPopup.do?deptJobId="/>' + deptJobId + "&searchDeptId=" + searchDeptId;
			var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 300px; dialogHeight: 230px; resizable=no;toolbar=no;location=no;status=no";
			retVal = window.showModalDialog(url, self, openParam);
			
			if(retVal)
			{	
				fnCallback(retVal);
			}
			
		} else {
			fn_egov_inqire_deptjob(deptJobId);
		}
	});

	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		fn_egov_select_deptjob(1);
	});
	
	/* 업무 요청 목록 함수 */
	function fn_egov_select_deptjob(pageNo) {
		document.frm.pageIndex.value = pageNo; 
		document.frm.action = "<c:url value='/cop/smt/djm/selectDeptJobList.do'/>";
		document.frm.submit();	
	}

	/* 업무 요청 등록 화면 함수 */
	function fn_egov_insert_deptjob(){	
		document.frm.action = "<c:url value='/cop/smt/djm/addDeptJob.do'/>";
		document.frm.submit();
	}

})();

/* 상세 조회 */
function fn_egov_inqire_deptjob(deptJobId) {
	document.frm.deptJobId.value = deptJobId;
	document.frm.action = "<c:url value='/cop/smt/djm/selectDeptJob.do'/>";
	document.frm.submit();
}

/* 게시물 건수 처리 */
function fncPageUnit(unit){
	document.frm.pageUnit.value = unit;
	document.frm.pageIndex.value = 1;
	document.frm.action = "<c:url value='/cop/smt/djm/selectDeptJobList.do'/>";
	document.frm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/cop/smt/djm/selectDeptJobList.do'/>";
   	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
