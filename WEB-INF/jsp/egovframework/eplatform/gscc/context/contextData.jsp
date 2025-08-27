<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />
<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<body>
		<div class="location_wrap">
    <div class="location"><span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>관련 자료실</strong></div>
  </div>
  <div id="contents_wrap">
    <div id="contents">
      <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
      <div class="right_wrap">
        <div class="right_top04">
          <h3 class="rtop_title">관련 자료실</h3>
          <p class="rtop_subtxt"><strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.</p>
        </div>
        <c:import url="/eplatform/gscc/comBbs${actTp}.do"></c:import>
      </div>
    </div>
  </div>
</body>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />