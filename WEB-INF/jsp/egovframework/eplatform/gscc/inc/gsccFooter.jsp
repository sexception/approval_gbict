<%-- Footer --%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<footer id="bottom_wrap">
    <aside class="banner_wrap">
      <aside class="banner">
        <ul class="bannerSlider">
          <li><a href="http://www.msip.go.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/gscc/banner01.png'/>" alt="미래창조과학부"></a></li>
          <li><a href="http://www.nipa.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/gscc/banner02.png' />" alt="정보통신산업진흥원 (NIPA)"></a></li>
          <li><a href="https://www.nia.or.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/gscc/banner03.png' />" alt="한국정보화진흥원"></a></li>
          <li><a href="http://www.iitp.kr/" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/gscc/banner04.png' />" alt="정보통신기술진흥센터(IITP)"></a></li>
          <li><a href="http://www.gyeongbuk.go.kr/Main/index.html" target="_blank" title="새창으로 열기"><img src="<c:url value='/images/gscc/banner05.png' />" alt="경상북도"></a></li>
        </ul>
      </aside>
    </aside>
    <section class="copyright">
      <ul class="bottom_link">
        <li><a href="<c:url value='/eplatform/gscc/private.do'/>">개인정보처리방침</a></li>
		<li><a href="<c:url value='/eplatform/gscc/emailSecurity.do'/>">이메일무단수집거부</a></li>
        <li><a href="<c:url value='/eplatform/gscc/greeting/map.do'/>">찾아오시는 길</a></li>
        <c:choose>
			<c:when test="${loginVO == null || loginVO.id == null || loginVO.id == ''}">
				<li><a href="<c:url value='/eplatform/gscc/gsccLogin.do'/>">관리자</a></li>
			</c:when>
			<c:otherwise>
				<li><a href="<c:url value='/eplatform/gscc/actionLogout.do'/>">로그아웃</a></li>
			</c:otherwise>
		</c:choose>
      </ul>
      <address>
      (37668) 경상북도 포항시 남구 지곡로 394 포항테크노파크[제4벤처동] / T. 054-233-2171 / F.054-223-2299<br>
      Copyright ⓒ 2016 Gyeongbuk Convergence Agency. All rights reserved.
      </address>
      <div class="bottom_logo"><img src="<c:url value='/images/gscc/blogo.png' />" alt="경북SW융합센터"></div>
    </section>
  </footer>
<script type="text/javascript">
$(function(){
    $('.bannerSlider').bxSlider({
     auto: false,
     autoControls: true,
     pager: false,
     displaySlideQty: 5,
     moveSlideQty: 1,
     minSlides: 1,
     maxSlides: 5,
     moveSlides: 1
   });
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
</html>

<!-- //Footer -->
