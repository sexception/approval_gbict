<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>사업안내</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>사업공고</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu02" />
			<div class="right_wrap">
				<div class="right_top02">
					<h3 class="rtop_title">사업소개</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<ul class="tabmenu">
						<li class="actived"><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn01.do'/>">지역SW성장지원사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn02.do'/>">지역SW융합제품상용화지원사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn03.do'/>">경북SW융합클러스터사업</a></li>
						<li><a href="<c:url value='/eplatform/gscc/bizInfo/bizIntrcn04.do'/>">ICT융합실증확산사업</a></li>
					</ul>
					<div class="space100"></div>
					<div class="tabpage">
						<h4>
							<strong>지역</strong> SW성장지원사업
						</h4>
						<div class="linebox">미래창조과학부에서(정보통신산업진흥원) 지역의 SW산업을 활성화 하기 위해, 산업기반 조성, 비즈니스모델 개발, 품질역량 강화 등을 목적으로 추진하는 사업</div>
						<div class="space30"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i> 목적
						</h5>
						SW산업 성장가능성이 높은 19개 지역을 대상으로, 지역 SW기업 지원 5대 중점분야(인력양성, 마케팅지원, 기술지원, 네트워크 구축, 창업지원)를 집중지원<br>
						<div class="space30"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i> 대상
						</h5>
						미래창조과학부 &rarr; 정보통신산업진흥원 &rarr; 지역SW진흥기관 &rarr; 지역SW기업<br>
						<div class="space30"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i> 내용
						</h5>
						SW인력 및 창업전문화 교육사업 외 6개 세부 사업 추진<br>
						<div class="space30"></div>
						<h5>
							<i class="fa fa-th-large" aria-hidden="true"></i> 특징
						</h5>
						타사업과 다르게 19개 지역 진흥원에 일괄적으로 진행하는 연속사업이며, 불특정다수의 기업을 대상으로 지원

					</div>
				</div>
			</div>
		</div>
	</div>
</body>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />