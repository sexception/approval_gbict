<%--
  Class Name : EgovQustnrManageModify.jsp
  Description : 설문관리 수정 페이지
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
<validator:javascript formName="qustnrManageVO" staticJavascript="false" xhtml="true" cdata="false"/>

<script type="text/javaScript" language="javascript">


/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_QustnrManage(){

}
/* ********************************************************
 * 목록 으로 가기
 ******************************************************** */
function fn_egov_list_QustnrManage(){
	var vForm = document.qustnrManageVO;
	vForm.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	vForm.submit();
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_QustnrManage(form){

	var sStartDay = form.qestnrBeginDe.value.replaceAll("-","");
	var sEndDay = form.qestnrEndDe.value.replaceAll("-","");

	var iStartDay = parseInt(sStartDay);
	var iEndDay = parseInt(sEndDay);

	if(confirm("<spring:message code="common.save.msg" />")){
		if(!validateQustnrManageVO(form)){
			return;
		}else{
			if(iStartDay > iEndDay || iEndDay < iStartDay){
				alert("설문기간  시작일은 종료일  보다 클수 없고 \n\n설문기간 종료일은 시작일 보다 작을수 없습니다!");
				return;
			}
			form.submit();
		}
	}
}

/* ********************************************************
* PROTOTYPE JS FUNCTION
******************************************************** */
String.prototype.trim = function(){
	return this.replace(/^\s+|\s+$/g, "");
}

String.prototype.replaceAll = function(src, repl){
	 var str = this;
	 if(src == repl){return str;}
	 while(str.indexOf(src) != -1) {
	 	str = str.replace(src, repl);
	 }
	 return str;
}
$(document).ready(function(){
	
	document.qustnrManageVO.qestnrTrget.value = "${qustnrManageVO.qestnrTrget}"; 
});

$(function(){
	$(".datepic, .datepic2").datepicker({
// 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
// 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
// 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
// 	  buttonText: "달력", // 버튼 툴팁
	  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
	  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
	  nextText: '다음 달', // next 아이콘의 툴팁.
	  prevText: '이전 달', // prev 아이콘의 툴팁.
	  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
	  yearRange: '-5:+5', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
	  defaultDate: new Date(),
	  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
	  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
	  showButtonPanel: true,
	  closeText: '닫기',
	  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
	  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
	  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
	}); 
});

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
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrManage(document.forms[0]); return false;">저장</button>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="writepagetxt fr"><i class="fa fa-check" aria-hidden="true"></i>필수 입력항목</div>
      <!-- 상단타이틀 -->
	  <form:form commandName="qustnrManageVO" name="qustnrManageVO">
		<input name="qestnrId" type="hidden" value="${resultList[0].qestnrId}">
		<input type="hidden" name="cmd" value="<c:out value='save'/>">
		<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>">
		
		<input name="searchCondition" type="hidden" value="${searchVO.searchCondition}">
		<input name="searchKeyword" type="hidden" value="${searchVO.searchKeyword}">
		<input name="pageIndex" type="hidden" value="${searchVO.pageIndex }">
		<input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
		
        <table class="tablewrite">
          <colgroup>
          <col class="width150">
          <col>
          </colgroup>
          <tbody>
            <tr>
              <th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
              <td>
              	<form:input path="qestnrSj" type="text" value="${qustnrManageVO.qestnrSj}" class="inputText width100p" maxlength="250" title="설문제목 입력"/>
      			<form:errors path="qestnrSj"/>
              </td>
            </tr>
            <tr>
              <th>설문안내 내용</th>
              <td>
              	<form:textarea path="qestnrWritngGuidanceCn" value="${qustnrManageVO.qestnrWritngGuidanceCn}" class="textArea width100p height100" title="설문작성안내 내용 입력"/>
    			<form:errors path="qestnrWritngGuidanceCn"/>
              </td>
            </tr>
            <tr>
              <th>설문위치</th><!-- <i class="fa fa-check" aria-hidden="true"> </i>-->
              <td>${qustnrManageVO.qestnrTmplatTy}
              	  <input type="hidden" name="qestnrTmplatId" value="${qustnrManageVO.qestnrTmplatId}">
<%--               	<c:forEach items="${listQustnrTmplat}" var="resultQustnrTmplat" varStatus="status"> --%>
<!--               	  <label> -->
<%--               	  	<input type="radio" name="qestnrTmplatId" value="${resultQustnrTmplat.qestnrTmplatId}" onclick="selectchg(this)" id="RadioGroup1_${status.index}">${resultQustnrTmplat.qestnrTmplatTy} --%>
<!--            		  </label> -->
<%--            		</c:forEach> --%>
           	   </td>
            </tr>
            <tr>
              <th>설문대상<i class="fa fa-check" aria-hidden="true"></i></th>
              <td>
	            <form:select path="qestnrTrget" title="설문대상 선택">
	            	<option value="">선택</option>
		            <c:choose>
		            	<c:when test="${qustnrManageVO.qestnrTmplatId eq 'QTMPLA_0000000000051'}">
		            		<option value="6">내부직원</option>
		            	</c:when>
		            	<c:when test="${qustnrManageVO.qestnrTmplatId eq 'QTMPLA_0000000000021'}">
		            		<c:forEach items="${comCode034}" var="comCodeList" varStatus="status">
								<c:if test="${comCodeList.code ne '6'}">
									<option value="${comCodeList.code}">${comCodeList.codeNm}</option>
								</c:if>
					    	</c:forEach> 
		            	</c:when>
		            </c:choose>  		 
<!-- 					<option value="">선택</option> -->
<%-- 				    <form:options items="${comCode034}" itemValue="code" itemLabel="codeNm"/> --%>
				</form:select>
				<div><form:errors path="qestnrTrget"/></div>
               </td>
            </tr>
            <tr>
              <th>설문기간<i class="fa fa-check" aria-hidden="true"></i></th>
              <td>
			      <form:input path="qestnrBeginDe" type="text" class="inputText width150 datepic" maxlength="10" title="설문대상 시작일 입력"/>
			      <form:errors path="qestnrBeginDe"/>
			      <a href="#LINK" onclick="$('.datepic').datepicker('show');">
			         <i class="fa fa-calendar-o" aria-hidden="true"></i>
			      </a>
			      ~<form:input path="qestnrEndDe" type="text" class="inputText width150 datepic2" maxlength="10" title="설문대상 종료일 입력"/>
			      <form:errors path="qestnrEndDe"/>
			      <a href="#LINK" onclick="$('.datepic2').datepicker('show');">
			      	<i class="fa fa-calendar-o" aria-hidden="true"></i>
			      </a>
            </tr>
          </tbody>
        </table>
		<!-- <input type="button" value="button" onclick="fn_egov_save_QustnrManage(this.form);"/>  -->
      </form:form> 
    </div>
    <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrManage(document.forms[0]); return false;">저장</button>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
  
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
