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
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>">지역SW성장지원사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult02.do'/>">지역SW융합제품상용화지원사업</a></li>
						<li class="actived"><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult03.do'/>">경북SW융합클러스터사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult04.do'/>">ICT융합실증확산사업</a></li>
					</ul>
					<div class="space100"></div>
					<div class="tabpage">
						<h4>
							<strong>경북</strong>SW융합클러스터사업<span>* 2015년도 성과</span>
						</h4>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;글로벌級 R&amp;D 기술개발(지정 : 3, 자유 : 10개)
						</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/gscc/bu_result01.png'/>" alt="">
						<div class="space60"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;스타級 벤처 기업육성 생태계 조성
						</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/gscc/bu_result02.png'/>" alt="">
						<div class="space60"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;명품級 창의SW아카데미 구축 및 운영
						</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/gscc/bu_result03.png'/>" alt="">
						<div class="space60"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i>&nbsp;최고級 산학연 네트워크 구축
						</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/gscc/bu_result04.png'/>" alt="">
					</div>
					<div class="space60"></div>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
