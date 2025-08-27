<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />
<c:set var="isPblanc" value="${fn:containsIgnoreCase(jspName,'pblanc')}" />
<c:set var="isTask" value="${fn:containsIgnoreCase(jspName,'task')}" />

<script type="text/javascript">
	$(document).ready(function(){
		var lowMenuIdx;
		<c:choose>
			<c:when test="${isPblanc}">
			lowMenuIdx = 1;	
			</c:when>
			<c:otherwise>
				<c:choose>
					<c:when test="${!empty searchVO}">
						<c:set var="menuPageTp" value="${searchVO.pageTp}" />
					</c:when>
					<c:otherwise>
						<c:set var="menuPageTp" value="${searchVO1.pageTp}" />
					</c:otherwise>
				</c:choose>				
				switch("${menuPageTp}")
				{
					case ""   : lowMenuIdx = 2; break;
					case "01" : lowMenuIdx = 3; break;
					case "02" : lowMenuIdx = 4; break;
					case "03" : lowMenuIdx = 5; break;
				}
			</c:otherwise>
		</c:choose>
		$(".submenu>ul>li:nth-child("+lowMenuIdx+")").addClass("actived");
		
		<c:import charEncoding="utf-8" url="/pohangTP/inc/menuTotCntList.do">
			<c:param name="menuNm" value="subMenu05" />
		</c:import>
	});
</script>

<div class="submenu">
<%--   <button type="button" class="btn_b bgcolor09" onClick="location.href='<c:url value='/pohangTP/TbSdrs/pblancWrite.do'/>'">공고 등록</button> --%>
  <h2>연구성과 관리</h2>
  <ul>
    <!-- badge 게시판 총 게시물 수 -->
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"><h3 class="h3border-sy">공고정보관리<span class="badge" id="lowMenu1">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList.do'/>"><h3 class="h3border-sy">과제신청관리<span class="badge" id="lowMenu2">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList01.do'/>"><h3 class="h3border-sy">진행과제관리<span class="badge" id="lowMenu3">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList02.do'/>"><h3 class="h3border-sy">완료과제관리<span class="badge" id="lowMenu4">0</span></h3></a></li>
    <li class="<c:if test=''></c:if>"><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList03.do'/>"><h3 class="h3border-sy">미신청과제관리<span class="badge" id="lowMenu5">0</span></h3></a></li>
  </ul>
</div>