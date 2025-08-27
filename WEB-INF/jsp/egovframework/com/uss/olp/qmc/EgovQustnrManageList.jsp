<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/"/>
<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/"/>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />

<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 등록 처리 함수
 ******************************************************** */
function fn_egov_regist_QustnrManage(){
	var vFrom = document.listForm;
	vFrom.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageRegist.do' />";
	vFrom.submit();
}

/* ********************************************************
 * 검색 함수
 ******************************************************** */
function fn_egov_search_QustnrManage(){
	var vFrom = document.listForm;
	vFrom.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	vFrom.submit();

}

/* ********************************************************
 * 선택한 설문지정보 -> 설문문항 바로가기
 ******************************************************** */
function fn_egov_list_QustnrQestnManag(qestnrId, qestnrTmplatId, Type){
	var vFrom = document.listForm;
	var sAction = "";
	vFrom.qestnrId.value = qestnrId;
	vFrom.qestnrTmplatId.value = qestnrTmplatId;
	vFrom.searchCondition.options[0].selected = true;
	vFrom.searchKeyword.value = '';
	vFrom.pageIndex.value = '1';
	vFrom.pageUnit.value = '20';
	vFrom.searchMode.value = 'Y';

	//QRM QQM QRI
	if(Type == 'QRM'){ //설문응답자정보
		sAction  = "<c:url value='/uss/olp/qrm/EgovQustnrRespondManageList.do' />";
	}else if(Type == 'QQM'){ //설문문항
		sAction  = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do' />";
	}else if(Type == 'QRI'){ //응답자결과
		sAction  = "<c:url value='/uss/olp/qri/EgovQustnrRespondInfoList.do' />";
	}

	vFrom.action = sAction;
	vFrom.submit();

}
 /* ********************************************************
  * 통계
  ******************************************************** */
function fn_egov_statistics_QustnrQestnManag(qestnrId, qestnrTmplatId){
	var vFrom = document.listForm;
	vFrom.qestnrId.value = qestnrId;
	vFrom.qestnrTmplatId.value = qestnrTmplatId;
	vFrom.action = "<c:url value='/uss/olp/qnn/EgovQustnrRespondInfoManageStatistics.do' />";
	vFrom.submit();
}
 
/* ********************************************************
 * 선택한 설문지정보 -> 설문문항 바로가기
 ******************************************************** */
function fn_egov_regist_QustnrRespondInfoManage(qestnrId, qestnrTmplatId){
	 var vFrom = document.listForm;
	 vFrom.qestnrId.value = qestnrId;
	 vFrom.qestnrTmplatId.value = qestnrTmplatId;
	 vFrom.action = "<c:url value='/uss/olp/qnn/EgovQustnrRespondInfoManageRegist.do'/>";
	 vFrom.submit();
}

 function fn_egov_select_noticeList(pageIndex, pageUnit) {
	document.listForm.pageIndex.value = pageIndex;
	if(pageUnit) document.listForm.pageUnit.value = pageUnit;
	document.listForm.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	document.listForm.submit();
}
</script>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<!-- 자바스크립트 경고 태그  -->
	<noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>설문조사</h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_regist_QustnrManage()">등록</button>
      </div>
      <div class="fr">
      	<form name="listForm" action="<c:url value='/uss/olp/qmc/EgovQustnrManageList.do'/>" method="post">
	        <select name="searchCondition" class="selectText width100" title="검색조건선택">
			   <option value=''>--선택하세요--</option>
			   <option value='QUSTNR_SJ' <c:if test="${searchVO.searchCondition == 'QUSTNR_SJ'}">selected</c:if>>설문제목</option>
			   <option value='FRST_REGISTER_ID' <c:if test="${searchVO.searchCondition == 'FRST_REGISTER_ID'}">selected</c:if>>작성자</option>
		    </select>
		    <input type="text" name="searchKeyword" class="inputText width200" placeholder="검색어 입력" value="${searchVO.searchKeyword}" title="검색어 입력" maxlength="35" style="width:100%">
	        <button type="button" onclick="fn_egov_search_QustnrManage(); return false;" class="btn">검색</button>
	        
	        <input name="qestnrId" type="hidden" value="">
			<input name="qestnrTmplatId" type="hidden" value="">
			<input name="searchMode" type="hidden" value="">
			<input name="pageIndex" type="hidden" value="${searchVO.pageIndex }">
			<input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
			
			<input name="qmcSearchCondition" type="hidden" value="${searchVO.searchCondition}">
			<input name="qmcSearchKeyword" type="hidden" value="${searchVO.searchKeyword}">
			<input name="qmcPageIndex" type="hidden" value="${searchVO.pageIndex }">
			<input name="qmcPageUnit" type="hidden" value="${searchVO.pageUnit }">
        </form>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="alert-info alert fade in">
        <button class="close" type="button" data-dismiss="alert">×</button>
        Step.1 <strong>설문</strong>
        <button type="button" class="btn" onClick="fn_egov_regist_QustnrManage()">등록</button>
              버튼을 클릭하여 <strong>설문</strong>등록 후 각 <strong>설문</strong>별
        <button type="button" class="btn" onClick="javascript:alert('해당 문항을 선택해 주세요.');">문항</button>
              버튼을 클릭하여 문항을 등록하시면 됩니다.</div>
      <div class="boardinfo">
      	<div class="fl"> 총 : <span class="currentnum">${paginationInfo.totalRecordCount}</span>건, 쪽번호 : <span class="currentnum">${paginationInfo.currentPageNo}</span> / ${paginationInfo.totalPageCount} </div>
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
        <col class="widthauto">
        <col class="width200">
        <col class="width100">
        <col class="width80">
        <col class="width80">
        </colgroup>
        <thead>
          <tr>
            <th>번호</th>
            <th>상태</th>
            <th>설문제목</th>
            <th>설문기간</th>
            <th>문항등록</th>
            <th>작성자</th>
            <th>통계</th>
          </tr>
        </thead>
        <tbody>
        <c:forEach items="${resultList}" var="resultInfo" varStatus="status">
		<tr>
			<td>${(searchVO.pageIndex-1) * searchVO.pageSize + status.count}</td>
			<td>
				<fmt:parseDate var="qestnrBeginDe" value="${resultInfo.qestnrBeginDe}" pattern="yyyy-MM-dd" />
				<fmt:parseDate var="qestnrEndDe" value="${resultInfo.qestnrEndDe}" pattern="yyyy-MM-dd" />
				<fmt:formatDate var="qestnrBeginDe" value="${qestnrBeginDe}" pattern="yyyy-MM-dd" />
				<fmt:formatDate var="qestnrEndDe" value="${qestnrEndDe}" pattern="yyyy-MM-dd" />
				<!-- 현재기준 설문기간 체크 -->
				<c:choose>
				    <c:when test="${qestnrBeginDe <= today and qestnrEndDe >= today}">
				        <div class="btn_s bgcolor03">진행중</div>
				    </c:when>
				    <c:otherwise>
				        <div class="btn_s bgcolor08">설문종료</div>
				    </c:otherwise>
				</c:choose>
				
			</td>
			<td class="alignL">
		    	<a href="#" onclick="fn_egov_regist_QustnrRespondInfoManage('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}'); return false;"><c:out value="${resultInfo.qestnrSj}"/></a>
			</td>
			<td>${resultInfo.qestnrBeginDe}~${resultInfo.qestnrEndDe}</td>
			<td>
				<button type="button" class="btn" onclick="fn_egov_list_QustnrQestnManag('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}','QQM'); return false;">문항<span>[${resultInfo.qesitmcnt}]</span></button>
				</form>
			</td>
			<td>${resultInfo.frstRegisterNm}</td>
			<td>
				<button type="button" class="btn" onclick="fn_egov_statistics_QustnrQestnManag('${resultInfo.qestnrId}','${resultInfo.qestnrTmplatId}'); return false;">통계</button>
			</td>
		</tr>
		</c:forEach>
        </tbody>
      </table>
    </div>
    <div class="bottombtngroup">
      <div class="pageNum">
        <ul class="pagination pagination-sm">
         	<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList"	/>
        </ul>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
  
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
  