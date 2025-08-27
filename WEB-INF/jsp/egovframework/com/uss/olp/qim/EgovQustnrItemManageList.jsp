<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/"/>
<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/"/>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 등록 처리 함수 
 ******************************************************** */
function fn_egov_regist_QustnrItemManage(){
	var vFrom = document.listForm;
	vFrom.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageRegist.do' />";
	vFrom.submit();
}
/* ********************************************************
 * 수정 처리 함수
 ******************************************************** */
function fn_egov_modify_QustnrItemManage(qustnrIemId){
	var vFrom = document.listForm;
	vFrom.qustnrIemId.value = qustnrIemId;
	vFrom.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageModify.do' />";
	vFrom.submit();
}
/* ********************************************************
 * 검색 함수
 ******************************************************** */
function fn_egov_search_QustnrItemManage(){
	var vFrom = document.listForm;
	vFrom.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageList.do' />";
	vFrom.submit();
	
}
 
function fn_egov_go_QustnrManageList()
{	
	var vForm = document.listForm;
	var qForm = document.qmcQqmForm;
	qForm.searchCondition.value = vForm.qmcSearchCondition.value;
	qForm.searchKeyword.value = vForm.qmcSearchKeyword.value;
	qForm.pageIndex.value = vForm.qmcPageIndex.value;
	qForm.pageUnit.value = vForm.qmcPageUnit.value;
	qForm.action="<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	qForm.submit();
}

function fn_egov_go_QustnrQestnManageList()
{
	var vForm = document.listForm;
	var qForm = document.qmcQqmForm;
	qForm.searchCondition.value = vForm.qqmSearchCondition.value;
	qForm.searchKeyword.value = vForm.qqmSearchKeyword.value;
	qForm.pageIndex.value = vForm.qqmPageIndex.value;
	qForm.pageUnit.value = vForm.qqmPageUnit.value;
	
	qForm.qmcSearchCondition.value = vForm.qmcSearchCondition.value;
	qForm.qmcSearchKeyword.value = vForm.qmcSearchKeyword.value;
	qForm.qmcPageIndex.value = vForm.qmcPageIndex.value;
	qForm.qmcPageUnit.value = vForm.qmcPageUnit.value;
	
	qForm.action="<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do' />";
	qForm.submit();
}

function fn_egov_select_noticeList(pageIndex, pageUnit) {
	document.listForm.pageIndex.value = pageIndex;
	if(pageUnit) document.listForm.pageUnit.value = pageUnit;
	document.listForm.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageList.do' />";
	document.listForm.submit();
}
</script>
<form name="qmcQqmForm" method="post">
	<input name="searchCondition" type="hidden" value="">
	<input name="searchKeyword" type="hidden" value="">
	<input name="pageIndex" type="hidden" value="">
	<input name="pageUnit" type="hidden" value="">
	
	<input name="qmcSearchCondition" type="hidden" value="">
	<input name="qmcSearchKeyword" type="hidden" value="">
	<input name="qmcPageIndex" type="hidden" value="">
	<input name="qmcPageUnit" type="hidden" value="">
	
	<input name="qestnrTmplatId" type="hidden" value="${qustnrItemManageVO.qestnrTmplatId}">
	<input name="qestnrId" type="hidden" value="${qustnrItemManageVO.qestnrId}">
    <input name="qestnrQesitmId" type="hidden" value="${qustnrItemManageVO.qestnrQesitmId}">
    
    <input name="searchMode" type="hidden" value="Y">
</form>
 <!-- 컨텐츠영역 -->
 <div class="contents_wrap">
 <noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
   <div class="subtitle">
     <div class="lbtn"></div>
     <h2>설문조사</h2>
     <div class="rbtn"></div>
   </div>
   <div class="topbtngroup">
     <div class="fl">
       <button type="button" class="btn" onClick="fn_egov_regist_QustnrItemManage()">등록</button>
       <button type="button" class="btn" onClick="fn_egov_go_QustnrManageList()">설문리스트</button>
       <button type="button" class="btn" onClick="fn_egov_go_QustnrQestnManageList()">문항리스트</button>
     </div>
     <div class="fr">
	     <form name="listForm" id="listForm" action="<c:url value='/uss/olp/qim/EgovQustnrItemManageList.do'/>" method="post">
	       <select name="searchCondition"  class="selectText width100">
	          <option value=''>--선택하세요--</option>
			   <option value='IEM_CN' <c:if test="${searchVO.searchCondition == 'IEM_CN'}">selected</c:if>>설문항목</option>
			   <option value='FRST_REGISTER_ID' <c:if test="${searchVO.searchCondition == 'FRST_REGISTER_ID'}">selected</c:if>>등록자</option>
	       </select>
	       <input type="text" name="searchKeyword" class="inputText width200" value="${searchVO.searchKeyword}" maxlength="35" placeholder="검색어 입력">
	       <button type="button" onclick="fn_egov_search_QustnrItemManage(); return false;" class="btn">검색</button>
	       
	       <input name="qestnrId" type="hidden" value="${qustnrItemManageVO.qestnrId}">
		   <input name="qestnrQesitmId" type="hidden" value="${qustnrItemManageVO.qestnrQesitmId}">
		   <input name="qestnrTmplatId" type="hidden" value="${qustnrItemManageVO.qestnrTmplatId}">
		   <input name="qustnrIemId" type="hidden" value="">
		   <input name="searchMode" type="hidden" value="Y">
		   <input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>">
		   <input name="pageUnit" type="hidden" value="<c:out value='${searchVO.pageUnit}'/>">
		   
		   <input name="qmcSearchCondition" type="hidden" value="${qmcSearchCondition}">
		   <input name="qmcSearchKeyword" type="hidden" value="${qmcSearchKeyword}">
		   <input name="qmcPageIndex" type="hidden" value="${qmcPageIndex}">
		   <input name="qmcPageUnit" type="hidden" value="${qmcPageUnit}">
			
		   <input name="qqmSearchCondition" type="hidden" value="${qqmSearchCondition}">
		   <input name="qqmSearchKeyword" type="hidden" value="${qqmSearchKeyword}">
		   <input name="qqmPageIndex" type="hidden" value="${qqmPageIndex}">
		   <input name="qqmPageUnit" type="hidden" value="${qqmPageUnit}">
	     </form>
     </div>
   </div>
   <div class="subcontents top110 calc160">
     <div class="alert-info alert">
       <button class="close" type="button" data-dismiss="alert">×</button>
       Step.3 <strong>"설문문항 노출"</strong> 해당 문항의 <strong>항목</strong>입니다.
       <button type="button" class="btn" onClick="fn_egov_regist_QustnrItemManage()">등록</button>
             버튼을 클릭하여 해당 문항의 <strong>항목</strong>을 등록하시면 됩니다.</div>
     <div class="boardinfo">
       <div class="fl"> 총 : <span class="currentnum">${paginationInfo.totalRecordCount}</span>건, 쪽번호 : <span class="currentnum">${paginationInfo.currentPageNo}</span> / ${paginationInfo.totalPageCount} </div>
       <div class="fr">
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
       <col class="widthauto">
       <col class="width80">
       <col class="width80">
       <col class="width100">
       <col class="width80">
       <col class="width100">
       </colgroup>
       <thead>
         <tr>
           <th>번호</th>
           <th>설문항목</th>
           <th>기타답변여부</th>
           <th>항목순번</th>
           <th>작성자</th>
           <th>항목수정</th>
         </tr>
       </thead>
       <tbody>
       <c:forEach items="${resultList}" var="resultInfo" varStatus="status">
			<tr>
				<td>${(searchVO.pageIndex-1) * searchVO.pageSize + status.count}</td>
				<td class="alignL">
					<c:out value="${resultInfo.iemCn}"/>
				</td>
				<td>${resultInfo.etcAnswerAt}</td>
				<td>${resultInfo.iemSn}</td>
				<td>${resultInfo.frstRegisterNm}</td>
				<td>
					<button type="button" class="btn" onclick="fn_egov_modify_QustnrItemManage('${resultInfo.qustnrIemId}'); return false;">수정</button>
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