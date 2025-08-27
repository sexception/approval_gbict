<%--
  Class Name : EgovQustnrRespondInfoRegist.jsp
  Description : 설문조사 등록 페이지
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

<%pageContext.setAttribute("crlf", "\r\n"); %>

<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/"/>
<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/"/>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javaScript" language="javascript">
<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />

/* ********************************************************
 * 초기화
 ******************************************************** */
function fn_egov_init_QustnrRespondInfo(){
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_QustnrRespondInfo(){
	var varFrom = document.qustnrRespondInfoManage;

	var nowdate = "${today}";
	var enddate = "<c:out value="${Comtnqestnrinfo[0].qestnrEndDe}" />";
	if(nowdate > enddate){
		alert('설문이 종료되었습니다.');
		return;
	}
	if(varFrom.sexdstnCode.selectedIndex == 0){
		alert('설문응답자정보 성별을  택해주세요!');
		varFrom.sexdstnCode.focus();
		return;
	}else if(varFrom.occpTyCode.selectedIndex == 0){
		alert('설문응답자정보 직업을 선택해주세요!');
		varFrom.occpTyCode.focus();
		return;
	}else if(varFrom.brth.value == ""){
		alert('설문응답자정보 생년월일을 입력해주세요.');
		varFrom.brth.focus();
		return;
	}else if(varFrom.respondNm.value == ""){
		alert('설문응답자정보 응답자명을 입력해주세요!');
		varFrom.respondNm.focus();
		return;
	}

	//설문정보 Validtation
	<c:forEach items="${Comtnqustnrqesitm}" var="QestmInfo" varStatus="status1">
	<c:if test="${QestmInfo.qestnTyCode ==  '1'}">
	if((!fn_egov_selectBoxChecking("${QestmInfo.qestnrQesitmId}"))){
		alert('${status1.count}번 설문문항을 작성해 주세요!');
		document.getElementsByName("${QestmInfo.qestnrQesitmId}")[0].focus();
		return;
	}

		<c:forEach items="${Comtnqustnriem}" var="QestmItem" varStatus="status01">
		<c:if test="${QestmInfo.qestnrTmplatId eq QestmItem.qestnrTmplatId && QestmInfo.qestnrId eq QestmItem.qestnrId && QestmInfo.qestnrQesitmId eq QestmItem.qestnrQesitmId}">

			<c:if test="${QestmItem.etcAnswerAt eq  'Y'}">
			//기타답변을 선택했는체크
			if(fn_egov_RadioBoxValue("${QestmInfo.qestnrQesitmId}") == "${QestmItem.qustnrIemId}"){
				if(document.getElementById("ETC_${QestmItem.qustnrIemId}").value == ""){
					alert('${status1.count}번 설문문항 기타답변을 작성해주세요!');
					document.getElementById("ETC_${QestmItem.qustnrIemId}").focus();
					return;
				}
			}

			</c:if>
		</c:if>
		</c:forEach>
	</c:if>


	<c:if test="${QestmInfo.qestnTyCode ==  '2'}">
	if( document.getElementById("${QestmInfo.qestnrQesitmId}").value == "" ){
		//alert('${status1.count}. ${QestmInfo.qestnCn}       \n\n설문문항을 작성해 주세요!');
		alert('${status1.count}번 설문문항을 작성해 주세요!');
		document.getElementById("${QestmInfo.qestnrQesitmId}").focus();
		return;
	}
	</c:if>
	</c:forEach>


	if(confirm("<spring:message code="common.save.msg" />")){

		varFrom.brth.value = varFrom.brth.value.replace(/-/g, "");
		varFrom.action =  "${pageContext.request.contextPath}/uss/olp/qnn/EgovQustnrRespondInfoManageRegist.do";
		varFrom.submit();
	}
}
/************************************************************************
//라디오박스 : 몇개선택했는데 체크해주는함수
************************************************************************/
function fn_egov_checkbox_amout_max( sbName){
	var FLength= document.getElementsByName(sbName).length;

	var reuslt = false;
	var reusltCount = 0;
	for(var i=0; i < FLength; i++)
	{
		if(document.getElementsByName(sbName)[i].checked == true){
			reusltCount++;
		}
	}

	return reusltCount;

}
/************************************************************************
//라디오박스 : 최대선택건수 체크
************************************************************************/
function fn_egov_checkbox_amout( sbName, sbCount, sbObj){

	var FLength= document.getElementsByName(sbName).length;

	var reuslt = false;
	var reusltCount = 0;
	for(var i=0; i < FLength; i++)
	{
		if(document.getElementsByName(sbName)[i].checked == true){
			reusltCount++;
		}
	}

	if(reusltCount > sbCount){
	 	alert("최대선택건수 [" + sbCount + "]건을  초과하였습니다!" );
	 	sbObj.checked=false;
	 	return;
	}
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

/************************************************************************
//라디오박스 체크 박스
************************************************************************/
function fn_egov_RadioBoxValue(sbName)
{
	var FLength = document.getElementsByName(sbName).length;
	var FValue = "";
	for(var i=0; i < FLength; i++)
	{
		if(document.getElementsByName(sbName)[i].checked == true){
			FValue = document.getElementsByName(sbName)[i].value;
		}
	}

	return FValue;
}
/* ********************************************************
 * 리스트로 이동
 ******************************************************** */
function fn_egov_list_QustnrManage(){
	var vFrom = document.qustnrRespondInfoManage;
	vFrom.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageList.do' />";
	vFrom.submit();

}

function fn_egov_Modify_QustnrManage(){
	var vFrom = document.qustnrRespondInfoManage;
	vFrom.cmd.value = '';
	vFrom.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageModify.do' />";
	vFrom.submit();

}
/* ********************************************************
 * 삭제처리
 ******************************************************** */
function fn_egov_delete_QustnrManage(){
	var vFrom = document.qustnrRespondInfoManage;

	if(confirm("삭제시 설문관리, 설문항목, 설문문항, 설문응답자관리, 설문조사(설문결과)\n정보가 함께 삭제됩니다!\n\n삭제 하시겠습니까?")){
		vFrom.cmd.value = 'del';
		vFrom.action = "<c:url value='/uss/olp/qmc/EgovQustnrManageDetail.do' />";
		vFrom.submit();
	}else{
		vFrom.cmd.value = '';
	}
}
$(document).ready(function(){
	fn_egov_init_QustnrRespondInfo();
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
  <!-- 자바스크립트 경고 태그  -->
  <noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
  
  <form name="qustnrRespondInfoManage" method="post" action="">
  <input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
  <input name="cmd" type="hidden" value="<c:out value='save'/>">
  <input name="qestnrId" type="hidden" value="${qestnrId}">
  <input name="qestnrTmplatId" type="hidden" value="${qestnrTmplatId}">
  
  <input name="searchCondition" type="hidden" value="${searchVO.searchCondition}">
  <input name="searchKeyword" type="hidden" value="${searchVO.searchKeyword}">
  <input name="pageIndex" type="hidden" value="${searchVO.pageIndex }">
  <input name="pageUnit" type="hidden" value="${searchVO.pageUnit }">
  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>설문조사</h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">취소</button>
        <button type="button" class="btn" onClick="fn_egov_Modify_QustnrManage()">수정</button>
        <button type="button" class="btn" onClick="fn_egov_delete_QustnrManage()">삭제</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrRespondInfo(document.forms[0]); return false;">저장</button>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="writepagetxt fr"><i class="fa fa-check" aria-hidden="true"></i>필수 입력항목</div>
      <h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>설문 응답자 정보</h3>
      <table class="tablewrite">
        <colgroup>
        <col class="width150">
        <col>
        <col class="width150">
        <col>
        </colgroup>
        <tbody>
          <tr>
            <th>성별<i class="fa fa-check" aria-hidden="true"></i></th>
            <td><select name="sexdstnCode" class="selectText width150">
               <option value="">선택</option>
				<c:forEach items="${comCode014}" var="comCodeList" varStatus="status">
					<option value="${comCodeList.code}" <c:if test="${comCodeList.code eq Emplyrinfo.sexdstnCode}">selected</c:if>>${comCodeList.codeNm}</option>
				</c:forEach>
              </select></td>
            <th>직업</th>
            <td>
	           	<select name="occpTyCode" class="selectText width150">
	               <option value="">선택</option>
	<%-- 				<c:forEach items="${comCode034}" var="comCodeList" varStatus="status"> --%>
	<%-- 					<option value="${comCodeList.code}">${comCodeList.codeNm}</option> --%>
	<%-- 				</c:forEach> --%>
			            <c:choose>
			            	<c:when test="${qestnrTmplatId eq 'QTMPLA_0000000000051'}">
			            		<option value="6">내부직원</option>
			            	</c:when>
			            	<c:when test="${qestnrTmplatId eq 'QTMPLA_0000000000021'}">
			            		<c:forEach items="${comCode034}" var="comCodeList" varStatus="status">
									<c:if test="${comCodeList.code ne '6'}">
										<option value="${comCodeList.code}">${comCodeList.codeNm}</option>
									</c:if>
						    	</c:forEach> 
			            	</c:when>
			            </c:choose>  		 
	              </select>
              </td>
          </tr>
          <tr>
            <th>생년월일<i class="fa fa-check" aria-hidden="true"></i></th>
            <td><input type="text" name="brth" class="inputText width150 datepic">
	            <a href="#" onclick="$('.datepic').datepicker('show');">
	              <i class="fa fa-calendar-o" aria-hidden="true"></i>
	            </a>
            </td>
            <th>응답자명</th>
            <td>
            	${userName}
            	<input name="respondNm" type="hidden" value="${userName}">
            </td>
          </tr>
        </tbody>
      </table>
      <div class="space40"></div>
      <h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>설문 정보</h3>
      <table class="tablewrite">
        <colgroup>
        <col class="width120">
        <col>
        </colgroup>
        <tbody>
          <tr>
            <th>설문제목</th>
            <td><c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrSj , crlf , '<br/>')}" escapeXml="false" /></td>
          </tr>
          <tr>
            <th>설문안내</th>
            <td><c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrWritngGuidanceCn , crlf , '<br/>')}" escapeXml="false" /></td>
          </tr>
          <tr>
            <th>설문기간</th>
            <td><c:out value="${Comtnqestnrinfo[0].qestnrBeginDe}" /> ~ <c:out value="${Comtnqestnrinfo[0].qestnrEndDe}" /></td>
          </tr>
        </tbody>
      </table>
      <%-- 설문템플릿설정 --%>
	  <c:import charEncoding="utf-8" url="/uss/olp/qri/template/template.do" >
<%--   		<c:param name="templateUrl" value="${QustnrTmplatManage[0].qestnrTmplatCours}" /> --%>
  		<c:param name="templateUrl" value="/egovframework/com/uss/olp/qri/template/portalTemplate" />
	  </c:import>
    </div>
    <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fn_egov_list_QustnrManage()">취소</button>
        <button type="button" class="btn" onClick="fn_egov_Modify_QustnrManage()">수정</button>
        <button type="button" class="btn" onClick="fn_egov_delete_QustnrManage()">삭제</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fn_egov_save_QustnrRespondInfo(document.forms[0]); return false;">저장</button>
      </div>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
  </form>
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />


