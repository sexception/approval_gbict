<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>통합포털</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/bootstrap.min.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/endless.min.css' />">
</head>

<!-- <script>
var host = location.host.toLowerCase();
var currentAddress = location.href;
var diffAddress = location.href;

if (document.location.protocol == 'http:') {
      currentAddress = currentAddress.replace("http:", "https:");
      document.location.href = currentAddress;
}
</script> -->
<script type="text/javascript">
	function Login() {
		if (document.f_login.id.value == "") {
			alert("아이디를 입력하세요");
			document.f_login.id.focus();
		} else if (document.f_login.password.value == "") {
			alert("비밀번호를 입력하세요");
			document.f_login.password.focus();
		} else {
			document.f_login.action = "<c:url value='/pohangTp/actionLogin.do'/>";
			document.f_login.submit();
		}
	}

	function fnInit() {
		if ("${message}" != "") {
			alert("${message}");
		}
	}
	
	function fn_ForgetMemberPopup() {
		window.open('<c:url value='/pohangTp/popupForgetId.do'/>', 'popup',
				'height=360,width=600,left=300,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no');
	}
</script>

<body onLoad="fnInit();">
	<div class="login-wrapper">
		<div class="text-center">
			<h2 class="fadeInUp animation-delay8" style="font-weight: 600">
				<img src="<c:url value='/images/pohangTp/common/hubiz/hubizict_logo_1.png'/>" alt="">
				<%-- <img src="<c:url value='/images/pohangTp/common/hubiz/systemlogo2.png'/>" alt=""> --%>
				<!-- <span class="text-success">SYSTEM</span> <span style="color: #ccc; text-shadow: 0 1px #fff">MEMBER</span>-->
			</h2>
		</div>
		<div class="login-widget animation-delay1">
			<div class="panel panel-default">
				<div class="panel-heading clearfix">
					<div class="pull-left">
						<i class="fa fa-lock fa-lg"></i> 로그인
					</div>
				</div>
				<div class="panel-body">
					<form name="f_login" class="loginForm" method="post">
						<input name="method" type="hidden" value="login">
						<input name="refer" type="hidden" value="">
						<input name="memtype" id="memtype" type="hidden" value="p">
						<div class="form-group">
							<label>아이디</label>
							<input type="text" name="id" placeholder="아이디" class="form-control input-sm bounceIn animation-delay2" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
						</div>
						<div class="form-group">
							<label>패스워드</label>
							<input type="password" name="password" placeholder="패스워드" class="form-control input-sm bounceIn animation-delay4" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
						</div>
						<div class="seperator"></div>
						<div class="form-group">
							<a href="#" onclick="javascript:fn_ForgetMemberPopup();">아이디/비밀번호 찾기</a>
						</div>
						<hr />
						<button class="btn btn-success btn-sm bounceIn animation-delay5 pull-right" style="cursor: pointer;" onclick="javascript:Login();" type="button">로그인</button>
						<input name="userSe" type="hidden" value="USR">
						<input name="j_username" type="hidden" />
					</form>
				</div>
			</div>
		</div>
	</div>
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
</body>
</html>
