<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<div class="left_wrap">
	<div class="subTitle">
		<h2>이용안내</h2>
	</div>
	<ul class="leftmenu">
	<c:if test="${isAuthenticated eq true}">
		<li><a href="<c:url value='/eplatform/clsub/clsubLogin.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'Login')}">class="active"</c:if>>로그아웃</a></li>
	</c:if>
	<c:if test="${isAuthenticated eq false or isAuthenticated == null}">
		<li><a href="<c:url value='/eplatform/clsub/clsubLogin.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'Login')}">class="active"</c:if>>로그인</a></li>
	</c:if>
		<li><a href="<c:url value='/eplatform/clsub/private.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'Private')}">class="active"</c:if>>개인정보처리방침</a></li>
		<li><a href="<c:url value='/eplatform/clsub/emailSecurity.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'EmailSecurity')}">class="active"</c:if>>이메일무단수집거부</a></li>
	</ul>
</div>
