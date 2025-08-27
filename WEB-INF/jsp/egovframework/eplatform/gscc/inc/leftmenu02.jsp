<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />

 <script>
$(document).ready(function() {
	$("#2").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
  <div class="subTitle">
    <h2>사업안내</h2>
  </div>
  <ul class="leftmenu">
  <li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'bizIntrcn')}">class="active"</c:if>>사업소개</a></li>
    <li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'prtnResult')}">class="active"</c:if>>추진성과</a></li>
	<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs091"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(jspName,'bizNotice')}">class="active"</c:if>>사업공고</a></li>
  </ul>
</div>
