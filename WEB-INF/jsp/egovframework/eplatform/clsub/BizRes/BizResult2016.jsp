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
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>">1차년도(2015년)</a></li>
							<li class="actived"><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2016.do'/>">2차년도(2016년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2017.do'/>">3차년도(2017년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2018.do'/>">4차년도(2018년)</a></li>
							<li><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2019.do'/>">5차년도(2019년)</a></li>
						</ul>
						<div class="space100"></div>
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