<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<http use-expressions="true">
<spring:message code="bbs119" var="bbs119"/>
<script type="text/javascript">

function fn_egov_select_noticeList(pageNo) {
		document.frm.pageIndex.value = pageNo;
		document.frm.action = "<c:url value='/pohangTp/community/BoardControll.do'/>";
		document.frm.submit();
	}

	function fn_egov_inqire_notice(nttId, bbsId) {
		if (bbsId == "")
			return false; //20150508
		document.frm.nttId.value = nttId;
		document.frm.bbsId.value = bbsId;

		if (bbsId == '<spring:message code="bbs119"/>') {
			document.frm.action = "<c:url value='/pohangTp/community/context/GoGbictBbsChkPwd.do'/>";
			document.frm.submit();
		} else {
			document.frm.action = "<c:url value='/pohangTp/community/BoardControllView.do'/>";
			document.frm.submit();
		}

		<c:if test="${empty isAuthenticated}">
		document.frm.action = "<c:url value='/pohangTp/community/BoardControllView.do'/>";
		document.frm.submit();
		</c:if>
		<c:if test="${isAuthenticated == true}">
		document.frm.action = "<c:url value='/pohangTp/community/BoardControllView.do'/>";
		document.frm.submit();
		</c:if>
	}

	function writeContent() {

		document.frm.action = "<c:url value='/pohangTp/community/BoardControllWrite.do'/>";
		document.frm.submit();

	}
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.frm.pageIndex.value = pageIndex;
		if(pageUnit) document.frm.pageUnit.value = pageUnit;
		document.frm.action = "<c:url value='/pohangTp/community/BoardControll.do'/>";
		document.frm.submit();
	}
</script>


<!-- 컨텐츠영역 -->
<spring:message code="bbs119" var="bbs119" />
<spring:message code="bbs121" var="bbs121" />
<spring:message code="bbs123" var="bbs123" />
<spring:message code="bbs124" var="bbs124" />
<spring:message code="bbs125" var="bbs125" />
<spring:message code="bbs120" var="bbs120" />

 <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2 id="portalBbsTitle"></h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fr">
        <button type="button" class="btn_search width50 bgcolor13" onClick="javascript:writeContent()">등록</button>
      </div>
      <div class="fl">
      	<form name="frm" action="<c:url value='/pohangTp/community/BoardControll.do'/>" method="post">
	      	<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>" />
			<input type="hidden" name="nttId" value="0" />
			<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
			<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
			<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
			<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input name="currentFileCnt" type="hidden" value="<c:out value='${searchVO.currentFileCnt}'/>" />
	        <select name="searchCnd" class="selectText width150">
	          	<option value="0" <c:if test="${searchVO.searchCnd == '0'}">selected="selected"</c:if>>전체</option>
				<option value="1" <c:if test="${searchVO.searchCnd == '1'}">selected="selected"</c:if>>제목</option>
				<option value="2" <c:if test="${searchVO.searchCnd == '2'}">selected="selected"</c:if>>작성자</option>
				<option value="3" <c:if test="${searchVO.searchCnd == '3'}">selected="selected"</c:if>>내용</option>
	        </select>
	        <input type="text" name="searchWrd" class="inputText width200" value="${searchVO.searchWrd}" placeholder="검색어 입력">
	        <button type="button" class="btn_search width50 bgcolor13" onclick="fn_egov_select_noticeList('1'); return false;">검색</button>
        </form>
      </div>
    </div>
    <div class="subcontents">
      <div class="boardinfo">
        <div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
        <div class="page">
        	 목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a> 
			 | <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
			 | <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a> 
			 | <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
			 | <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a> 
        </div>
      </div>
      <table class="table_list">
        <colgroup>
        <col class="width80">
        <col class="widthauto">
        <col class="width50">
        <col class="width120">
        <col class="width120">
        <col class="width80">
        </colgroup>
        <thead>
          <tr>
            <th>번호</th>
            <th>제목</th>
            <th>첨부</th>
            <th>작성자</th>
            <th>작성일</th>
            <th>조회수</th>
          </tr>
        </thead>
        <tbody>
	        <c:forEach var="result" items="${resultList}" varStatus="status">
				<tr>
		            <td>
		            	<c:choose>
								<c:when test="${result.notice eq 1}">
									[공지]
								</c:when>
								<c:otherwise>
									<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
								</c:otherwise>
							</c:choose>
					</td>
		            <td class="alignL">
		            	<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"><c:if test="${result.bbsId eq bbs119}">
										<i class="fa fa-lock" aria-hidden="true"></i>&nbsp;</c:if>
									<c:out value="${result.nttSj}" /></a>
								<c:if test="${boardVO.bbsId eq bbs121 ||boardVO.bbsId eq bbs123 ||boardVO.bbsId eq bbs124 ||boardVO.bbsId eq bbs125}">
									<span class="reply">[${result.cnt}]</span>
								</c:if>
		            </td>
		            <td>
		            	<c:if test="${result.currentFileCnt > 0}">
							<i class="fa fa-file-o" aria-hidden="true"></i>
						</c:if>
		            </td>
		            <td>
		            	<c:out value="${result.frstRegisterNm}" />	
		            </td>
		            
		            <td>
		            	<c:out value="${result.frstRegisterPnttm}" />
		            </td>
		            <td>
		            	<c:out value="${result.inqireCo}" />
					</td>
		          </tr>
			</c:forEach>
        </tbody>
      </table>
    </div>
   
    <div class="bottombtngroup">
      <div class="page_num">
        <ul class="pagination pagination-sm">
			<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
		</ul>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
