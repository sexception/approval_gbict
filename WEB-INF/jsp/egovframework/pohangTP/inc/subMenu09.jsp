<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", user.getAuthor());
	pageContext.setAttribute("esntlId", user.getUniqId());
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("orgnztId", user.getOrgnztId());
	pageContext.setAttribute("domain", EgovProperties.getProperty("webmail.domain"));
%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />
<c:set var="isBbs" value="${fn:containsIgnoreCase(jspName,'comBbsTemplate')}" />

<script type="text/javascript">

	$(document).ready(function(){
		var lowMenuIdx;
		<c:choose>
			<c:when test="${isBbs}">
				switch("${searchVO.bbsId}")
				{
					case "BBSMSTR_000000000120": lowMenuIdx = 1; break;
					case "BBSMSTR_000000000121": lowMenuIdx = 2; break;
					case "BBSMSTR_000000000122": lowMenuIdx = 3; break;
					case "BBSMSTR_000000000123": lowMenuIdx = 4; break;
					case "BBSMSTR_000000000124": lowMenuIdx = 5; break;
					case "BBSMSTR_000000000125": lowMenuIdx = 6; break;
					default:lowMenuIdx = 1;
				}
			</c:when>
			<c:when test="${fn:containsIgnoreCase(jspName,'mileage')}">
				lowMenuIdx = 11;
			</c:when>
			<c:otherwise>
				if(${searchVO.knoListKind eq 1 || param.knoListKind eq 1}) {
					lowMenuIdx = 7;
				}
				else if(${searchVO.knoListKind eq 7 || fn:containsIgnoreCase(jspName,'EgovComDamKnoQnARegist')}) {
					lowMenuIdx = 8;
				}else if(${searchVO.knoListKind eq 11}){
					lowMenuIdx = 10;
				}
					else{
					lowMenuIdx = 9;
				}
			</c:otherwise>
		</c:choose>

		$(".submenu>ul>li:nth-child("+lowMenuIdx+")").addClass("actived");

		<c:import charEncoding="utf-8" url="/pohangTP/inc/menuTotCntList.do">
			<c:param name="menuNm" value="subMenu09" />
		</c:import>
		<c:import charEncoding="utf-8" url="/pohangTP/inc/guestMenu.do"/>
	});
	$(document).ready(function() {
		// 지식정보관리 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=1'/>", function(data) {
			//console.log(data);
			$('.knoList1').text(data.totCnt);
		});
		
		// 지식Q&A 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=7'/>", function(data) {
			//console.log(data);
			$('.knoList7').text(data.totCnt);
		});
		
		// 즐겨찾기 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=2'/>", function(data) {
			//console.log(data);
			$('.knoList2').text(data.totCnt);
		});
		
		// 등록한지식 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=3'/>", function(data) {
			//console.log(data);
			$('.knoList3').text(data.totCnt);
		});
		
		// 요청한지식 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=5'/>", function(data) {
			$('.knoList5').text(data.totCnt);
		});
		
		// 답변한지식 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=6'/>", function(data) {
			$('.knoList6').text(data.totCnt);
		});
		
		// 임시저장 개 수
		$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=4'/>", function(data) {
			$('.knoList4').text(data.totCnt);
		});
	});
</script>
<%-- --%>
<div id="communitymenu" class="submenu">
<h2>커뮤니티</h2>
  <ul>
    <li class="community 0">
    	<h3>게시판</h3>
    	<ul>
    		<li>
    			<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000120'/>">- 공지사항<span class="badge" id="lowMenu1">0</span></a>
			</li>
		</ul>
    </li>
<%--    <li class="community 1">
    	<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000121'/>">업무보고<span class="badge" id="lowMenu2">0</span></a>
    </li>
     <li class="community 2">
    	<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000122'/>">노사협의회<span class="badge" id="lowMenu3">0</span></a>
    </li>
    <li class="community 3">
    	<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000123'/>">자유게시판<span class="badge" id="lowMenu4">0</span></a>
    </li>
    <li class="community 5">
    	<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000124'/>">자료실<span class="badge" id="lowMenu6">0</span></a>
    </li>
    <li class="community 6">
    	<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000125'/>">시스템 사용문의<span class="badge" id="lowMenu7">0</span></a>
    </li>
    <!-- badge 게시판 총 게시물 수 -->
	<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=1'/>">지식정보관리<span class="badge knoList1">0</span></a></li>
	<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=7'/>">지식Q&A<span class="badge knoList7">0</span></a></li>
	<li>지식마스터
		<ul>
			<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=2'/>">- 즐겨찾기<span class="badge knoList2">0</span></a></li>
			<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=3'/>">- 등록한지식<span class="badge knoList3">0</span></a></li>
			<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=5'/>">- 요청한지식<span class="badge knoList5">0</span></a></li>
			<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=6'/>">- 답변한지식<span class="badge knoList6">0</span></a></li>
			<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=4'/>">- 임시저장<span class="badge knoList4">0</span></a></li>
		</ul>
	</li>
	<c:if test="${author.indexOf('A') > -1}">
		<li><a href="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind=11'/>">지식마스터(관리자모드)</a></li>
	</c:if>
	<c:if test="${author.indexOf('A') > -1}">
		<li><a href="<c:url value='/pohangTp/community/Mileage.do'/>">마일리지</a></li>
	</c:if> --%>
  </ul>
</div>

