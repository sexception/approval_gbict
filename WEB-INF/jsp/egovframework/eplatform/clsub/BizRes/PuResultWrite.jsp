<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Header" />

</head>
${brdMstrVO1}
<body>
	<section id="wrap">
		<div class="location_wrap">
			<div class="location">
				<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>사업성과</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>홍보성과</strong>
			</div>
		</div>
		<div id="contents_wrap">
			<div id="contents">
				<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/leftmenu03" />
				<div class="right_wrap">
					<div class="right_top03">
						<h3 class="rtop_title">홍보성과</h3>
						<p class="rtop_subtxt">
							<strong>경북SW융합클러스터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
						</p>
					</div>
					<c:import url="/eplatform/clsub/comBbs${actTp}.do"></c:import>
				</div>
			</div>
		</div>

		<div id="footer">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Footer" />
		</div>
	</section>
</body>
</html>