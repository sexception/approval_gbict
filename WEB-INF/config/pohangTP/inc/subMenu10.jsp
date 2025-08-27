<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/schedule.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<div class="submenu">
	<h2>관리자</h2>
	<ul>
		<li><h3>설정</h3>
			<ul>
				<li><a href="<c:url value='/admin/comcode/ComCodeDetailList.do'/>">- 공통코드관리</a></li>
				<li><a href="<c:url value='/admin/loginaccess/loginAccessList.do'/>">- 로그인관리</a></li>
			</ul>
		</li>

	</ul>
</div>
