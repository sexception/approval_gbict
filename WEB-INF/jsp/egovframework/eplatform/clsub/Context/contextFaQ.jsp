<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Header" />

<body>
	<section id="wrap">

		<div class="location_wrap">
			<div class="location">
				<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>자주하는 질문</strong>
			</div>
		</div>
		<div id="contents_wrap">
			<div id="contents">
				<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/leftmenu05" />
				<div class="right_wrap">
					<div class="right_top05">
						<h3 class="rtop_title">자주하는 질문</h3>
						<p class="rtop_subtxt">
							<strong>경북SW융합클러스터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
						</p>
					</div>
					<div class="subcontents">
						<script src="<c:url value='/js/faq.js'/>"></script>
						<!-- faq 스크립트 -->
						<div class="btngroup fright">
							<div class="btn01 bgcolor01 showAll">
								<a href="#" onClick="return false">답변 모두 여닫기</a>
							</div>
						</div>
						<div class="faq">
							<ul class="faqBody">
								<li class="article" id="a3">
									<p class="q">
										<a href="#a1"><img src="<c:url value='/images/clsub/qicon.png'/>" alt="질문">&nbsp;&nbsp;자주하는 질문 1 <span class="faqView"><img alt="" src="<c:url value='/images/clsub/faq_icon.png'/>"></span></a>
									</p>
									<div class="a">
										<img src="<c:url value='/images/clsub/aicon.png'/>" alt="답변">
										&nbsp;&nbsp;자주하는 질문 1의 답변 입니다.
									</div>
								</li>
								<li class="article" id="a2">
									<p class="q">
										<a href="#a1"><img src="<c:url value='/images/clsub/qicon.png'/>" alt="질문">&nbsp;&nbsp;자주하는 질문 2 <span class="faqView"><img alt="" src="<c:url value='/images/clsub/faq_icon.png'/>"></span></a>
									</p>
									<div class="a">
										<img src="<c:url value='/images/clsub/aicon.png'/>" alt="답변">
										&nbsp;&nbsp;자주하는 질문 1의 답변 입니다.
									</div>
								</li>
								<li class="article" id="a1">
									<p class="q">
										<a href="#a1"><img src="<c:url value='/images/clsub/qicon.png'/>" alt="질문">&nbsp;&nbsp;자주하는 질문 3 <span class="faqView"><img alt="" src="<c:url value='/images/clsub/faq_icon.png'/>"></span></a>
									</p>
									<div class="a">
										<img src="<c:url value='/images/clsub/aicon.png'/>" alt="답변">
										&nbsp;&nbsp;자주하는 질문 1의 답변 입니다.
									</div>
								</li>
							</ul>
						</div>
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