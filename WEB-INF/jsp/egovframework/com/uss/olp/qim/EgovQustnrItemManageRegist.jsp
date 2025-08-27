<%--
  Class Name : EgovQustnrItemManageRegist.jsp
  Description : 설문항목 등록 페이지
  Modification Information

      수정일         수정자                   수정내용
    -------    --------    ---------------------------
     2008.03.09    장동한          최초 생성

    author   : 공통서비스 개발팀 장동한
    since    : 2009.03.09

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
<validator:javascript formName="qustnrItemManageVO" staticJavascript="false" xhtml="true" cdata="false"/>
<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_QustnrItemManage(){

// 	document.getElementById("iemSn").value = "1";
	//document.getElementById("qestnrEndDe").value = "2008-01-30";
}
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_QustnrItemManage() {
	var varFrom = document.getElementById("qustnrItemManageVO");
	varFrom.action = "<c:url value='/uss/olp/qim/EgovQustnrItemManageList.do' />";
	varFrom.submit();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_QustnrItemManage(){
	var varFrom = document.getElementById("qustnrItemManageVO");

	if(confirm("<spring:message code="common.save.msg" />")){

		varFrom.action =  "<c:url value='/uss/olp/qim/EgovQustnrItemManageRegist.do' />";

// 		if(varFrom.qestnrCn.value == "" ||
// 				varFrom.qestnrTmplatId.value == "" ||
// 				varFrom.qestnrId.value == ""
// 				){
// 			alert("설문지정보를  입력해주세요!");
// 			varFrom.qestnrCn.focus();
// 			return;

// 		}
// 		if(varFrom.qestnrQesitmCn.value == "" ||
// 				varFrom.qestnrQesitmId.value == ""
// 				){
// 			alert("설문문항정보를  입력해주세요!");
// 			varFrom.qestnrQesitmCn.focus();
// 			return;

// 		}

		if(!validateQustnrItemManageVO(varFrom)){
			return;
		}else{
			varFrom.submit();
		}

	}
}

 $(document).ready(function(){
	 fn_egov_init_QustnrItemManage();
 });
</script>
<!-- 자바스크립트 경고 태그  -->
<noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
<!-- 상단타이틀 -->
<form:form commandName="qustnrItemManageVO"  action="" method="post">
  <input name="qestnrId" id="qestnrId" type="hidden" value="${qustnrItemManageVO.qestnrId} ">
  <input name="qestnrTmplatId" id="qestnrTmplatId" type="hidden" value="${qustnrItemManageVO.qestnrTmplatId}">
  <input name="qestnrQesitmId" id="qestnrQesitmId" type="hidden" value="${qustnrItemManageVO.qestnrQesitmId}">
  <input name="searchMode" type="hidden" value="Y">
  <input name="cmd" type="hidden" value="<c:out value='save'/>">
  
  <input name="searchCondition" type="hidden" value="<c:out value='${searchVO.searchCondition}'/>">
  <input name="searchKeyword" type="hidden" value="<c:out value='${searchVO.searchKeyword}'/>">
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
  
<!-- 상단 타이틀  영역 -->
  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>설문조사</h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrItemManage()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrItemManage(document.forms[0]); return false;">저장</button>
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
            <td>${qustnrCn.qustnrSj }</td>
          </tr>
          <tr>
            <th>설문문항</th>
            <td>${qustnrCn.qestnCn }</td>
          </tr>
          <tr>
            <th>항목순번</th>
            <td><input type="text" name="iemSn" id="iemSn" maxlength="5" class="inputText width100p width100" placeholder="예)1"></td>
          </tr>
          <tr>
            <th>항목내용<i class="fa fa-check" aria-hidden="true"></i></th>
            <td>
            	<textarea name="iemCn" class="textArea width100p height100"></textarea>
            	<div><form:errors path="iemCn" cssClass="error" /></div>
            </td>
          </tr>
          <tr>
            <th>기타답변여부<i class="fa fa-check" aria-hidden="true"></i></th>
            <td><select name="etcAnswerAt" class="selectText width150">
                <option value="N">N</option>
                <option value="Y">Y</option>
              </select></td>
          </tr>
        </tbody>
      </table>
    </div>
    <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrItemManage()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrItemManage(document.forms[0]); return false;">저장</button>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
</form:form>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />

