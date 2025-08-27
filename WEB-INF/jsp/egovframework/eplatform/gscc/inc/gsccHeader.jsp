<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>경북SW융합센터</title>
<!--[if lt IE 9]>
<script src="//html5shiv.googlecode.com/svn/trunk/html5.js"></script>
<![endif]-->
<link rel="stylesheet" type="text/css" href="<c:url value='/css/gscc/swcenter.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/gscc/board.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/gscc/lightslider.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/font-awesome.min.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.bxslider.min.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/lightslider.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/common.js' />"></script>
<script src="<c:url value='/js/bootstrap.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript">
	$(document).ready(function() {
		aObj = document.getElementById('nav').getElementsByTagName('a');
		for (i = 0; i < aObj.length; i++) {
			if (document.location.href.indexOf(aObj[i].href) >= 0) {
				aObj[i].className = 'has-sub active'; 
			}
		}
	});

// 	$(document).keydown(function(e) {
// 		if (e.target.nodeName != "INPUT" && e.target.nodeName != "TEXTAREA") {
// 			if (e.keyCode === 8) {
// 				return false;
// 			}
// 		}
// 		window.history.forward(0);
// 	});
	
	$('#myModal').on('shown.bs.modal', function() {
		$('#myInput').focus()
	})
</script>

</head>
<section id="wrap">
<header id="header_wrap">
	<section class="hline">
		<ul class="toplink">
			<li><a href="http://gbict.kr">HOME</a></li>
			<li><a href="#" data-toggle="modal" data-target="#myModal">SITEMAP</a></li>
		</ul>
	</section>
	<!-- Modal -->
	<div class="modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">경북SW융합센터 사이트맵</h4>
				</div>
				<div class="modal-body">
					<ul>
						<li><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>">센터소개</a>
							<ul>
								<li><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>"><span>인사말</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/greeting/history.do'/>"><span>연혁</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/greeting/vision.do'/>"><span>비전</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/greeting/group.do'/>"><span>조직도</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/greeting/ci.do'/>"><span>CI소개</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>"><span>찾아오시는 길</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>">사업안내</a>
							<ul>
								<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>"><span>사업소개</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>"><span>추진성과</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs091"/>&bbsAttrbCode=BBSA03"><span>사업공고</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03">알림마당</a>
							<ul>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03"><span>새소식</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs111"/>&bbsAttrbCode=BBSA03"><span>유관기관공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs112"/>&bbsAttrbCode=BBSA03"><span>입찰공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs113"/>&bbsAttrbCode=BBSA03"><span>채용공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs114"/>&bbsAttrbCode=BBSA03"><span>언론기사</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs115"/>&bbsAttrbCode=BBSA03"><span>보도자료</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs116"/>&bbsAttrbCode=BBSA03"><span>뉴스레터</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03">참여마당</a>
							<ul>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03"><span>관련 자료실</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/context/qustr.do'/>"><span>설문조사</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/context/companylist.do'/>"><span>기업편람</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs118"/>&bbsAttrbCode=BBSA03"><span>통계/정책 자료</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs119"/>&bbsAttrbCode=BBSA03"><span>센터에 바란다</span></a></li>
							</ul></li>
					</ul>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
	<section class="header">
		<section class="logo">
			<h1>
				<a href="http://gbict.kr"><img src="<c:url value='/images/gscc/tlogo.png'/>" alt="경북SW융합센터"></a>
			</h1>
		</section>
		<nav class="gnb" id="nav">
			<ul>
				<li id="1" class="has-sub "><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>">센터소개</a>
					<ul>
						<li><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>"><span>인사말</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/greeting/history.do'/>"><span>연혁</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/greeting/vision.do'/>"><span>비전</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/greeting/group.do'/>"><span>조직도</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/greeting/ci.do'/>"><span>CI소개</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>"><span>찾아오시는 길</span></a></li>
					</ul></li>
				<li id="2" class="has-sub "><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>"><span>사업안내</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>"><span>사업소개</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>"><span>추진성과</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs091"/>&bbsAttrbCode=BBSA03"><span>사업공고</span></a></li>
					</ul></li>
				<li id="3" class="has-sub"><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03">알림마당</a>
					<ul>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03"><span>새소식</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs111"/>&bbsAttrbCode=BBSA03"><span>유관기관공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs112"/>&bbsAttrbCode=BBSA03"><span>입찰공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs113"/>&bbsAttrbCode=BBSA03"><span>채용공고</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs114"/>&bbsAttrbCode=BBSA03"><span>언론기사</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs115"/>&bbsAttrbCode=BBSA03"><span>보도자료</span></a></li>
								<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs116"/>&bbsAttrbCode=BBSA03"><span>뉴스레터</span></a></li>
					</ul></li>
				<li id="4" class="has-sub"><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03">참여마당</a>
					<ul>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03"><span>관련 자료실</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/context/qustr.do'/>"><span>설문조사</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/context/companylist.do'/>"><span>기업편람</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs118"/>&bbsAttrbCode=BBSA03"><span>통계/정책 자료</span></a></li>
						<li><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs119"/>&bbsAttrbCode=BBSA03"><span>센터에 바란다</span></a></li>
					</ul></li>
			</ul>
		</nav>
	</section>
</header>
<!-- //로고 및 타이틀 끝 -->
