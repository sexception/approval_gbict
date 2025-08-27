<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>

<script>
function fn_egov_inqire_notice(nttId, bbsId) {
	if (bbsId == "")
		return false; //20150508
	document.subForm.nttId.value = nttId;
	document.subForm.bbsId.value = bbsId;

	if (bbsId == '<spring:message code="bbs119"/>') {
		document.subForm.action = "<c:url value='/eplatform/gscc/context/GoGbictBbsChkPwd.do'/>";
		document.subForm.submit();
	} else {
		document.subForm.action = "<c:url value='/eplatform/gscc/BoardControllView.do'/>";
		document.subForm.submit();
	}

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
	<article id="main">
		<aside class="mainbanner">
			<ul class="bannerSlider2">
				<li><a href="http://cluster.gbict.kr"><img src="<c:url value='/images/gscc/sbanner01.png'/>" alt=""></a></li>
				<li><a href="#"><img src="<c:url value='/images/gscc/sbanner02.png'/>" alt=""></a></li>
				<li><a href="#"><img src="<c:url value='/images/gscc/sbanner03.png'/>" alt=""></a></li>
			</ul>
		</aside>
		<section class="mainvisual">
			<ul id="content-slider" class="content-slider">
				<li><img src="<c:url value='/images/gscc/mainvisual01.png'/>" alt=""></li>
				<li><img src="<c:url value='/images/gscc/mainvisual01.png'/>" alt=""></li>
				<li><img src="<c:url value='/images/gscc/mainvisual01.png'/>" alt=""></li>
			</ul>
		</section>
		<section class="contents">
			<aside class="qlink">
				<ul>
					<li class="icon_01"><a href="<c:url value='/eplatform/gscc/bizInfo/prtnResult01.do'/>"><span class="icon"></span>추진성과</a></li>
					<li class="icon_02"><a href="<c:url value='/eplatform/gscc/greeting/group.do'/>"><span class="icon"></span>조직도</a></li>
					<li class="icon_03"><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs119"/>&bbsAttrbCode=BBSA03"><span class="icon"></span>센터에바란다</a></li>
					<li class="icon_04"><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>"><span class="icon"></span>찾아오시는 길</a></li>
					<li class="icon_06"><a href="http://com.ptp.or.kr/" target="_blank"><span class="icon"></span>사업신청시스템</a></li>
					<li class="icon_05"><a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs117"/>&bbsAttrbCode=BBSA03"><span class="icon"></span>관련 자료실</a></li>
				</ul>
			</aside>
			<aside class="latest">
				<!-- 최근게시물 -->
				<div class="tapOn" id="sub01Tap" onclick="OpenTapDetail(tapGroup1, 0);">
					<h3>
						<strong>사업</strong>공고
					</h3>
				</div>
				<div class="tapOff" id="sub02Tap" onclick="OpenTapDetail(tapGroup1, 1);">
					<h3>
						<strong>새</strong>소식
					</h3>
				</div>
				<div class="tapOff" id="sub03Tap" onclick="OpenTapDetail(tapGroup1, 2);">
					<h3>
						<strong>센터</strong>신문고
					</h3>
				</div>
				<div class="morebtn" id="sub01More" style="display: block;">
					<a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs091"/>&bbsAttrbCode=BBSA03" title="사업공고 더보기"><img src="<c:url value='/images/gscc/morebtn.png'/>" alt="사업공고 더보기"></a>
				</div>
				<div class="morebtn" id="sub02More" style="display: none;">
					<a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs101"/>&bbsAttrbCode=BBSA03" title="새소식 더보기"><img src="<c:url value='/images/gscc/morebtn.png'/>" alt="새소식 더보기"></a>
				</div>
				<div class="morebtn" id="sub03More" style="display: none;">
					<a href="<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=<spring:message code="bbs119"/>&bbsAttrbCode=BBSA03" title="센터신문고 더보기"><img src="<c:url value='/images/gscc/morebtn.png'/>" alt="센터신문고 더보기"></a>
				</div>
				<!-- 사업공고 최근 게시물 리스트 -->
				<div class="tapDetail" id="sub01Detail" style="display: block;">
					<div class="latestlist2">
						<c:forEach items="${resultList091}" var="result" varStatus="status" end="5">
							<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"> <span class="title"> <c:out value="${result.nttSj}" /></span><span
								class="date"><c:out value="${result.frstRegisterPnttm}" /></span></a>
							<br />
						</c:forEach>
						<c:if test="${empty resultList091}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</div>
				</div>
				<!-- // 사업공고 최근 게시물 리스트 -->
				<!-- 새소식 최근 게시물 리스트 -->
				<div class="tapDetail" id="sub02Detail" style="display: none;">
					<div class="latestlist2">
						<c:forEach items="${resultList101}" var="result" varStatus="status" end="5">
							<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"> <span class="title"> <c:out value="${result.nttSj}" /></span><span
								class="date"><c:out value="${result.frstRegisterPnttm}" /></span></a>
							<br />
						</c:forEach>
						<c:if test="${empty resultList091}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</div>
				</div>
				<!-- // 새소식 최근 게시물 리스트 -->
				<!-- 센터신문고 최근 게시물 리스트 -->
				<div class="tapDetail" id="sub03Detail" style="display: none;">
					<div class="latestlist2">
						<c:forEach items="${resultList119}" var="result" varStatus="status" end="5">
							<a href="#" onclick="javascript:fn_egov_inqire_notice('<c:out value='${result.nttId}'/>', '<c:out value='${result.bbsId}'/>');"> <span class="title"> <i class="fa fa-lock"
									aria-hidden="true"></i>&nbsp;<c:out value="${result.nttSj}" /> <span class="reply">[${result.cnt}]</span></span><span class="date"><c:out value="${result.frstRegisterPnttm}" /></span></a>
							<br />
						</c:forEach>
						<c:if test="${empty resultList091}">
							<span class="title">게시물이 없습니다.</span>
						</c:if>
					</div>
				</div>
				<!-- // 센터신문고 최근 게시물 리스트 -->
				<script type="text/javascript">
			OpenTapDetail(tapGroup1, 0);//기본으로 보여질 탭 설정.
		</script>
				<!-- // 최근게시물 -->
			</aside>
			<aside class="business">
				<h3>
					<strong>주요사업</strong>공고
				</h3>
				<ul id="content-slider3" class="content-slider">
					<li><a href="#"><img src="<c:url value='/images/gscc/business01.png'/>" alt="주요사업공고"></a></li>
					<li><a href="#"><img src="<c:url value='/images/gscc/business01.png'/>" alt="주요사업공고"></a></li>
					<li><a href="#"><img src="<c:url value='/images/gscc/business01.png'/>" alt="주요사업공고"></a></li>
				</ul>
			</aside>
			<aside class="popupzone">
				<h3>
					<strong>팝업</strong>존
				</h3>
				<ul id="content-slider2" class="content-slider">
					<li><img src="<c:url value='/images/gscc/popupzone01.png'/>" alt=""></li>
					<li><img src="<c:url value='/images/gscc/popupzone01.png'/>" alt=""></li>
					<li><img src="<c:url value='/images/gscc/popupzone01.png'/>" alt=""></li>
				</ul>
			</aside>
		</section>
	</article>
	<script type="text/javascript">
		$(function(){
		    $('.bannerSlider2').bxSlider({
		     auto: false,
		     autoControls: true,
		     pager: false,
		     displaySlideQty: 3,
		     moveSlideQty: 1,
		     minSlides: 1,
		     maxSlides: 3,
		     moveSlides: 1
		   });
		});
	</script>
</body>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />