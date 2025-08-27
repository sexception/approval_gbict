<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />

 <script>
$(document).ready(function() {
	$("#3").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
  <div class="subTitle">
    <h2>알림마당</h2>
  </div>
  <ul class="leftmenu">
   	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'gbictNews')}">class="active"</c:if>><span>새소식</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs111"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'crdnsPublic')}">class="active"</c:if>><span>유관기관공고</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs112"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'bidNotice')}">class="active"</c:if>><span>입찰공고</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs113"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'empmNotice')}">class="active"</c:if>><span>채용공고</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs114"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'mediaReport')}">class="active"</c:if>><span>언론기사</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs115"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'reportNews')}">class="active"</c:if>><span>보도자료</span></a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs116"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'newsLetter')}">class="active"</c:if>><span>뉴스레터</span></a></li>
  </ul>
</div>
