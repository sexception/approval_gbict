<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%
 /**
  * @Class Name : EgovLoginUsr.jsp
  * @Description : Login 인증 화면
  * @Modification Information
  * @
  * @  수정일         수정자                   수정내용
  * @ -------    --------    ---------------------------
  * @ 2009.03.03    박지욱          최초 생성
  *   2011.09.25    서준식          사용자 관리 패키지가 미포함 되었을때에 회원가입 오류 메시지 표시
  *   2011.10.27    서준식          사용자 입력 탭 순서 변경
  *  @author 공통서비스 개발팀 박지욱
  *  @since 2009.03.03
  *  @version 1.0
  *  @see
  *
  *  Copyright (C) 2009 by MOPAS  All right reserved.
  */
%>

<!DOCTYPE html>
<html>
<head>
<title>전자결재</title>
<meta http-equiv="content-type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=yes" />
<link rel="stylesheet" type="text/css" href="<c:url value='/css/custom/style.css'/>" />
<link rel="stylesheet" type="text/css" href="<c:url value='/css/custom/layout.css'/>" />

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js' />"></script>
<script type="text/javascript" src='<c:url value='/js/modernizr.min.js' />'></script>
<!-- Pace -->
<script type="text/javascript" src='<c:url value='/js/pace.min.js' />'></script>
<!-- Popup Overlay -->
<script type="text/javascript" src='<c:url value='/js/jquery.popupoverlay.min.js' />'></script>
<!-- Slimscroll -->
<script type="text/javascript" src='<c:url value='/js/jquery.slimscroll.min.js' />'></script>
<!-- Cookie -->
<script type="text/javascript" src='<c:url value='/js/jquery.cookie.min.js' />'></script>
<!-- Endless -->
<script type="text/javascript" src="<c:url value='/js/endless.js' />"></script>

<script type="text/javaScript">
function Login() {
	if (document.f_login.id.value == "") {
		alert("아이디를 입력하세요");
		document.f_login.id.focus();
	} else if (document.f_login.password.value == "") {
		alert("비밀번호를 입력하세요");
		document.f_login.password.focus();
	} else {
		// 아이디 저장
    	saveid(document.f_login);

		document.f_login.action = "<c:url value='/pohangTp/actionLogin.do'/>";
		document.f_login.submit();
	}
}

function saveid(form) {
	var expdate = new Date();
	// 기본적으로 30일동안 기억하게 함. 일수를 조절하려면 * 30에서 숫자를 조절하면 됨
	if (form.checkId.checked) {
		expdate.setTime(expdate.getTime() + 1000 * 3600 * 24 * 30); // 30일
	} else {
		expdate.setTime(expdate.getTime() - 1); // 쿠키 삭제조건
	}
	setCookie("saveid", form.id.value, expdate);
}

function setCookie (name, value, expires) {
    document.cookie = name + "=" + escape (value) + "; path=/; expires=" + expires.toGMTString();
}

function getid(form) {
	form.checkId.checked = ((form.id.value = getCookie("saveid")) != "");
}

function getCookie(cookieName) {
	var search = cookieName + '=';
	var cookie = decodeURIComponent(document.cookie);
	var startIndex, endIndex;

	/* 현재 쿠키가 존재할 경우 */
	if (cookie.length > 0) {
		/* 해당 쿠키명이 존재하는지 검색한 후 존재하면 위치를 리턴. */
		startIndex = cookie.indexOf(cookieName);

		/* 존재한다면 */
		if (startIndex != -1) {
			/* 값을 얻어내기 위해 시작 인덱스 조절 */
			startIndex += cookieName.length;

			/* 값을 얻어내기 위해 종료 인덱스 추출 */
			endIndex = cookie.indexOf(';', startIndex);

			/* 만약 종료 인덱스를 못찾게 되면 쿠키 전체길이로 설정 */
			if (endIndex == -1) {
				endIndex = cookie.length;
			}

			/* 쿠키값을 추출하여 리턴 */
			return unescape(cookie.substring(startIndex + 1, endIndex));
		} else {
			/* 쿠키 내에 해당 쿠키가 존재하지 않을 경우 */
			return "";
		}
	} else {
		/* 쿠키 자체가 없을 경우 */
		return "";
	}
}

function fnInit() {
	getid(document.f_login);

	if ("${message}" != "") {
		alert("${message}");
	}
}

function fn_ForgetMemberPopup() {
	window.open('<c:url value='/pohangTp/popupForgetId.do'/>', 'popup',
			'height=360,width=600,left=300,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no');
}

</script>
</head>
<body onLoad="fnInit();">
<div class="login_wrap">

<!-- login영역 -->
<form name="f_login" class="loginForm" method="post">
	<input name="method" type="hidden" value="login">
	<input name="refer" type="hidden" value="">
	<input name="memtype" id="memtype" type="hidden" value="p">
	<input name="userSe" type="hidden" value="USR">
	<input name="j_username" type="hidden" />

	<fieldset class="login_form">
	<div class="login_box">
		<h1><a href="http://app.gbict.or.kr/"></a></h1>
		<!-- 로고변경시 /css/custom/layout.css 155줄 이미지 변경 -->
		<p class="alignL loginbox_title">통합포털</p>
		<div class="space10"></div>

		<div class="login_input">
			<ul>
				<li>
					<label for="id">아이디</label>
					<input type="text" name="id" placeholder="아이디" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
				</li>
				<!-- 비밀번호 -->
				<li>
					<label for="password">비밀번호</label>
					<input type="password" name="password" placeholder="패스워드" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
				</li>
				<li>
					<input type="button" class="btn_login" onclick="javascript:Login();" value="로그인" > <!-- 로그인  -->
				</li>
				<li>
					<ul class="btn_idpw" >
						<li>
							<div class="checkbox">
								<div class="check">
									<input type="checkbox" name="checkId" class="check2" id="checkId"><label for="checkId">아이디 저장</label>아이디 저장
								</div>
							</div>
						</li> <!-- 아이디 저장 -->
						<li><a href="#" onClick="javascript:fn_ForgetMemberPopup();">아이디/비밀번호 찾기</a></li> <!-- 아이디/비밀번호 찾기 -->
					</ul>
				</li>
			</ul>
		</div>

		<div class="clear"></div>
		</div>
	</fieldset>
</form>


<!-- 팝업 폼 -->
<form name="defaultForm" action ="" method="post" target="_blank">
<div style="visibility:hidden;display:none;">
<input name="iptSubmit3" type="submit" value="전송" title="전송">
</div>
</form>
<!-- login영역 //-->


</div>
<script type="text/javascript">

//메뉴 상하 가운데 위치시키기
var controlbox = $(".login_wrap").height() / 2;
var controlarrow = $(".login_form").height() / 2;
$(".login_form").css({ top : controlbox - controlarrow });

$(window).resize(function () {
	var controlbox = $(".login_wrap").height() / 2;
	var controlarrow = $(".login_form").height() / 2;
	$(".login_form").css({ top : controlbox - controlarrow });
})
</script>
</body>
</html>