<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<script>
	function fn_ciDown() {
		var url = "<c:url value='/images/gscc/sw_ci.ai'/>";
		window.open(url, "messanger", 'width=' + sw + ',height=' + sh + ',top=' + mt + ',left=' + ml + ',resizable=no,scrollbars=yes');

	}
</script>

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>센터소개</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>CI소개</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu01" />
			<div class="right_wrap">
				<div class="right_top01">
					<h3 class="rtop_title">CI 소개</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<h5>
						<i class="fa fa-th-large" aria-hidden="true"></i> 국영문 조합 가로형(기본형)
					</h5>
					<div class="space05"></div>
					<img src="<c:url value='/images/gscc/ci_img01.png'/>" alt="국영문 가로형(기본형) 시그니처 이미지" class="ci_img">
					<div class="space30"></div>
					<h5>
						<i class="fa fa-th-large" aria-hidden="true"></i> 국영문 조합 세로형
					</h5>
					<div class="space05"></div>
					<img src="<c:url value='/images/gscc/ci_img02.png'/>" alt="국영문 세로형 시그니처 이미지" class="ci_img">
					<div class="space30"></div>
					<h5>
						<i class="fa fa-th-large" aria-hidden="true"></i> 영문 가로형
					</h5>
					<div class="space05"></div>
					<img src="<c:url value='/images/gscc/ci_img03.png'/>" alt="영문 시그니처 이미지" class="ci_img">

					<div class="space30"></div>
					<div class="btngroup" align="center">
						<a href="<c:url value='/images/gscc/sw_ci.ai'/>" download>
							<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_ciDown();">CI다운로드</button>
						</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
