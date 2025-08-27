<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
 <%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<script>
$(document).ready(function() {
	$("#3").attr('class', 'has-sub active');
});
</script>

<div class="left_wrap">
  <div class="subTitle">
    <h2>사업성과</h2>
  </div>
  <ul class="leftmenu">
   	<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>" <c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'bizResult')}">class="active"</c:if>><span>사업성과</span></a></li>
	<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs041"/>&bbsAttrbCode=BBSA03"<c:if test="${fn:containsIgnoreCase(pageContext.request.requestURI,'PuResult')}">class="active"</c:if>><span>홍보성과</span></a></li>
  </ul>
</div>
