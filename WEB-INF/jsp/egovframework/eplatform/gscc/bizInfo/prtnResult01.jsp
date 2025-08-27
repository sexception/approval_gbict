<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>사업안내</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>추진성과</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu02" />
			<div class="right_wrap">
				<div class="right_top02">
					<h3 class="rtop_title">추진성과</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<ul class="tabmenu">
						<li class="actived"><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>">지역SW성장지원사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult02.do'/>">지역SW융합제품상용화지원사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult03.do'/>">경북SW융합클러스터사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult04.do'/>">ICT융합실증확산사업</a></li>
					</ul>
					<div class="space100"></div>
					<div class="tabpage">
						<h4>
							<strong>지역</strong>SW성장지원사업<span>* 2015년도 성과</span>
						</h4>
						<!-- h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;사업개요
						</h5>
						<div class="space10"></div>
						<strong>사업제목</strong> : 지역SW성장지원사업<br> <strong>사업기간</strong> : 2015. 01 ~ 2015. 12 (1년간)<br> <strong>총사업비</strong> : 417백만원 (국비 167, 도비 100, 포항시 150)<br> <strong>사업목적</strong> :
						지역의 산업 환경과 특성에 맞는 유망 IT&bull;SW업체 발굴 및 집중지원으로 관련기업 지역 정착기반 구축과 지역경제 활성화 도모
						<div class="space30"></div -->
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;15년도 추진실적
						</h5>
						<div class="space10"></div>
						<img src="<c:url value='/images/gscc/support_result.png'/>" alt="">
						<div class="space60"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
