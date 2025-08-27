<%-- Footer --%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="egovframework.com.cmm.LoginVO"  %>
<script type="text/javascript">
	$(document).ready(function() {
		$('.bannerSlider').bxSlider({
			auto : false,
			autoControls : true,
			pager : false,
			displaySlideQty : 5,
			moveSlideQty : 1,
			minSlides : 5,
			maxSlides : 5,
			moveSlides : 1
		});
	});
</script>

<footer id="bottom_wrap">
	<aside class="banner_wrap">
		<aside class="banner">
			<ul class="bannerSlider">
				<li><a href="http://www.msip.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner01.png'/>" alt="미래창조과학부"></a></li>
				<li><a href="http://www.nipa.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner02.png'/>" alt="정보통신산업진흥원 (NIPA)"></a></li>
				<li><a href="http://www.gb.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner03.png'/>" alt="경상북도"></a></li>
				<li><a href="http://www.ipohang.org/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner04.png'/>" alt="포항시청"></a></li>
				<li><a href="http://www.gyeongju.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner05.png'/>" alt="경주시"></a></li>
				<li><a href="http://www.gumi.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner06.png'/>" alt="구미시"></a></li>
				<li><a href="http://www.yc.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner07.png'/>" alt="영천시"></a></li>
				<li><a href="http://gbgs.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner08.png'/>" alt="새로운 미래로 함께하는 희망경산"></a></li>
				<li><a href="http://www.chilgok.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner09.png'/>" alt="칠곡군"></a></li>
				<li><a href="http://www.geri.re.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner10.png'/>" alt="구미전자정보기술원"></a></li>
				<li><a href="http://www.gitc.or.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner11.png'/>" alt="(재).경북IT융합산업기술원"></a></li>
				<li><a href="http://www.daegu.ac.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/clsub/banner12.png'/>" alt="대구대학교"></a></li>
			</ul>
		</aside>
	</aside>
	<section class="copyright">
		<ul class="bottom_link">
			<li><a href="<c:url value='/eplatform/clsub/private.do'/>">개인정보처리방침</a></li>
			<li><a href="<c:url value='/eplatform/clsub/emailSecurity.do'/>">이메일무단수집거부</a></li>
			<c:choose>
				<c:when test="${loginVO == null || loginVO.id == null || loginVO.id == ''}">
					<li><a href="<c:url value='/eplatform/clsub/clsubLogin.do'/>">관리자</a></li>
				</c:when>
				<c:otherwise>
					<li><a href="<c:url value='/eplatform/clsub/actionLogout.do'/>">로그아웃</a></li>
				</c:otherwise>
			</c:choose>
			<!-- <li><a href="#">찾아오시는 길</a></li>-->
		</ul>
		<address>
			(37668) 경상북도 포항시 남구 지곡로 394 포항테크노파크[제4벤처동] / T. 054-233-2171 / F.054-223-2299<br> Copyright ⓒ 2016 Gyeongbuk Convergence Agency. All rights reserved.
		</address>
		<div class="bottom_logo">
			<img src="<c:url value='/images/clsub/blogo.png'/>" alt="SW클러스터">
		</div>
	</section>
</footer>
<!-- //Footer -->
