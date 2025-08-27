<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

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
function fn_egov_list_QustnrRespondInfo(){
	location.href = "${pageContext.request.contextPath}/eplatform/gscc/context/qustr.do";
}
/* ********************************************************
 * 저장처리화면
 ******************************************************** */
function fn_egov_save_QustnrRespondInfo(){
	var varFrom = document.qustnrRespondInfoManage;

	//설문응답자  Validtation

	if(varFrom.sexdstnCode.selectedIndex == 0){
		alert('설문응답자정보 성별을  택해주세요!');
		varFrom.sexdstnCode.focus();
		return;
	}else if(varFrom.occpTyCode.selectedIndex == 0){
		alert('설문응답자정보 직업을 선택해주세요!');
		varFrom.occpTyCode.focus();
		return;
	}else if(varFrom.brthYYYY.selectedIndex == 0){
		alert('설문응답자정보 생년월일(년)을 선택해주세요!');
		varFrom.brthYYYY.focus();
		return;
	}else if(varFrom.brthMM.selectedIndex == 0){
		alert('설문응답자정보 생년월일(월)을 선택해주세요!');
		varFrom.brthMM.focus();
		return;
	}else if(varFrom.brthDD.selectedIndex == 0){
		alert('설문응답자정보 생년월일(일)을 선택해주세요!');
		varFrom.brthDD.focus();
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

		varFrom.brth.value = fn_egov_SelectBoxValue('brthYYYY') + "" + fn_egov_SelectBoxValue('brthMM') + "" + fn_egov_SelectBoxValue('brthDD');
		varFrom.action =  "${pageContext.request.contextPath}/eplatform/gscc/context/qustrRegist.do";
		alert("<spring:message code="success.common.qustrRegist"/>");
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
</script>

<%
	pageContext.setAttribute("crlf", "\r\n");
%>
<body onLoad="fn_egov_init_QustnrRespondInfo()">
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>설문조사</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
			<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">설문조사</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<c:set var="ImgUrl" value="${pageContext.request.contextPath}/images/egovframework/com/cmm/" />
					<c:set var="CssUrl" value="${pageContext.request.contextPath}/css/egovframework/com/" />
					<!-- 자바스크립트 경고 태그  -->
					<noscript class="noScriptTitle">자바스크립트를 지원하지 않는 브라우저에서는 일부 기능을 사용하실 수 없습니다.</noscript>
					<form name="qustnrRespondInfoManage" method="post" action="">
						<h4>
							<strong>설문</strong>응답자 정보
						</h4>
						<table class="tablewrite">
							<colgroup>
								<col class="width120">
								<col class="width580">
							</colgroup>
							<tbody>
								<tr>
									<td>성별</td>
									<td>
										<select name="sexdstnCode" class="width100" title="성별 선택">
											<option value="">선택</option>
											<c:forEach items="${comCode014}" var="comCodeList" varStatus="status">
												<option value="${comCodeList.code}" <c:if test="${comCodeList.code eq Emplyrinfo.sexdstnCode}">selected</c:if>>${comCodeList.codeNm}</option>
											</c:forEach>
										</select>
									</td>
								</tr>
								<tr>
									<td>직업</td>
									<td>
										<select name="occpTyCode" title="직업 선택">
											<option value="">선택</option>
											<c:forEach items="${comCode034}" var="comCodeList" varStatus="status">
												<option value="${comCodeList.code}">${comCodeList.codeNm}</option>
											</c:forEach>
										</select>
									</td>
								</tr>
								<tr>
									<td>생년월일</td>
									<td>
										<select name="brthYYYY" id="brthYYYY" title="연도 선택">
											<option value="">선택</option>
											<c:forEach var="h" begin="1960" end="2009" step="1">
												<option value="${h}" <c:if test="${fn:substring(Emplyrinfo.brth, 0, 4) ==  h}">selected</c:if>>${h}</option>
											</c:forEach>
										</select>
										년

										<select name="brthMM" id="brthMM" title="월 선택">
											<option value="">선택</option>
											<c:forEach var="h" begin="1" end="12" step="1">
												<c:choose>
													<c:when test="${h < 10}">
														<c:set var="brthMM" value="0${h}" />
													</c:when>
													<c:otherwise>
														<c:set var="brthMM" value="${h}" />
													</c:otherwise>
												</c:choose>
												<option value="<c:if test="${h < 10}">0</c:if>${h}" <c:if test="${fn:substring(Emplyrinfo.brth, 4, 6) ==  brthMM}">selected</c:if>><c:if test="${h < 10}">0</c:if>${h}</option>
											</c:forEach>
										</select>
										월
										<select name="brthDD" id="brthDD" title="일 선택">
											<option value="">선택</option>
											<c:forEach var="h" begin="1" end="31" step="1">
												<c:choose>
													<c:when test="${h < 10}">
														<c:set var="brthDD" value="0${h}" />
													</c:when>
													<c:otherwise>
														<c:set var="brthDD" value="${h}" />
													</c:otherwise>
												</c:choose>
												<option value="<c:if test="${h < 10}">0</c:if>${h}" <c:if test="${fn:substring(Emplyrinfo.brth, 6, 8) ==  brthDD}">selected</c:if>><c:if test="${h < 10}">0</c:if>${h}</option>
											</c:forEach>
										</select>
										일

										<input name="brth" id="brth" type="hidden" value="">
									</td>
								</tr>
								<tr>
									<td>응답자명</td>
									<td>
										<input name="respondNm" type="text" title="응답자명 입력" size="73" value="${Emplyrinfo.emplyrNm}" maxlength="50" class="width100">
									</td>
								</tr>
							</tbody>
						</table>
						<div class="space50"></div>
						<h4>
							<strong>설문</strong>정보
						</h4>
						<table class="tablewrite">
							<colgroup>
								<col class="width120">
								<col class="width580">
							</colgroup>
							<tbody>

								<tr>
									<td>설문제목</td>
									<td>
										<c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrSj , crlf , '<br/>')}" escapeXml="false" />
									</td>
								</tr>
								<tr>
									<td>설문목적</td>
									<td>
										<c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrPurps , crlf , '<br/>')}" escapeXml="false" />
									</td>
								</tr>
								<tr>
									<td>안내내용</td>
									<td>
										<c:out value="${fn:replace(Comtnqestnrinfo[0].qestnrWritngGuidanceCn , crlf , '<br/>')}" escapeXml="false" />
									</td>
								</tr>
								<tr>
									<td>설문기간</td>
									<td>
										<c:out value="${Comtnqestnrinfo[0].qestnrBeginDe}" />
										~
										<c:out value="${Comtnqestnrinfo[0].qestnrEndDe}" />
									</td>
								</tr>
								<!--tr>
										<td>설문대상</td>
										<td><c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '1'}">학생</c:if>
														<c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '2'}">대학생</c:if>
														<c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '3'}">직장인</c:if>
														<c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '4'}">군인</c:if>
														<c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '5'}">교사</c:if>
														<c:if test="${Comtnqestnrinfo[0].qestnrTrget ==  '6'}">기타</c:if></td>
										</tr-->
							</tbody>
						</table>
						<%-- 설문템플릿설정 --%>
						<c:import charEncoding="utf-8" url="/uss/olp/qri/template/template.do">
							<c:param name="templateUrl" value="${QustnrTmplatManage[0].qestnrTmplatCours}" />
						</c:import>
						</table>
						<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
						<input type="hidden" name="bbsId" value="<c:out value='${bdMstr.bbsId}'/>" />
						<input type="hidden" name="bbsAttrbCode" value="<c:out value='${bdMstr.bbsAttrbCode}'/>" />
						<input type="hidden" name="bbsTyCode" value="<c:out value='${bdMstr.bbsTyCode}'/>" />
						<input type="hidden" name="replyPosblAt" value="<c:out value='${bdMstr.replyPosblAt}'/>" />
						<input type="hidden" name="fileAtchPosblAt" value="<c:out value='${bdMstr.fileAtchPosblAt}'/>" />
						<input type="hidden" name="posblAtchFileSize" value="<c:out value='${bdMstr.posblAtchFileSize}'/>" />
						<input type="hidden" name="tmplatId" value="<c:out value='${bdMstr.tmplatId}'/>" />
						<input type="hidden" name="posblAtchFileNumber" value="<c:out value='${bdMstr.posblAtchFileNumber}'/>" />

						<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
						<input type="hidden" name="authFlag" value="<c:out value='${bdMstr.authFlag}'/>" />
						<c:if test="${bdMstr.bbsAttrbCode != 'BBSA01'}">
							<input id="ntceBgnde" name="ntceBgnde" type="hidden" value="10000101">
							<input id="ntceEndde" name="ntceEndde" type="hidden" value="99991231">
						</c:if>
						<c:if test="${anonymous != 'true'}">
							<input type="hidden" name="ntcrNm" value="dummy">
							<!--validator 처리를 위해 지정 -->
							<input type="hidden" name="password" value="dummy">
							<!-- validator 처리를 위해 지정 -->
						</c:if>
						<input name="qestnrTmplatId" id="qestnrTmplatId" type="hidden" value="${qestnrTmplatId}">
						<input name="qestnrId" id="qestnrId" type="hidden" value="${qestnrId}">
						<input name="cmd" type="hidden" value="save">
					</form>
					<div class="space20"></div>
					<!-- 목록/저장버튼  -->
					<div class="btngroup fright">
						<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/context/qustr.do'/>'">취소</button>
						<button type="button" class="btn01 bgcolor01" onclick="fn_egov_save_QustnrRespondInfo(document.forms[0]); return false;">저장</button>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />