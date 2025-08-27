<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>

<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/schedule.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<div class="submenu">	
	<h2>전표관리</h2>
	<ul>
	<c:if test="${author.indexOf('O') != -1 or author.indexOf('A') != -1}">
		<li>
			<ul>
				<li><a href="<c:url value='/pohangTp/common/fund/fund.do'/>"><h3>결제관리</h3></a></li>		
			</ul>
		</li>
	</c:if>	
		<li>
			<ul>
				<li><a href="<c:url value='/pohangTp/common/fund/fundApproval.do'/>"><h3>전표결재</h3></a></li>	
			</ul>
		</li>
	</ul>
</div>