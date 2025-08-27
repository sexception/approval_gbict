<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<%
/*
*날짜 : 20160810
*작성자 : 채종욱
*목적 : 지원사업공고관리 메뉴 활성화 
*변경내용 : 빈 페이지에서 메뉴 등록 : 5가지 메뉴 등록
*   	지원사업공고관리는 리스트인 /pohangTp/TbSpmg/bblancList.do로 연결
*       나머지 4개 메뉴는 작업하면서  do로 연결 예정 
*       변경전 : <div class="submenu">지원사업관리</div>
*/
%>

<c:set var="session" value="${sessionScope.loginVO}"/>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />

<c:set var="isBsnsplanc" value="${fn:containsIgnoreCase(jspName,'bsnsplanc') || fn:containsIgnoreCase(jspName,'supre')}" />
<c:set var="isEvl" value="${fn:containsIgnoreCase(jspName,'evl')}" />
<c:set var="isEvlMfcmm" value="${fn:containsIgnoreCase(jspName,'evlMfcmm')}" />
<c:set var="isSpbsns" value="${ fn:containsIgnoreCase(jspName,'TaskCompl')}" />
<c:set var="isComptl" value="${fn:containsIgnoreCase(jspName,'RstlComp') || fn:containsIgnoreCase(jspName,'Comptl')}" />
<c:set var="isTbDti" value="${fn:containsIgnoreCase(jspName,'tbDti')}" />
<c:set var="isMemberMng" value="${ fn:containsIgnoreCase(jspName,'memberMng')}" />
<c:set var="isBsnsProgress" value="${ fn:containsIgnoreCase(jspName,'BsnsProgressCmt')}" />

<script type="text/javascript">
	$(document).ready(function(){
		var lowMenuIdx;
		<c:choose>
			<c:when test="${isComptl}">
			lowMenuIdx = 4;	
			</c:when>
			<c:when test="${isEvlMfcmm}">
			lowMenuIdx = 5;	
			</c:when>
			<c:when test="${isEvl}">
			lowMenuIdx = 2;	
			</c:when>
			<c:when test="${isSpbsns}">
			lowMenuIdx = 3;	
			</c:when>
			<c:when test="${isBsnsplanc}">
			lowMenuIdx = 1;	
			</c:when>
			<c:when test="${isMemberMng}">
			lowMenuIdx = 6;	
			</c:when>
			<c:when test="${isTbDti}">
			lowMenuIdx = 7;	
			</c:when>
			<c:when test="${isBsnsProgress}">
			lowMenuIdx = 8;
			</c:when>
			<c:otherwise>
				<c:choose>
					<c:when test="${!empty searchVO}">
						<c:set var="menuPageTp" value="${searchVO.pageTp}" />
					</c:when>
					<c:when test="${!empty bsnspblancVO}">
						<c:set var="menuPageTp" value="${bsnspblancVO.pageTp}" />
					</c:when>
					<c:otherwise>
						<c:set var="menuPageTp" value="${pageTp}" />
					</c:otherwise>
				</c:choose>				
				switch("${menuPageTp}")
				{
					case ""   : lowMenuIdx = 2; break;
					case "01" : lowMenuIdx = 1; break;
					case "03" : lowMenuIdx = 3; break;
					case "04" : lowMenuIdx = 4; break;
				}
			</c:otherwise>
		</c:choose>
		$(".submenu>ul>li:nth-child("+lowMenuIdx+")").addClass("actived");
		
		<c:import charEncoding="utf-8" url="/pohangTP/inc/menuTotCntList.do">
			<c:param name="menuNm" value="subMenu06" />
		</c:import>
	});
</script>

<div class="submenu">
<%--   <button type="button" class="btn_b bgcolor09" onClick="location.href='<c:url value='/pohangTp/TbSpmg/bsnsplancWrite.do'/>'">공고 등록</button> --%>
  <h2>지원사업 관리</h2>
  <ul>
    <!-- badge 게시판 총 게시물 수 -->
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"><h3 class="h3border-sy">지원사업공고관리<span class="badge" id="lowMenu1">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/evl/evlList.do'/>"><h3 class="h3border-sy">지원사업평가관리<span class="badge" id="lowMenu2">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/bsnsplancList03.do'/>"><h3 class="h3border-sy">지원사업진행관리<span class="badge" id="lowMenu3">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/bsnsplancList04.do'/>"><h3 class="h3border-sy">지원사업완료관리<span class="badge" id="lowMenu4">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmList.do'/>"><h3 class="h3border-sy">평가위원관리<span class="badge" id="lowMenu5">0</span></h3></a></li>
	<c:if test="${session.uniqId eq 'USRCNFRM_00000000000'}">    
   		<li class="<c:if test=''></c:if>">
   			<a href="<c:url value='/pohangTp/TbSpmg/member/memberMng.do'/>"><h3 class="h3border-sy">기업/기관/회원 관리<span class="badge" id="lowMenu6">0</span></h3></a>
   		</li>
   	</c:if>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbDti/tbDtiList.do'/>"><h3 class="h3border-sy">수요조사관리<span class="badge" id="lowMenu7">0</span></h3></a></li>
    <c:if test="${fn:containsIgnoreCase(session.author, ',S') or fn:containsIgnoreCase(session.author, 'S,') or session.author eq 'S' or session.uniqId eq 'USRCNFRM_00000000000'}">
    	<li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTp/TbSpmg/bsnsProgressCmtViewAll.do'/>"><h3 class="h3border-sy">사업진행관리 <!-- <span class="badge" id="lowMenu6">0</span> --></h3></a></li>   
    </c:if>
  </ul>
</div>