<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />

 <script>
$(document).ready(function() {
	$("#4").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
  <div class="subTitle">
    <h2>참여마당</h2>
  </div>
  <ul class="leftmenu">
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'contextData')}">class="active"</c:if>><span>관련 자료실</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/context/qustr.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'qustr')}">class="active"</c:if>><span>설문조사</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/context/companylist.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'companylist')}">class="active"</c:if>><span>기업편람</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs118"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'statistics')}">class="active"</c:if>><span>통계/정책 자료</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs119"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'gbictBbs')}">class="active"</c:if>><span>센터에 바란다</span></a></li>  </ul>
</div>
