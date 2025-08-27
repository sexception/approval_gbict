<%-- 화면 상단 --%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>SW융합클러스터</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta http-equiv="content-language" content="ko">

<link rel="stylesheet" type="text/css" href="<c:url value='/css/clsub/cluster.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/clsub/board.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/clsub/lightslider.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/font-awesome.min.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.bxslider.min.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/lightslider.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/common.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript">

	function logout() {
		if (confirm("로그아웃 하시겠습니까?")) {
			location.replace("<c:url value='/uat/uia/actionLogout.do'/>");
		}
	}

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
	});
</script>

<header id="header_wrap">
	<section class="hline">
		<ul class="toplink">
			<li><a href="http://cluster.gbict.kr">HOME</a></li>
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
					<h4 class="modal-title" id="myModalLabel">SW융합클러스터 사이트맵${code.bbs041}</h4>
				</div>
				<div class="modal-body">
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/business.do'/>">사업소개</a>
							<ul>
								<li><a href="<c:url value='/eplatform/clsub/business.do'/>"><span>사업소개</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/clsub/Schedule.do'/>">사업일정</a>
							<ul>
								<li><a href="<c:url value='/eplatform/clsub/Schedule.do'/>"><span>사업일정</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>">사업성과</a>
							<ul>
								<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>"><span>사업성과</span></a></li>
								<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs041"/>&bbsAttrbCode=BBSA03"><span>홍보성과</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03">알림마당</a>
							<ul>
								<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03"><span>공지사항</span></a></li>
								<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03"><span>보도자료</span></a></li>
							</ul></li>
						<li><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>">참여마당</a>
							<ul>
								<li><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>"><span>자주하는 질문</span></a></li>
								<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs071"/>&bbsAttrbCode=BBSA03"><span>묻고 답하기</span></a></li>
								<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs081"/>&bbsAttrbCode=BBSA03"><span>관련 자료실</span></a></li>
							</ul></li>
					</ul>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
	<!-- //Modal -->
	<section class="header">
		<section class="logo">
			<h1>
				<img src="<c:url value='/images/clsub/tlogo01.png'/>" alt="경북SW융합센터 / SW융합클러스터" usemap="#Map">
				<map name="Map">
					<area shape="rect" coords="-4,0,226,59" href="http://gbict.kr" target="_blank" title="경북SW융합센터 홈페이지 새창">
					<area shape="rect" coords="10,67,267,124" href="http://cluster.gbict.kr" title="SW융합클러스터 메인">
				</map>
			</h1>
		</section>
		<nav class="gnb" id="nav">
			<ul>
				<li id="1" class="has-sub"><a href="<c:url value='/eplatform/clsub/business.do'/>"><span>사업소개</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/business.do'/>"><span>사업소개</span></a></li>
					</ul></li>
				<li id="2" class="has-sub"><a href="<c:url value='/eplatform/clsub/Schedule.do'/>"><span>사업일정</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/Schedule.do'/>"><span>사업일정</span></a></li>
					</ul></li>
				<li id="3" class="has-sub"><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>"><span>사업성과</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>"><span>사업성과</span></a></li>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs041"/>&bbsAttrbCode=BBSA03"><span>홍보성과</span></a></li>
					</ul></li>
				<li id="4" class="has-sub"><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03"><span>알림마당</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03"><span>공지사항</span></a></li>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03"><span>보도자료</span></a></li>
					</ul></li>
				<li id="5" class="has-sub"><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>"><span>참여마당</span></a>
					<ul>
						<li><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>"><span>자주하는 질문</span></a></li>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs071"/>&bbsAttrbCode=BBSA03"><span>묻고 답하기</span></a></li>
						<li><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs081"/>&bbsAttrbCode=BBSA03"><span>관련 자료실</span></a></li>
					</ul></li>
			</ul>
		</nav>
	</section>
</header>

<!-- //로고 및 타이틀 끝 -->