<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<script>
$(document).ready(function() {
	$("#5").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
	<div class="subTitle">
		<h2>참여마당</h2>
	</div>
	<ul class="leftmenu">
		<li><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'FaQ')}">class="active"</c:if>>자주하는 질문</a></li>
		<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs071"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'QnA')}">class="active"</c:if>>묻고 답하기</a></li>
		<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs081"/>&bbsAttrbCode=BBSA03" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'Data')}">class="active"</c:if>>관련 자료실</a></li>
	</ul>
</div>
