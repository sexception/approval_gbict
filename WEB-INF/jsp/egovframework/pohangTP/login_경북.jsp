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


function enterSubmit() {
	if (event.keyCode == 13) {
		actionLogin();
	}
}
</script>
<style>
@import url('https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@100;300;400;500;700;900&display=swap');
/* css reset */
html, body { margin:0; width:100%; min-width:1600px; height:100%; min-height: 840px; padding: 0; font-family: 'Noto Sans KR', sans-serif; font-weight:400; font-size:12px; color:#3c3c3c; line-height:1.7em; overflow-x:auto; -webkit-overflow-scrolling: touch; scroll-behavior: smooth; box-sizing:border-box; }
html, body, div, span, applet, object, iframe, h1, h2, h3, h4, h5, h6, p, blockquote, pre, a, abbr, acronym, address, big, cite, code, del, dfn, em, img, ins, kbd, q, s, samp, small, strike, strong, sub, sup, tt, var, b, u, i, center, dl, dt, dd, ol, ul, li, fieldset, form, label, legend, table, caption, tbody, tfoot, thead, tr, th, td, article, aside, canvas, details, embed, figure, figcaption, footer, header, hgroup, menu, nav, output, ruby, section, summary, time, mark, audio, video { margin:0; padding:0; border:0; vertical-align:baseline;}
a:link, a:hover, a:visited { text-decoration:none;}
h1, h2, h3, h4, h5, h6 { font-weight:normal;}
ol, ul { list-style:none;}
article, aside, details, figcaption, figure, footer, header, hgroup, menu, nav, section { display:block;}
blockquote, q { quotes:none;}
blockquote:before, blockquote:after, q:before, q:after { content:none; }
em { font-style:normal; }
table {  border-spacing:0; word-break:break-all; }
a, a:hover { color:#3c3c3c; }
a:hover { color:#3c3c3c; text-decoration:underline; }
hr { border:none; border-top:1px dashed #ccc; height:0px; }
* { -webkit-box-sizing: border-box; -moz-box-sizing: border-box; box-sizing: border-box;}
/*table title, form title 숨기기*/
legend, caption, .hidden { visibility:hidden; position:absolute; left:-9999em; width:1px;height:1px;margin:0;padding:0;background:none;font-size:0;line-height:0;text-indent:-9999em }

.relative { position:relative; }
.vertical_m { position:relative; top:50%; transform:translateY(-50%);}
.autoY { overflow-y:auto; }
.autoX { overflow-x:auto; }




/** 로그인 ************************************************************************************************************************************************/
.login_wrap { width:100%; height:100%; overflow:hidden; max-width:1920px; margin:0 auto; background: url(/images/custom_ui/bg_main.jpg) 0% 50% no-repeat #fff;background-size:60%; }

.login_form { width:100%; height:100%; }
#loginForm { width:100%; height:100%; }
.login_title { margin-bottom:35px; }
.login_title strong.Initials { color:#013966; font-size:7em; font-weight:900; line-height:1em; display:inline-block; animation:mainShow 0.5s;  animation-delay:0s; animation-fill-mode:both;}
.login_wrap h1 { color:#013966; line-height:1em; font-size:2.7em; font-weight:900 !important; margin-top:5px; animation:mainShow 1s;  animation-delay:0.2s; animation-fill-mode:both;}
.login_title em { margin-top:20px; display:inline-block; color:#9c9c9c; font-weight:600; font-size:1.5em; line-height:1.4em; animation:mainShow 0.5s; animation-delay:.4s; animation-fill-mode:both;}

.login_logo { position:fixed;  top:30px; left:30px; }
.login_wrap .slogan { position:absolute; left:600px; top:50%; text-align:left; font-size:1.8em; font-weight:600; line-height:1.5em; letter-spacing:-1px; color:#013966; }
.login_wrap .slogan p:nth-child(1) { color:#3ca223; }
.login_wrap .slogan p:nth-child(1) em { color:#2698be; }

.login_wrap .object1 { top:18%; left:35%; right:auto; }
.login_wrap .object2 { top:11%; left:12%; right:auto;}
.login_wrap .object3 { top:21%; left:45%; right:auto; }
.login_wrap .object4 { top:43%; left:5%; right:auto;}
.login_wrap .object5 { top:13%; left:30%; right:auto;}

.login_type { width: 100%; margin-bottom: 20px; cursor:pointer; position:relative; z-index:999; background:#fff; animation:mainShow 0.5s; animation-delay:.6s; animation-fill-mode:both;}
.login_type p { width:100%; height:50px; border:1px solid #274c69; border-radius:3px; line-height:50px; border-radius:3px; padding:0 10px; color:#274c69; font-weight:600; position:relative; }

	.login_type p::after,
	.login_type p::before { content: ""; background:#274c69; width:10px; height:2px; border-radius:10px; position: absolute; transition:0.5s;}
	.login_type p::after { transform:rotate(-45deg); top: 23px; right: 15px;}
	.login_type p::before { transform:rotate(45deg); top: 23px; right: 21px; }
	.login_type p.focus::after { transform:rotate(45deg); transition:0.5s; }
	.login_type p.focus::before { transform:rotate(-45deg); transition:0.5s; }

.login_type p.focus { border-radius:3px 3px 0 0; }

.login_option { width:100%; position:absolute; background:#fff; display:none; top:50px; left:0; text-align:center; border-radius:0 0 3px 3px; box-sizing:border-box; border:1px solid #274c69; border-top:none; }
.login_option li { display:inline-block; width:100%; margin-bottom:0 !important; }
.login_option li a { color:#274c69; padding:15px 10px; width:100%; transition: all 0.3s; text-align:left; box-sizing:border-box; display:inline-block; font-weight:600; }
.login_option li:hover a { background:#f1f1f1; }
.login_option li.active { transition: all 0.5s; }
.login_option li.active a { background:#f1f1f1; }
.login_option.on { display:block; }
.login_box { width:50%; height:100%; position:relative; float:right; box-sizing:border-box; }
.login_input { width:350px; position:absolute; top:50%; left:50%; transform:translate(-50%, -50%); }
.login_input ul li { margin-bottom: 10px; }
.login_input ul li label { display: none; }
.login_input ul li input[type="password"],
.login_input ul li input[type="text"] { width: 100%; height: 50px; transition:all 0.5s; border: 1px solid #dfdfdf; background: #fff; border-radius:3px; font-size: 15px; padding-left: 10px; box-sizing:border-box; }
.login_input ul li select { width: 100%; height: 50px; border: 1px solid #dfdfdf; font-size: 15px; padding-left: 6px; box-sizing:border-box; }
.login_input ul li.chk { font-size: 15px; margin: 20px 0; }
.login_input ul li input[type="checkbox"] { margin-right: 5px; vertical-align: -3px; }
.login_input ul li input.btn_login { transition:all 0.5s; width: 100%; height: 50px; margin-top: 6px; border: none; background: #274c69; border-radius:3px; color: #fff; font-size: 15px; font-weight: bold; cursor: pointer; animation:mainShow 0.5s; animation-delay:1.2s; animation-fill-mode:both; }
.login_input ul li input.btn_login:hover { background:#102739; }
.login_input ul li .btn_login_guide {width: 100px !important; right: -250px ;position:relative; cursor:pointer; font-size:13px; animation:mainShow 0.5s; animation-delay:1.4s; animation-fill-mode:both; display:block; text-align:right; margin:0 0 5px 0; background: url(/images/custom/icon_file_down.svg) 10px 50% no-repeat; background-position:right; padding:0 20px 0 0; background-size: 13px;}
.login_input ul li .btn_login_guide:hover{ text-decoration:none !important;}
.login_input ul li .btn_login_guide::before { width:0; height:1px; content:''; display:block; position:absolute; bottom:0; left:50%; background:#333; transform: translate(-50%, 0%); transition: all 0.3s;}
.login_input ul li .btn_login_guide:hover::before { width:100%;}
.login_input ul.btn_idpw { float: left; margin-top: 20px; }
.login_input ul.btn_idpw li { float: left; }
.login_input ul.btn_idpw li:first-child { padding-right: 9px; border-right: 1px solid #d6d6d6; margin-right: 9px; }
.login_input ul.btn_idpw li a { color:#353535; font-size: 15px;}
.login_input ul li input:hover { border:1px solid #666; }

.logininputId { animation:mainShow 0.5s; animation-delay:.8s; animation-fill-mode:both; }
.logininputPass { animation:mainShow 0.5s; animation-delay:1s; animation-fill-mode:both; }




/*브라우저 경고*/
body.banner_show { height:calc(100% - 50px); margin-top:50px; }
/*.ie .sub_content_wrap { height:calc(100% - 178px); }
.ie .content.row3 { height:calc(100% - 181px); }*/

.banner { width:100%; height:50px; min-width:1800px; transition:all 0.5s; background:#fff; opacity:0.7; position:absolute; top:0; left:0; z-index:99; box-shadow:0 0px 10px 0px rgba(0,0,0,0.2); border-bottom:1px solid #ccc; }
.banner:hover { opacity:1; }
.banner_area { width:100%; height:100%; padding:10px 30px 0; position:relative; }
.banner_area em { display:inline-block; margin-right:30px; padding-left:30px; background:url(/images/custom/chrome-logo.svg) 0% 50% no-repeat; background-size:20px; }
.banner_area ul { display:inline-block; }
.banner_area li { display:inline-block; }
.banner_area li a { width:100px; padding:5px 0; display:inline-block; background:#1a73e8; color:#fff; border-radius:2px; text-align:center; }
.banner_area li a:hover { background:#174EA6; }
.banner_area .banner_close { width:20px; height:20px; cursor:pointer; opacity:0.7; transition:0.5s; position:absolute; top:50%; right:30px; transform:translateY(-50%); text-indent:-5000px; background:url(/images/custom/btn_close.png) 50% 50% no-repeat; background-size:20px; }
.banner_area .banner_close:hover { opacity:1; }

.bg_object { position:absolute; }
.object1 { top:15%; right:35%; animation:mainShow 1s; animation-timing-function:ease-in-out; animation-delay:.5s; animation-fill-mode:both;}
.object2 { top:6%; right:12%; animation:mainShow 1.5s; animation-timing-function:ease-in-out; animation-delay:.7s; animation-fill-mode:both;}
.object3 { top:18%; right:45%; animation:mainShow 1s; animation-timing-function:ease-in-out; animation-delay:.9s; animation-fill-mode:both;}
.object4 { top:40%; right:5%; animation:mainShow 1s; animation-timing-function:ease-in-out; animation-delay:1.2s; animation-fill-mode:both;}
.object5 { top:10%; right:30%; animation:mainShow 1s animation-timing-function:ease-in-out;; animation-delay:1.5s; animation-fill-mode:both;}

@keyframes mainShow { 0% { opacity:0; transform:translateY(-50%); } 100% { opacity:1; transform:translateY(0%); } }

.slogan { transition:all .3s ease-in-out; position:absolute; right:100px; top:66%; text-align:right; font-size:1.8em; font-weight:600; line-height:1.5em; letter-spacing:-1px; color:#013966; }
.slogan p:nth-child(1) { color:#3ca223; }
.slogan p:nth-child(1) em { color:#2698be; }
.slogan p:nth-child(1) { animation:mainShow 1s; animation-timing-function:ease-in-out; animation-delay:1.5s; animation-fill-mode:both; }
.slogan p:nth-child(2) { animation:mainShow 1s; animation-timing-function:ease-in-out; animation-delay:1.8s; animation-fill-mode:both; }


.login_input ul li .btn_login_guide {width: 140px !important; right: -210px ;position:relative; cursor:pointer; font-size:13px; animation:mainShow 0.5s; animation-delay:1.4s; animation-fill-mode:both; display:block; text-align:right; margin:0 0 5px 0; background: url(/images/custom_ui/icon_file_down.svg) 10px 50% no-repeat; background-position:right; padding:0 20px 0 0; background-size: 13px;}
.login_input ul li .btn_login_guide:hover{ text-decoration:none !important;}
.login_input ul li .btn_login_guide::before { width:0; height:1px; content:''; display:block; position:absolute; bottom:0; left:50%; background:#333; transform: translate(-50%, 0%); transition: all 0.3s;}
.login_input ul li .btn_login_guide:hover::before { width:100%;}
</style>
</head>
<body onLoad="fnInit();">
<div class="login_wrap">

<!-- login영역 -->
<!-- <form name="f_login" class="loginForm" method="post">
	<input name="method" type="hidden" value="login">
	<input name="refer" type="hidden" value="">
	<input name="memtype" id="memtype" type="hidden" value="p">
	<input name="userSe" type="hidden" value="USR">
	<input name="j_username" type="hidden" />
	
	<fieldset class="login_form">
	<div class="login_box">
		<h1><a href=""></a></h1>
		로고변경시 /css/custom/layout.css 155줄 이미지 변경
		<p class="alignL loginbox_title">통합포털</p>
		<div class="space10"></div>
	
		<div class="login_input">
			<ul>
				<li>
					<label for="id">아이디</label>
					<input type="text" name="id" placeholder="아이디" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
				</li>
				비밀번호
				<li>
					<label for="password">비밀번호</label>
					<input type="password" name="password" placeholder="패스워드" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
				</li>
				<li>
					<input type="button" class="btn_login" onclick="javascript:Login();" value="로그인" > 로그인 
				</li>
				<li>
					<ul class="btn_idpw" >
						<li><a href="#" onClick="javascript:fn_ForgetMemberPopup();">아이디/비밀번호 찾기</a></li> 아이디/비밀번호 찾기
					</ul>
				</li>
			</ul>
		</div>
		
		<div class="clear"></div>
		</div>
	</fieldset>
</form> -->







	<div class="banner" style="display:none;">
		<div class="banner_area">
			<em>이 시스템은 익스프롤러에 최적화 되어 있습니다. 기타 브라우저에서는 전자결재 사용에 지장이 발생할 수 있습니다.</em>
			<ul>
			  <li><a href="<c:url value=''/>">다운로드</a></li>
			</ul>
			<div class="banner_close">close</div>
		</div>
	</div>
	<div class="login_wrap">

		<!-- login영역 -->
		<form name="f_login" id="loginForm" method="post">
		
			<input name="method" type="hidden" value="login">
			<input name="refer" type="hidden" value="">
			<input name="memtype" id="memtype" type="hidden" value="p">
			<input name="userSe" type="hidden" value="USR">
			<input name="j_username" type="hidden" />

			<fieldset class="login_form">
				<div class="login_logo">
					<a href="<c:url value='/' />">
						<img src="<c:url value='/img/new/logo_main_sero_png.png'/>" style="width:380px" alt="로고" />
					</a>
				</div>
 				<div class="bg_object object1">
					<img src="/images/custom_ui/p1.png" alt="">
				</div>
				<div class="bg_object object2">
					<img src="/images/custom_ui/p2.png" alt="">
				</div>
				<div class="bg_object object3">
					<img src="/images/custom_ui/bg_main_object3.png" alt="">
				</div>
				<div class="bg_object object4">
					<img src="/images/custom_ui/bg_main_object4.png" alt="">
				</div>
				<div class="bg_object object5">
					<img src="/images/custom_ui/bg_main_object5.png" alt="">
				</div>
				<div class="slogan">
					<p>
						ICT Industry Promotion Association of, <em>GyeongBuk</em>
					</p>
					<p>경북지역 ICT융합산업 발전을 위한 기업협력체계 구축 및 강화</p>
				</div> 
				<div class="login_box">
					<div class="login_input">
						<div class="login_title">
							<strong class="Initials">GBICT</strong>
							<h1>전자결재시스템-그룹웨어</h1>
							<em>Electronic Document Approval System 
							</em>
						</div>
						<ul>
							<!-- 아이디 -->
							<li class="logininputId">
								<label for="id">아이디</label> <input type="text" name="id" id="id" maxlength="20" title="아이디" placeholder="아이디" onkeyup="enterSubmit();" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
							</li>
							<!-- 비밀번호 -->
							<li class="logininputPass">
								<label for="password">비밀번호</label> <input type="password" name="password" id="password" title="비밀번호" placeholder="비밀번호" onkeyup="enterSubmit();" onkeypress="javascript:if (event.keyCode == 13) { Login(); }">
							</li>
							<li>
								<span style="color: red;">
									<b></b>
								</span>
							</li>
							<li>
								<input type="button" class="btn_login" onclick="Login();" value="로그인">
								<!-- 로그인  -->
							</li>
							<li><a class="btn_login_guide" target="_blank" href="<c:url value="/" />" onclick="fn_ForgetMemberPopup();" title="아이디비밀번호찾기">아이디/비밀번호 찾기</a></li>
						</ul>
					</div>
					<div class="clear"></div>
				</div>
			</fieldset>

		</form>
		<!-- login영역 //-->
	</div>



















<!-- 팝업 폼 -->
<form name="defaultForm" action ="" method="post" target="_blank">
<div style="visibility:hidden;display:none;">
<input name="iptSubmit3" type="submit" value="전송" title="전송">
</div>
</form>
<!-- login영역 //-->


</div>
	<script>
	$(function() {


		// 브라우저 체크
		if(browserInfo() == 'ie') {
			$(".banner").show();
			$(".login_wrap").addClass("banner_show");

			//banner
			$(".banner_close").click(function(){
				$(".banner").hide();
				$(".login_wrap").removeClass("banner_show");
			})
		}
	});
	</script>
<!-- <script type="text/javascript">

//메뉴 상하 가운데 위치시키기
var controlbox = $(".login_wrap").height() / 2;
var controlarrow = $(".login_form").height() / 2;
$(".login_form").css({ top : controlbox - controlarrow });

$(window).resize(function () {
	var controlbox = $(".login_wrap").height() / 2;
	var controlarrow = $(".login_form").height() / 2;
	$(".login_form").css({ top : controlbox - controlarrow });
})
</script> -->
</body>
</html>