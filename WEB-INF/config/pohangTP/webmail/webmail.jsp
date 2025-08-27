<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
	LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	String userId = loginVO.getId();
	if ( userId.equals("webmaster") || userId.equals("admin") ) {
		userId = "webmaster";
	}
	String webmailUrl = EgovProperties.getProperty("webmail.login") + "?user_account=" + userId;
	pageContext.setAttribute("webmailUrl", webmailUrl);
%>

	<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

	<div style="width: 90%; height: 100%; position: absolute; margin-left: 70px; margin-top: 3px;">
		<iframe src="<c:out value='${webmailUrl }'/>" type="text/html" title="웹메일" style="width: 100%; height: 100%; min-height: 700px;"></iframe>
		<%-- <object data="<c:out value='${webmailUrl }'/>" type="text/html" title="웹메일" style="width: 100%; height: 100%; min-height: 700px;"></object> --%> 
	</div>

	<%-- <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" /> --%>
