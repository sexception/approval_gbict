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

<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 등록 처리 함수
 ******************************************************** */
function fn_egov_regist_QustnrQestnManage(){
	var vFrom = document.listForm;
	vFrom.cmd.value = '';
	vFrom.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageRegist.do' />";
	vFrom.submit();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_modify_QustnrQestnManage(qestnrQesitmId){
	var vFrom = document.listForm;
	vFrom.qestnrQesitmId.value = qestnrQesitmId;
	vFrom.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageModify.do' />";;
	vFrom.submit();

}

/* ********************************************************
 * 검색 함수
 ******************************************************** */
function fn_egov_search_QustnrQestnManage(){
	var vFrom = document.listForm;
	vFrom.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do' />";
	vFrom.submit();

}

function fn_egov_go_QustnrManageList()
{
	var vForm = document.listForm;
	var qForm = document.qmcForm;
	qForm.searchCondition.value = vForm.qmcSearchCondition.value;
	qForm.searchKeyword.value = vForm.qmcSearchKeyword.value;
	qForm.pageIndex.value = vForm.qmcPageIndex.value;
	qForm.pageUnit.value = vForm.qmcPageUnit.value;
	qForm.action="<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	qForm.submit();
}

/* ********************************************************
 * 선택한 설문지정보 -> 설문문항 바로가기
 ******************************************************** */
function fn_egov_list_QustnrItemManag(qestnrQesitmId){
	var vFrom = document.listForm;
	var sAction = "";
	
	vFrom.qestnrQesitmId.value = qestnrQesitmId;
	
	vFrom.searchCondition.options[0].selected = true;
	vFrom.searchKeyword.value = '';
	vFrom.pageIndex.value = '1';
	vFrom.pageUnit.value = '20';
	
	vFrom.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageList.do' />";
	vFrom.submit();

}
function fn_egov_select_noticeList(pageIndex, pageUnit) {
	document.listForm.pageIndex.value = pageIndex;
	if(pageUnit) document.listForm.pageUnit.value = pageUnit;
	document.listForm.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do' />";
	document.listForm.submit();
}
</script>
<form name="qmcForm" method="post">
	<input type="hidden" name="searchCondition">
	<input type="hidden" name="searchKeyword">
	<input type="hidden" name="pageIndex">
	<input type="hidden" name="pageUnit">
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
        <button type="button" class="btn" onClick="fn_egov_regist_QustnrQestnManage()">등록</button>
        <button type="button" class="btn" onClick="fn_egov_go_QustnrManageList()">설문리스트</button>
      </div>
      <div class="fr">
      	<form name="listForm" id="listForm" action="<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do'/>" method="post">
		
	        <select name="searchCondition" class="selectText width100" title="검색조건선택">
	           <option value=''>--선택하세요--</option>
			   <option value='QESTN_CN' <c:if test="${searchVO.searchCondition == 'QESTN_CN'}">selected</c:if>>설문문항</option>
			   <option value='FRST_REGISTER_ID' <c:if test="${searchVO.searchCondition == 'FRST_REGISTER_ID'}">selected</c:if>>작성자</option>
	        </select>
	        <input type="text" name="searchKeyword" class="inputText width200" value="${searchVO.searchKeyword}" maxlength="35" placeholder="검색어 입력">
	        <button type="submit" onclick="fn_egov_search_QustnrQestnManage(); return false;" class="btn">검색</button>
	        
	        <c:if test="${qustnrQestnManageVO.searchMode == 'Y'}">
			<input name="qestnrTmplatId" id="qestnrTmplatId" type="hidden" value="${qustnrQestnManageVO.qestnrTmplatId}">
			<input name="qestnrId" id="qestnrId" type="hidden" value="${qustnrQestnManageVO.qestnrId}">
			<input name="searchMode" id="searchMode" type="hidden" value="${qustnrQestnManageVO.searchMode}">
			</c:if>
			
			<input name="qestnrQesitmId" type="hidden" value="">
			<input name="cmd" type="hidden" value="">
			<input name="pageIndex" type="hidden" value="<c:out value='${searchVO.pageIndex}'/>">
			<input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
			
			<input name="qmcSearchCondition" type="hidden" value="${qmcSearchCondition}">
			<input name="qmcSearchKeyword" type="hidden" value="${qmcSearchKeyword}">
			<input name="qmcPageIndex" type="hidden" value="${qmcPageIndex}">
			<input name="qmcPageUnit" type="hidden" value="${qmcPageUnit}">
			
			<input name="qqmSearchCondition" type="hidden" value="${searchVO.searchCondition}">
			<input name="qqmSearchKeyword" type="hidden" value="${searchVO.searchKeyword}">
			<input name="qqmPageIndex" type="hidden" value="${searchVO.pageIndex}">
			<input name="qqmPageUnit" type="hidden" value="${searchVO.pageUnit}">
        </form>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="alert-info alert">
        <button class="close" type="button" data-dismiss="alert">×</button>
        Step.2 <strong>"설문제목 노출"</strong> 설문의 <strong>문항</strong>리스트 입니다.
        <button type="button" class="btn" onClick="fn_egov_regist_QustnrQestnManage()">등록</button>
              버튼을 클릭하여 해당 설문의 <strong>문항</strong>을 등록하시고 객관식일 경우
        <button type="button" class="btn" onclick="javascript:alert('해당 항목을 선택해주세요.')">항목</button>
              버튼을 클릭하여 객관식 항목을 등록하시면 됩니다.</div>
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
            <th>설문문항</th>
            <th>질문유형</th>
            <th>문항순번</th>
            <th>항목등록</th>
            <th>작성자</th>
            <th>문항수정</th>
          </tr>
        </thead>
        <tbody>
          
        <%-- 데이터를 화면에 출력해준다 --%>
		<c:forEach items="${resultList}" var="resultInfo" varStatus="status">
		  <tr>
		    <td>${(searchVO.pageIndex-1) * searchVO.pageSize + status.count}</td>
		    <td class="alignL"><c:out value="${resultInfo.qestnCn}"/></td>		    
		    <td>
			    <c:if test="${resultInfo.qestnTyCode == '1'}">객관식</c:if>
			    <c:if test="${resultInfo.qestnTyCode == '2'}">주관식</c:if>
		    </td>
		    <td>${resultInfo.qestnSn}</td>
		    <td>
		    	 <c:if test="${resultInfo.qestnTyCode == '1'}">
				    <button type="button" class="btn" onclick="fn_egov_list_QustnrItemManag('${resultInfo.qestnrQesitmId}'); return false;">항목<span>[${resultInfo.qestnCnt}]</span></button>
			    </c:if>
			    <c:if test="${resultInfo.qestnTyCode == '2'}">
			    	<button type="button" class="btn disabled" onClick="location.href='#'" data-toggle="tooltip" data-placement="bottom" title="주관식 항목을 등록할 수 없습니다.">항목</button>
			    </c:if>
		    </td>
		    <td>${resultInfo.frstRegisterNm}</td>
		    <td>
				<button type="button" class="btn" onclick="fn_egov_modify_QustnrQestnManage('${resultInfo.qestnrQesitmId}'); return false;">수정</button>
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
