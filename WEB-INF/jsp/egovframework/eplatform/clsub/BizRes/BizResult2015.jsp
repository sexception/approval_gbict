<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Header" />

<body>
	<section id="wrap">
		<div class="location_wrap">
			<div class="location">
				<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>사업성과</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>사업성과</strong>
			</div>
		</div>
		<div id="contents_wrap">
			<div id="contents">
				<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/leftmenu03" />
				<div class="right_wrap">
					<div class="right_top03">
						<h3 class="rtop_title">사업성과</h3>
						<p class="rtop_subtxt">
							<strong>경북SW융합클러스터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
						</p>
					</div>
					<div class="subcontents">
						<ul class="tabmenu">
							<li class="actived"><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>">1차년도(2015년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2016.do'/>">2차년도(2016년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2017.do'/>">3차년도(2017년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2018.do'/>">4차년도(2018년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2019.do'/>">5차년도(2019년)</a></li>
						</ul>
						<div class="space100"></div>
						<h4>
							<strong>사업</strong>성과
						</h4>
						<h5>1) 級이 다른 SW융합 거점 구축 및 기반조성</h5>
						<div class="space10"></div>
						<p>
							- 경북SW융합클러스터 전담조직 구성 및 운영<br> - 경북ICT융합산업진흥원 설립을 위한 TFT 구성<br> - 거점센터(포항), 지원센터(경산,구미) 3개 권역 SW융합클러스터센터 구축을 통한 Triple Cluster 구축
						</p>
						<div class="space60"></div>
						<h5>2) 글로벌級 R&amp;D 기술개발(지정 : 3, 자유 : 10개)</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/clsub/bu_result01.png'/>" alt="">
						<div class="space60"></div>
						<h5>3) 스타級 벤처 기업육성 생태계 조성</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/clsub/bu_result02.png'/>" alt="">
						<div class="space60"></div>
						<h5>4) 명품級 창의SW아카데미 구축 및 운영</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/clsub/bu_result03.png'/>" alt="">
						<div class="space60"></div>
						<h5>5) 최고級 산학연 네트워크 구축</h5>
						<div class="space20"></div>
						<img src="<c:url value='/images/clsub/bu_result04.png'/>" alt="">
					</div>
				</div>
			</div>
		</div>
		<div id="footer">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Footer" />
		</div>
	</section>
</body>
</html>