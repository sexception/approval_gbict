<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>센터소개</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>비전</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<div class="left_wrap">
				<div class="subTitle">
					<h2>센터소개</h2>
				</div>
				<ul class="leftmenu">
					<li><a href="<c:url value='/eplatform/gscc/greeting/greeting.do'/>" class="">인사말</a></li>
					<li><a href="<c:url value='/eplatform/gscc/greeting/history.do'/>" class="">연혁</a></li>
					<li><a href="<c:url value='/eplatform/gscc/greeting/vision.do'/>" class="active">비전</a></li>
					<li><a href="<c:url value='/eplatform/gscc/greeting/group.do'/>" class="">조직도</a></li>
					<li><a href="<c:url value='/eplatform/gscc/greeting/ci.do'/>" class="">CI소개</a></li>
					<li><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>" class="">찾아오시는 길</a></li>
				</ul>
			</div>
			<div class="right_wrap">
				<div class="right_top01">
					<h3 class="rtop_title">비전</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<img src="<c:url value='/images/gscc/vision.png'/>" alt="비전">
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />