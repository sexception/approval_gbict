<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<%pageContext.setAttribute("crlf", "\r\n"); %>

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_QustnrRespondInfo(){
}
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_QustnrManage(){
	var vForm = document.subForm;
	vForm.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	vForm.submit();
}

/************************************************************************
//셀렉트 박스 선택했는 찾는 함수
************************************************************************/

function fn_egov_selectBoxChecking(sbName){

	var FLength= document.getElementsByName(sbName).length;

	var reuslt = false;
	for(var i=0; i < FLength; i++)
	{
		if(document.getElementsByName(sbName)[i].checked == true){
			reuslt=true;
		}
	}

	return reuslt;
}
/************************************************************************
//셀렉트박스 값 컨트롤 함수
************************************************************************/
function fn_egov_SelectBoxValue(sbName)
{
var FValue = "";
for(var i=0; i < document.getElementById(sbName).length; i++)
{
if(document.getElementById(sbName).options[i].selected == true){

FValue=document.getElementById(sbName).options[i].value;
}
}

return  FValue;
}

$(document).ready(function(){
	fn_egov_init_QustnrRespondInfo();
})
</script>
<form name="subForm" method="post">
  <input name="searchCondition" type="hidden" value="${searchVO.searchCondition}">
  <input name="searchKeyword" type="hidden" value="${searchVO.searchKeyword}">
  <input name="pageIndex" type="hidden" value="${searchVO.pageIndex }">
  <input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
</form>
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
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">목록</button>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <table class="tableview">
        <colgroup>
        <col class="width150">
        <col class="width200">
        <col class="width150">
        <col class="width200">
        <col class="width150">
        <col class="width200">
        </colgroup>
        <tbody>
          <tr>
            <th>설문제목</th>
            <td colspan="5"><c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrSj , crlf , '<br/>')}" escapeXml="false" /></td>
          </tr>
          <tr>
            <th>설문대상</th>
            <td>${Comtnqestnrinfo[0].qustnrTrgetNm}</td>
            <th>설문기간</th>
            <td>${Comtnqestnrinfo[0].qestnrBeginDe}~${Comtnqestnrinfo[0].qestnrEndDe}</td>
            <th>작성자</th>
            <td>${Comtnqestnrinfo[0].frstRegisterNm }</td>
          </tr>
          <tr>
            <td colspan="6">
	            <c:forEach items="${Comtnqustnrqesitm}" var="QestmInfo" varStatus="status1">
		            <h5 class="statisticstitle">${status1.count}. <c:out value="${fn:replace(QestmInfo.qestnCn , crlf , '<br/>')}" escapeXml="false"/></h5>	
					 
					<!-- 객관식 설문결과 (bar1 ~ bar5번까지만 사용) -->  
		            <c:if test="${QestmInfo.qestnTyCode ==  '1'}">
		    			<%-- 설문항목 LOOP --%>
		    			<c:set var="chartCount" value="1" />
		    			<dl class="bargraph">
		    			<c:forEach items="${Comtnqustnriem}" var="QestmItem" varStatus="status2">
			    			<c:set var="chartCheck" value="0" />
			    			<%-- 해당 설문문항 AND 설문문항  체크 --%>
			    			<c:if test="${QestmInfo.qestnrTmplatId eq QestmItem.qestnrTmplatId && QestmInfo.qestnrId eq QestmItem.qestnrId && QestmInfo.qestnrQesitmId eq QestmItem.qestnrQesitmId}">
				                
				              	  <dt><c:out value="${fn:replace(QestmItem.iemCn , crlf , '<br/>')}" escapeXml="false" /></dt>
				              	  <c:forEach items="${qestnrStatistic1}" var="QestmStatistic1" varStatus="status3">
					                <c:if test="${QestmInfo.qestnrTmplatId eq QestmStatistic1.qestnrTmplatId && QestmInfo.qestnrId eq QestmStatistic1.qestnrId && QestmStatistic1.qestnrQesitmId eq QestmItem.qestnrQesitmId && QestmStatistic1.qustnrIemId eq QestmItem.qustnrIemId}">
				    					<dd>
						                   <div class="bar${chartCount}" style="width:${QestmStatistic1.qustnrPercent}%;">${QestmStatistic1.qustnrPercent}%</div>
						                </dd>
						                <c:set var="chartCheck" value="${chartCheck+1}" />
					                </c:if>
				    				</c:forEach>
				    				<c:if test="${chartCheck eq 0}">
				    					<dd>
						                   <div class="bar${chartCount}" style="width:3%;">0%</div>
						                </dd>
				    				</c:if>
				                            
				              <c:set var="chartCount" value="${chartCount+1}" />
				              <!-- //객관식 설문결과 -->
				            </c:if>  
		             	</c:forEach>
		             	</dl>  
		            </c:if>
		            <!-- 주관식 설문결과 -->
	    			<c:if test="${QestmInfo.qestnTyCode ==  '2'}">
	    				<dl class="squestion">
			    			<c:forEach items="${qestnrStatistic2}" var="QestmStatistic2" varStatus="status4">
			    				<c:if test="${QestmInfo.qestnrTmplatId eq QestmStatistic2.qestnrTmplatId && QestmInfo.qestnrId eq QestmStatistic2.qestnrId && QestmInfo.qestnrQesitmId eq QestmStatistic2.qestnrQesitmId}">
					    			<dt><c:out value="${fn:replace(QestmStatistic2.respondNm , crlf , '<br/>')}" escapeXml="false" /></dt>
					                <dd>
					                  <div><c:out value="${fn:replace(QestmStatistic2.respondAnswerCn , crlf , '<br/>')}" escapeXml="false" /></div>
					                </dd>
			    				</c:if>
			    			</c:forEach>
		    			</dl>   
		    		</c:if>
		            <!-- //주관식 설문결과 -->
		            <input type="hidden" name="TY_${QestmInfo.qestnrQesitmId}" value="${QestmInfo.qestnTyCode}">
	            </c:forEach> 
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    <div class="bottombtngroup">
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">목록</button>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->

  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />