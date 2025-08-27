<%--
  Class Name : EgovQustnrQestnManageModify.jsp
  Description : 설문문항 수정 페이지
  Modification Information

      수정일         수정자                   수정내용
    -------    --------    ---------------------------
     2008.03.09    장동한          최초 생성

    author   : 공통서비스 개발팀 장동한
    since    : 2009.03.19

--%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/"/>
<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/"/>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="qustnrQestnManageVO" staticJavascript="false" xhtml="true" cdata="false"/>
<script type="text/javaScript" language="javascript">


/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_QustnrQestnManage(){

}
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_QustnrQestnManage(){

	var varFrom = document.getElementById("qustnrQestnManageVO");
	varFrom.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageList.do' />";
	varFrom.submit();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_QustnrQestnManage(){
	var varFrom = document.getElementById("qustnrQestnManageVO");

	if(confirm("<spring:message code="common.save.msg" />")){
		varFrom.action =  "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageModify.do' />";

		if(!validateQustnrQestnManageVO(varFrom)){
			return;
		}else{
			varFrom.submit();
		}
	}
}
/* ********************************************************
 * 삭제처리
 ******************************************************** */
function fn_egov_delete_QustnrQestnManage(){
	var vFrom = document.getElementById("qustnrQestnManageVO");
	if(confirm("삭제시  설문문항, 설문항목, 설문조사(설문결과)\n정보가 함께 삭제됩니다!\n\n삭제 하시겠습니까?")){
		vFrom.cmd.value = 'del';
		vFrom.action = "<c:url value='/uss/olp/qqm/EgovQustnrQestnManageDetail.do' />";
		vFrom.submit();
	}else{
		vFrom.cmd.value = '';
	}
}
</script>
<noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
<form name="qustnrQestnManageVO"  id="qustnrQestnManageVO" action="<c:url value='/uss/olp/qqm/EgovQustnrQestnManageRegist.do' />" method="post">
  <input name="qestnrTmplatId" id="qestnrTmplatId" type="hidden" value="${resultList[0].qestnrTmplatId}">
  <input name="qestnrId" id="qestnrId" type="hidden" value="${resultList[0].qestnrId}">
  <input name="qestnrQesitmId" type="hidden" value="${resultList[0].qestnrQesitmId}">
  <input name="searchMode" id="searchMode" type="hidden" value="${qustnrQestnManageVO.searchMode}">
  <input name="mxmmChoiseCo" id="mxmmChoiseCo" type="hidden" value="1">
  <input name="cmd" type="hidden" value="<c:out value='save'/>">
  
  <input name="searchCondition" type="hidden" value="${searchVO.searchCondition}">
  <input name="searchKeyword" type="hidden" value="${searchVO.searchKeyword}">
  <input name="pageIndex" type="hidden" value="${searchVO.pageIndex }">
  <input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
  
  <input name="qmcSearchCondition" type="hidden" value="${qmcSearchCondition}">
  <input name="qmcSearchKeyword" type="hidden" value="${qmcSearchKeyword}">
  <input name="qmcPageIndex" type="hidden" value="${qmcPageIndex}">
  <input name="qmcPageUnit" type="hidden" value="${qmcPageUnit}">
      
  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>설문조사</h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrQestnManage()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_delete_QustnrQestnManage(); return false;">삭제</button>
        <button type="button" class="btn" onClick="fn_egov_save_QustnrQestnManage(); return false;">저장</button>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="writepagetxt fr"><i class="fa fa-check" aria-hidden="true"></i>필수 입력항목</div>
      <table class="tablewrite">
        <colgroup>
        <col class="width150">
        <col>
        </colgroup>
        <tbody>
          <tr>
            <th>설문제목</th>
            <td> ${resultList[0].qestnrSj}</td>
          </tr>
          <tr>
            <th>문항순번</th>
            <td>
            	<input type="text" name="qestnSn" class="inputText width100p width100" value="${resultList[0].qestnSn }" maxlength="10" placeholder="예)1">
            	<div><form:errors path="qestnSn"/></div>
            </td>
          </tr>
          <tr>
            <th>질문유형<i class="fa fa-check" aria-hidden="true"></i></th>
            <td><select name="qestnTyCode" class="selectText width150">
                <option value="">선택</option>
				<c:forEach items="${cmmCode018}" var="comCodeList" varStatus="status">
					<option value="${comCodeList.code}" <c:if test="${comCodeList.code eq resultList[0].qestnTyCode}">selected</c:if>>${comCodeList.codeNm}</option>
				</c:forEach>
              </select></td>
          </tr>
          <tr>
            <th>질문내용<i class="fa fa-check" aria-hidden="true"></i></th>
            <td>
            	<textarea name="qestnCn" class="textArea width100p height100">${resultList[0].qestnCn}</textarea>
            	<div><form:errors path="qestnCn"/></div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrQestnManage()">취소</button>
      </div>
      <div class="fr">
     	<button type="button" class="btn" onClick="fn_egov_delete_QustnrQestnManage(); return false;">삭제</button>
        <button type="button" class="btn" onClick="fn_egov_save_QustnrQestnManage(); return false;">저장</button>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
 
</form>
  
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />







