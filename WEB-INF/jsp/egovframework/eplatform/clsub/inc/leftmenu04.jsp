<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
 <%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
 
 <script>
$(document).ready(function() {
	$("#4").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
	<div class="subTitle">
		<h2>알림마당</h2>
	</div>
	<ul class="leftmenu">
		<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03"<c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'Notice')}">class="active"</c:if>>공지사항</a></li>
		<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03"<c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'news')}">class="active"</c:if>>보도자료</a></li>
	</ul>
</div>
