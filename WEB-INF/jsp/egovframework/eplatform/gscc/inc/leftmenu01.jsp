<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />

 <script>
$(document).ready(function() {
	$("#1").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
  <div class="subTitle">
    <h2>센터소개</h2>
  </div>
  <ul class="leftmenu">
    <li><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'greeting')}">class="active"</c:if>>인사말</a></li>
	<li><a href="<c:url value='/eplatform/gscc/greeting/history.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'history')}">class="active"</c:if>>연혁</a></li>
	<li><a href="<c:url value='/eplatform/gscc/greeting/vision.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'vision')}">class="active"</c:if>>비전</a></li>
	<li><a href="<c:url value='/eplatform/gscc/greeting/group.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'group')}">class="active"</c:if>>조직도</a></li>
	<li><a href="<c:url value='/eplatform/gscc/greeting/ci.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'ci')}">class="active"</c:if>>CI소개</a></li>
	<li><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>" <c:if test="${fn:containsIgnoreCase(jspName,'map')}">class="active"</c:if>>찾아오시는 길</a></li>
  </ul>
</div>
