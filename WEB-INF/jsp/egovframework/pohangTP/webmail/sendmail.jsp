<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
	String send = EgovProperties.getProperty("webmail.send");
	pageContext.setAttribute("send", send);
%>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' /> "></script>

<form id="mail" name="mail" action="<c:out value='${send }'/>" method="post">
	<input type="hidden" name="cmd" value="form" />
	<input type="hidden" name="user_account" value="${webmail.user_account}" />
	<input type="hidden" name="content_type" value="text/html" />
	<input type="hidden" name="save" value="" />
	<input type="hidden" name="to" value="${webmail.to}" />
	<input type="hidden" name="subject" value="${webmail.subject}" />
	<input type="hidden" name="content" value="${webmail.content}" />
	<input type="hidden" name="self_close" value="" />
	<input type="hidden" name="attachment" value="" />
	<input type="hidden" name="pass" value="" />
	<input type="hidden" name="no_layout" value="1" />
</form>

<script>
(function() {
	$('#mail').submit();
})();
</script>