<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=/egovframework/eplatform/clsub/inc/Header" />

<script>
function fn_egov_inqire_notice(nttId, bbsId) {
	if (bbsId == "")
		return false; //20150508
	document.subForm.nttId.value = nttId;
	document.subForm.bbsId.value = bbsId;
	
	document.subForm.action = "<c:url value='/eplatform/clsub/BoardControllView.do'/>";
	document.subForm.submit();
	
	}

</script>

<form name="subForm" method="post">
	<input type="hidden" name="nttId" />
	<input type="hidden" name="bbsId" />
	<input type="hidden" name="bbsTyCode" value="<c:out value='${brdMstrVO.bbsTyCode}'/>" />
	<input type="hidden" name="bbsAttrbCode" value="<c:out value='${brdMstrVO.bbsAttrbCode}'/>" />
	<input type="hidden" name="authFlag" value="<c:out value='${brdMstrVO.authFlag}'/>" />
</form>

<body>
	<section id="wrap">
		<article id="main">
			<section class="mainvisual">
				<ul id="content-slider" class="content-slider">
					<li><img src="<c:url value='/images/clsub/mainvisual01.png'/>" alt=""></li>
					<li><img src="<c:url value='/images/clsub/mainvisual01.png'/>" alt=""></li>
					<li><img src="<c:url value='/images/clsub/mainvisual01.png'/>" alt=""></li>
				</ul>
			</section>
			<section class="contents">
				<aside class="qlink">
					<ul>
						<li class="icon_01"><a href="<c:url value='/eplatform/clsub/business.do'/>"><span class="icon"></span>사업소개</a></li>
						<li class="icon_02"><a href="<c:url value='/eplatform/clsub/BizRes/bizResult2015.do'/>"><span class="icon"></span>사업성과</a></li>
						<li class="icon_03"><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs041"/>&bbsAttrbCode=BBSA03"><span class="icon"></span>홍보성과</a></li>
						<li class="icon_04"><a href="<c:url value='/eplatform/clsub/context/contextFaQ.do'/>"><span class="icon"></span>자주하는 질문</a></li>
						<li class="icon_05"><a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs081"/>&bbsAttrbCode=BBSA03"><span class="icon"></span>관련 자료실</a></li>
					</ul>
				</aside>
				<aside class="latest">
					<!-- 최근게시물 -->
					<div class="tapOn">
						<h3>
							<a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03"><strong>공지</strong>사항</a>
						</h3>
					</div>
					<div class="morebtn" style="display: block;">
						<a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs051"/>&bbsAttrbCode=BBSA03" title="공지사항 더보기"><img src="<c:url value='/images/clsub/morebtn.png'/>"
								alt="공지사항 더보기"></a>
					</div>
					<!-- 공지사항 최근 게시물 리스트 -->
					<div class="tapDetail" style="display: block;">
						<div class="latestlist2">
							<c:forEach items="${resultList051}" var="result" varStatus="status" end="5">
								<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"> <span class="title"> <c:out value="${result.nttSj}" />
								</span><span class="date"><c:out value="${result.frstRegisterPnttm}" /></span></a>
								<br />
							</c:forEach>
							<c:if test="${empty resultList051}">
								<span class="title">게시물이 없습니다.</span>
							</c:if>
						</div>
					</div>
					<!-- // 공지사항 최근 게시물 리스트 -->
				</aside>
				<aside class="news">
					<div class="tapOn">
						<h3>
							<a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03"><strong>보도</strong>자료</a>
						</h3>
					</div>
					<div class="morebtn" style="display: block;">
						<a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03" title="보도자료 더보기"><img src="<c:url value='/images/clsub/morebtn.png'/>"
								alt="보도자료 더보기"></a>
					</div>
					<!-- 공지사항 최근 게시물 리스트 -->
					<div class="tapDetail" style="display: block;">
						<a href="<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=<spring:message code="bbs061"/>&bbsAttrbCode=BBSA03"><p class="newsimg">
								<img src="<c:url value='/images/clsub/newimg01.png'/>" alt="">
							</p>
							<p class="newstitle">AST Conference 2016</p>
							<p class="newstxt">2014년 여름, 자동차 분야 해외 전문가(joacnim wegener, berner&mattner) 특강에서 보내주신 관심과 성원에 힘입어 2016년 3월 21일 월요일! 자동차 분야 SW 테스팅 주제를 가지고</p></a>
					</div>
					<!-- // 공지사항 최근 게시물 리스트 -->
				</aside>
				<aside class="popupzone">
					<h3>
						<strong>팝업</strong>존
					</h3>
					<ul id="content-slider2" class="content-slider">
						<li><img src="<c:url value='/images/clsub/popupzone01.png'/>" alt=""></li>
						<li><img src="<c:url value='/images/clsub/popupzone01.png'/>" alt=""></li>
						<li><img src="<c:url value='/images/clsub/popupzone01.png'/>" alt=""></li>
					</ul>
				</aside>
			</section>
		</article>

		<div id="footer">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Footer" />
		</div>
	</section>
</body>
</html>