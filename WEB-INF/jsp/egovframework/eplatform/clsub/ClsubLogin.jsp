<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Header" />

<script type="text/javascript">
	function clsubLogin() {
		if (document.f_login.id.value == "") {
			alert("아이디를 입력하세요");
			document.f_login.id.focus();
		} else if (document.f_login.password.value == "") {
			alert("비밀번호를 입력하세요");
			document.f_login.password.focus();
		} else {
			document.f_login.action = "<c:url value='/eplatform/clsub/actionLogin.do'/>";
			document.f_login.submit();
		}
	}

	function fnInit() {
		if ("${message}" != "") {
			alert("${message}");
		}
	}
	
	function logout(){
		alert("로그아웃 하셨습니다.");
		location.href = "<c:url value='/eplatform/clsub/actionLogout.do'/>";
	}
</script>

<body onload="fnInit()">
	<section id="wrap">
		<div class="location_wrap">
			<div class="location">
				<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>이용안내</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>로그인</strong>
			</div>
		</div>
		<c:if test="${isAuthenticated eq false or isAuthenticated == null}">
				<div id="contents_wrap">
			<div id="contents">
				<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/leftmenu06" />
				<div class="right_wrap">
		        <div class="right_top05">
		          <h3 class="rtop_title">로그인</h3>
		          <p class="rtop_subtxt"><strong>경북SW융합클러스터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.</p>
		        </div>
		        <div class="subcontents"> 
		          <form name="f_login" class="loginForm"  method="post" onsubmit="javascript:clsubLogin(); return false;" action="<c:url value='/eplatform/clsub/actionLogin.do'/>">
		            <input name="method" type="hidden" value="login">
		            <input name="refer" type="hidden" value="">
		            <input name="memtype" id="memtype" type="hidden" value="p">
		            <div class="formText">
		              <div class="idpwText">아이디<br>
		                비밀번호</div>
		              <div class="idpwInput">
		                <input name=id title="아이디" class="width200" id="id" autofocus type="text">
		                <br>
		                <input name="password" title="비밀번호" class="width200" id="password" onkeypress="javascript:if (event.keyCode == 13) { clsubLogin(); }" type="password">
		              </div>
		              <div class="loginBtn">
		                <input style="cursor: pointer;" type="submit" value="로그인">
		              </div>
		            </div>
		            <input name="userSe" type="hidden" value="USR">
		            <input name="j_username" type="hidden"/>
		          </form>
		        </div>
		      </div>
		    </div>
		
		</c:if>
		<c:if test="${isAuthenticated eq true}">
			<script type="text/javascript">
				logout();
			</script>
		</c:if>
		
		<div id="footer">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Footer" />
		</div>
	</section>
</body>
</html>