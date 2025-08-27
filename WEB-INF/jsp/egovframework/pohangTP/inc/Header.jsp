<%-- 화면 상단 --%>
<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("user", user);
	pageContext.setAttribute("author", user.getAuthor());

	String userId = user.getId();
	if ( userId.equals("webmaster") || userId.equals("admin") ) {
		userId = "webmaster";
	}
	String webmailUrl = EgovProperties.getProperty("webmail.login") + "?user_account=" + userId;
	pageContext.setAttribute("webmailUrl", webmailUrl);
%>

<c:set var="menuUrl" value="${fn:split(pageContext.request.requestURI, '/')}" />
<c:set var="jspName" value="${menuUrl[fn:length(menuUrl)-1]}" />
<c:set var="sessionId" value="${loginVO.id }" />
<c:set var="uniqId" value="${user.uniqId}" />

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<link href="/favicon.ico" rel="shortcut icon" type="image/x-icon" />
<title>경북ICT융합산업진흥협회 포털</title>
<!--[if lt IE 9]>
<script src="//html5shiv.googlecode.com/svn/trunk/html5.js"></script>
<![endif]-->
<link rel="stylesheet" type="text/css" href="<c:url value='/css/custom_sy.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css' />">
<link href="https://fonts.googleapis.com/css?family=Noto+Sans+KR:100,300,400,500,700,900&amp;subset=korean" rel="stylesheet">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/style.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/popup.css'/>">

<script type="text/javascript" src="<c:url value='/js/jquery-2.2.4.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/navAccordion.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/multiFile.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/context.js' /> "></script>

<!-- jquery ui -->
<link rel="stylesheet" type="text/css" href="<c:url value='/js/jquery-ui/jquery-ui.min.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-ui/jquery-ui.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js' /> "></script>

<script type="text/javascript" src="<c:url value='/js/onlyNumber.js' />"></script>
<style type="text/css">
html {
scrollbar-3dLight-Color: rgba(240, 243, 245, 1);
scrollbar-arrow-color: black;
scrollbar-Face-Color: rgba(240, 243, 245, 1);
scrollbar-Track-Color: rgba(240, 243, 245, 1);
scrollbar-DarkShadow-Color: #000000;
scrollbar-Highlight-Color: rgba(240, 243, 245, 1);
scrollbar-Shadow-Color: rgba(195, 208, 216, 1);
}
.ui-widget
{
    font-size: 12px;
}
</style>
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

/* 사용자 정보 조회 */
(function() {
	var param = 'esntlId='+"<c:out value='${uniqId}'/>";
	$.post('<c:url value="/sppartners/adb/selectProfileJson.do"/>', param, function(user) {
		if( user.loginlog == null ) {
			user.loginlog = '최근접속 : 이력 없음';
		}
		$('.log').text('최근접속 : ' + user.loginlog);
		//최근접속 : 2016-06-08 17:16:34
		$('#ofcpsNm').text(user.ofcpsNm);
		$('#rspofcNm').text(user.rspofcNm);
		$('.footer_rspofcNm').text(user.rspofcNm);
		$('#emailAdres').text(user.systemMail);
		$('#offmTelno').text(user.offmTelno);
		$('.name').text(user.userNm);
		$('.profile_info .name').text( '[' + user.rspofcNm + '] '+  user.userNm);
		$.post('<c:url value="/sppartners/adb/selectAdbDeptParentList.do"/>', 'orgnztId=' + user.orgnztId, function(dept) {
			var deptList = dept.parentDeptList;
			var result = '';
			for (var i = deptList.length - 1; i > -1; i--) {
				var d = deptList[i];
				result += d.orgnztNm + ' ';
			}
			$('#orgnztNm').text(result);
			$('#footer_orgnztNm').text(result);
		});
	});
})();

/* 전자결재 카운트 */
(function() {
	$.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '01'}, function(data) {
		$('.newbox03 .boxnum').html(data);
	});
	$.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '02'}, function(data) {
		$('.newbox02 .boxnum').html(data);
	});
	$.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '02'}, function(data) {
		$('.newbox10 .boxnum').html(data);
	});
	/* $.post("<c:url value='/efd/draft/MainApprovalCnt.do'/>", {'cmd': '03'}, function(data) {
		$('.newbox4 .boxnum').html(data);
	}); */
})();

$(document).ready(function() {
	var esntlId = "<c:out value='${uniqId}'/>";
	var emplyrId = "<c:out value='${sessionId}'/>";

	if(esntlId == "USRCNFRM_00000000000"){
		return;
	}

	/* $.ajax({
		  url :"<c:url value='/pohangTp/getPasswordUnchangedDate.do'/>"
		, data:{"uniqId":esntlId}
		, dataType:"text"
		, success:function(data){
			if(data > 90){
				alert("계정의 비밀번호가 변경된지 90일이 지났습니다. 계정의 비밀번호를 변경해 주시기 바랍니다.");
				var url = "<c:url value='/sppartners/adb/selectPasswordPopup.do?esntlId='/>" + esntlId + '&emplyrId=' + emplyrId + '&cmd=P';
				window.open(url,'','scrollbars=no,menubar=no,left=200,top=200,width=400,height=300, resizable=no,toolbar=no,location=no,status=no');
			}
		}
		, error: function(){
			alert("오류가 발생하였습니다.");
		}
	}); */
	var msg = "<c:out value='${msg}'/>";
	if (msg != "") {
		alert (msg);
	}
});
var ctx = '<%=request.getContextPath()%>';

var Dash_index = "<c:out value='${tbMainviewVO.viewIndex}'/>";
var Dash_collapse = "<c:out value='${tbMainviewVO.viewHidden}'/>";
var Dash_leftmenu = "<c:out value='${tbMainviewVO.leftHidden}'/>";
var Dash_rightmenu = "<c:out value='${tbMainviewVO.rightHidden}'/>";
function trim(arg) {
    return arg.replace(/(^\s*)|(\s*$)/gi, "");
}

//쿠키 저장 함수
function setCookies(cookieName, cookieValue, expireDays) {
    var expireDate = new Date();
    expireDate.setDate(expireDate.getDate() + expireDays);  // 넘겨온 일자 값: 1
    document.cookie = cookieName + "=" + cookieValue + "; path=/; expires=" + expireDate.toGMTString();
}

/* function fn_AccFlg(){

	$.ajax({
		url : "<c:url value='/pohangTp/accFlgChk.do'/>",
		data	: {"dashIndex" : 1},
		dataType: 'json',
		success : function(data) {
			if(data.divId == "NO"){
				alert(data.alert);
				location.href = "<c:url value='/pohangTp/login.do'/>";
			}else{
				console.log("Success accFlg");
			}
		}
	});
} */


function fn_SaveViewIndex(index){

	$.ajax({
		url : "<c:url value='/pohangTp/changeIndex.do'/>",
		data	: {"dashIndex" : index},
		dataType: 'json',
		success : function(data) {
			if(data.divId == "fail.common.login")
				console.log("Error Main View");
			else
				console.log("Success Save");
		}
	});
}


function fn_SaveLeftmenu(leftmenu){

	$.ajax({
		url : "<c:url value='/pohangTp/changeLeftmenu.do'/>",
		data	: {"dashleftmenu" : leftmenu},
		dataType: 'json',
		success : function(data) {
			if(data.divId == "fail.common.login")
				console.log("Error Main View");
			else{
				LeftHidden();
			}
		}
	});
}


function fn_SaveRightmenu(rightmenu){

	$.ajax({
		url : "<c:url value='/pohangTp/changeRightmenu.do'/>",
		data	: {"dashrightmenu" : rightmenu},
		dataType: 'json',
		success : function(data) {
			if(data.divId == "fail.common.login")
				console.log("Error Main View");
			else{
				RightHidden();
			}
		}
	});
}

function fn_SaveViewCollapse(collapse){

	$.ajax({
		url : "<c:url value='/pohangTp/changeCollapse.do'/>",
		data	: {"dashcollapse" : collapse},
		dataType: 'json',
		success : function(data) {
			if(data.divId == "fail.common.login")
				console.log("Error Main View");
			else{
				$(function() {
					$("#Dash").Hidden({
						columns : 3
					});
				});
			}

		}
	});
}
function cookie(l, s, v){
	if (typeof s != "undefined")
    {
        if(l == "Dash-index-Dash"){
        	fn_SaveViewIndex(s);
        	Dash_index = s;
        }
        else if(l == "Dash-collapse-Dash"){
        	fn_SaveViewCollapse(s);
        	Dash_collapse = s;
        }else if(l == "Dash-left-Dash"){
        	fn_SaveLeftmenu(s);
        	Dash_leftmenu = s;
        }else if(l == "Dash-right-Dash"){
        	fn_SaveRightmenu(s);
        	Dash_rightmenu = s;
        }
    }
   	else
    {
        if(l == "Dash-index-Dash"){
        	return Dash_index;
        }
        else if(l == "Dash-collapse-Dash"){
        	return Dash_collapse;
        }else if(l == "Dash-left-Dash"){
        	return Dash_leftmenu;
        }else if(l == "Dash-right-Dash"){
        	return Dash_rightmenu;
        }

    }
}

	// 하위메뉴
	//jQuery(document).ready(function() {
		//Accordion Nav
		/*jQuery('.submenu').navAccordion({
			expandButtonText: '<i class="fa fa-plus"></i>',  //Text inside of buttons can be HTML
			collapseButtonText: '<i class="fa fa-minus"></i>'
		},
		function(){
			console.log('Callback')
		});*/

	//});
	// 탭메뉴
	$('#myTab a').click(function(e) {
		e.preventDefault()
		$(this).tab('show')
	})

	// 툴팁
	$(function() {
		$('[data-toggle="tooltip"]').tooltip()
	})

	// 팝오버 스크립트
	$(function() {
		$('[data-toggle="popover"]').popover()

	})

	$('#CheckboxGroup1_1').on('shown.bs.popover', function() {
		alert();
	})


	function RightHidden(){
    	var A = $('#righthidden');
    	var z = cookie("Dash-right-Dash").split("-");

        var hdn = A.find("div.latest");
        hdn.each(function (index){
        	if (z[index] == "1"){
        		$(this).css("display", "none");
            }else{
            	$(this).css("display", "block");
            }
        });
    }

	function LeftHidden(){
    	var A = $('#navleft');
    	var z = cookie("Dash-left-Dash").split("-");

        var hdn = A.find("li.navleftmenu");
        hdn.each(function (index){
        	if (z[index] == "1"){
        		$(this).css("display", "none");
            }else{
            	$(this).css("display", "block");
            }
        });
    }

	// 서브메뉴, 우측 최근게시물 스크립트
	$(window).load(function() {

		var t = document.cookie.split(";");
		var rightmenu = "rightmenu=";
		var submenu = "submenu=";
		var right;
		var sub;
	    for (var r = 0; r < t.length; r++)
	    {
	        var m = trim(t[r]);
	        if (m.substring(0, rightmenu.length) == rightmenu) {
	        	right = decodeURIComponent(m.substring(rightmenu.length));
	        }else if (m.substring(0, submenu.length) == submenu) {
	        	sub = decodeURIComponent(m.substring(submenu.length));
	        }
	    }

	    if(right ==1){
	    	$(".rbtn").toggleClass("visible");
	    	$('.rlatest').css('display', 'none');
	    }

	    if(sub == 1){
	    	$(".lbtn").toggleClass("lvisible");
	    	$('.submenu').css('display', 'none');
	    }


		$('#loading').fadeOut();

		if ($('.submenu').css('display') == 'block' && $('.rlatest').css('display')== 'none') {
			$('.contents_wrap').css('left', '255px');
			$('.contents_wrap').css('width', 'calc(100% - 255px)');
			$('.subtitle').css('left', '255px');
			$('.subtitle').css('width', 'calc(100% - 0)');
			$('.topbtngroup').css('left', '0');
			$('.topbtngroup').css('width', 'calc(100% - 0)');
//			$('.bottombtngroup').css('left', '200px');
//			$('.bottombtngroup').css('width', 'calc(100% - 0)');
		}
		if ($('.submenu').css('display') == 'block' && $('.rlatest').css('display')== 'block') {
			$('.contents_wrap').css('left', '255px');
			$('.contents_wrap').css('width', 'calc(100% - 585px)');
			$('.subtitle').css('left', '255px');
			$('.subtitle').css('width', 'calc(100% - 0)');
			$('.topbtngroup').css('left', '0');
			$('.topbtngroup').css('width', 'calc(100% - 0)');
//			$('.bottombtngroup').css('left', '200px');
//			$('.bottombtngroup').css('width', 'calc(100% - 0)');
		}
		if ($('.submenu').css('display') == 'none' && $('.rlatest').css('display')== 'block') {
			$('.contents_wrap').css('left', '70px');
			$('.contents_wrap').css('width', 'calc(100% - 365px)');
			$('.subtitle').css('left', '70px');
			$('.subtitle').css('width', 'calc(100% - 0)');
			$('.topbtngroup').css('left', '0');
			$('.topbtngroup').css('width', 'calc(100% - 0)');
//			$('.bottombtngroup').css('left', '70px');
//			$('.bottombtngroup').css('width', 'calc(100% - 0)');
		}
		if ($('.submenu').css('display') == 'none' && $('.rlatest').css('display')== 'none') {
			$('.contents_wrap').css('left', '70px');
			$('.contents_wrap').css('width', 'calc(100% - 70px)');
			$('.subtitle').css('left', '70px');
			$('.subtitle').css('width', 'calc(100% - 0)');
			$('.topbtngroup').css('left', '0');
			$('.topbtngroup').css('width', 'calc(100% - 0)');
//			$('.bottombtngroup').css('left', '70px');
//			$('.bottombtngroup').css('width', 'calc(100% - 0)');
		}




	});

	$(document).ready(function() {

		//fn_AccFlg();

		$(".lbtn").click(function() {
			$(this).toggleClass("lvisible");
			if ($(this).is('.lvisible')) {
				//document.cookie = "submenu=1";
				setCookies('submenu', '1', 1);
				$('.submenu').css('display', 'none');
				$('.contents_wrap').css('left', '70px');
				$('.subtitle').css('left', '0');
				$('.topbtngroup').css('left', '0');
//				$('.bottombtngroup').css('left', '0');
				if ($('.rlatest').css('display') === 'none') {
					$('.contents_wrap').css('width', 'calc(100% - 70px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
//					$('.bottombtngroup').css('width', 'calc(100% - 0)');
				} else {
					$('.contents_wrap').css('width', 'calc(100% - 365px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
//					$('.bottombtngroup').css('width', 'calc(100% - 0)');
				}
			} else {
				//document.cookie = "submenu=0";
				setCookies('submenu', '0', 1);
				$('.submenu').css('display', 'block');
				$('.contents_wrap').css('left', '255px');
				$('.subtitle').css('left', '255px');
				$('.topbtngroup').css('left', '0');
//				$('.bottombtngroup').css('left', '200px');
				if ($('.rlatest').css('display') === 'none') {
					$('.contents_wrap').css('width', 'calc(100% - 255px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
//					$('.bottombtngroup').css('width', 'calc(100% - 0)');
				} else {
					$('.contents_wrap').css('width', 'calc(100% - 585px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
//					$('.bottombtngroup').css('width', 'calc(100% - 0)');
				}
			}
		});

		$(".rbtn").click(function() {
			$(this).toggleClass("visible");
			if ($(this).is('.visible')) {
				//document.cookie = "rightmenu=1";
				setCookies('rightmenu', '1', 1);
				$('.rlatest').css('display', 'none');
				if ($('.submenu').css('display') === 'none') {
					$('.contents_wrap').css('width', 'calc(100% - 70px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
				} else {
					$('.contents_wrap').css('width', 'calc(100% - 255px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
				}
			} else {
				$('.rlatest').css('display', 'block');
				//document.cookie = "rightmenu=0";
				setCookies('rightmenu', '0', 1);
				if ($('.submenu').css('display') === 'none') {
					$('.contents_wrap').css('width', 'calc(100% - 365px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
				} else {
					$('.contents_wrap').css('width', 'calc(100% - 585px)');
					$('.subtitle').css('width', 'calc(100% - 0)');
					$('.topbtngroup').css('width', 'calc(100% - 0)');
				}
			}
		});

		LeftHidden();
		RightHidden();
		<c:import charEncoding="utf-8" url="/pohangTP/inc/guestMenu.do"/>
		// 사용자 정보 팝업
		$("#profile").click(function() {
			// window.open 함수 시
// 			window.open(ctx+"/sppartners/adb/selectProfile.do?esntlId="+"${user.uniqId}"+"&emplyrId="+"${user.id}",'',' scrollbars=yes,menubar=no,left=200,top=200,width=620,height=600 resizable=no,toolbar=no,location=no,status=no');
			var retVal;
			var pUrl = "<c:url value='/sppartners/adb/selectProfile.do'/>"+"?esntlId="+"${user.uniqId}"+"&emplyrId="+"${user.id}";
			var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:620px; dialogHeight:600px; resizable:no; status:no';
			retVal = window.showModalDialog(pUrl, window, openParam);
		});
	});

	$(function (){
		$('#mainLeftmenu').on('shown.bs.popover', function () {
			var check = Dash_leftmenu.split("-");
			for(var i = 0; i < check.length; i++){
				if(check[i] == '0'){
					$("#Checkboxleft" + i).prop("checked", true);
				}
			}
			check = Dash_collapse.split("-");
			for(var i = 0; i < check.length; i++){
				if(check[i] == '0'){
					$("#CheckboxGroup" + i).prop("checked", true);
				}
			}

			check = Dash_rightmenu.split("-");
			for(var i = 0; i < check.length; i++){
				if(check[i] == '0'){
					$("#Checkboxright" + i).prop("checked", true);
				}
			}
		});
	});




	function changeCollapse(){
		var collapse = $("#CheckboxGroup0").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#CheckboxGroup1").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#CheckboxGroup2").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#CheckboxGroup3").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#CheckboxGroup4").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#CheckboxGroup5").is(":checked") == true ? "0" : "1" ;
//		var collapse = $("#CheckboxGroup0").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup1").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup2").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup3").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup4").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup5").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup6").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup7").is(":checked") == true ? "0-" : "1-" ;
//		collapse += $("#CheckboxGroup8").is(":checked") == true ? "0" : "1" ;
		cookie("Dash-collapse-Dash", collapse);

	}

	function changeleftmenu(){
 		var collapse = $("#Checkboxleft0").is(":checked") == true ? "0-" : "1-" ;
 		collapse += $("#Checkboxleft1").is(":checked") == true ? "0-" : "1-" ;
 		collapse += $("#Checkboxleft2").is(":checked") == true ? "0-" : "1-" ;
 		collapse += $("#Checkboxleft3").is(":checked") == true ? "0-" : "1-" ;
 		collapse += $("#Checkboxleft4").is(":checked") == true ? "0-" : "1-" ;
 		collapse += $("#Checkboxleft5").is(":checked") == true ? "0" : "1" ;
		cookie("Dash-left-Dash", collapse);
// 		var collapse = $("#Checkboxleft0").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft1").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft2").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft3").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft4").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft5").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft6").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft7").is(":checked") == true ? "0-" : "1-" ;
// 		collapse += $("#Checkboxleft8").is(":checked") == true ? "0" : "1" ;
// 		cookie("Dash-left-Dash", collapse);
	}

	function changerightmenu(){
		var collapse = $("#Checkboxright0").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#Checkboxright1").is(":checked") == true ? "0-" : "1-" ;
		collapse += $("#Checkboxright2").is(":checked") == true ? "0" : "1" ;
		cookie("Dash-right-Dash", collapse);
	}


	 $(function(){
		   $("#menu li:eq(0)").addClass("on");  // 처음 로드시 첫번째 li 에 class="on" 적용
		    $("#menu li").each(function (i) {
		          $(this).attr("idx", i);  // 각 li 에 번호(idx)을 넣어준다.
		    }).click(function () {  // li 클릭시 아래소스 실행 ...
		         $(this).css("display", "none");  // 클릭한 li 의 번호를 가져온다.
		         //$("#menu li").removeClass("on");  // 모든 li 에 class="on" 삭제
		         //$(this).addClass("on");  // 클릭한 li 에  class="on" 적용
		    });

		 });


	 $(function (){

			$('#menualList').on('shown.bs.popover', function () {
				$('#mainLeftmenu').popover('hide')
			});
		});

	function menual_down(idx){

		cw=screen.availWidth;     //화면 넓이
		ch=screen.availHeight;    //화면 높이

		sw=1500;    //띄울 창의 넓이
		sh=800;    //띄울 창의 높이

		ml=(cw-sw)/2;        //가운데 띄우기위한 창의 x위치
		mt=(ch-sh)/2;
	//	console.log('width='+sw+',height='+sh+',top='+mt+',left='+ml);

		idx += "";
		var url = "<c:url value='/resource/menual/menual_" + idx + ".pdf'/>";
		window.open(url,"messanger",'width='+sw+',height='+sh+',top='+mt+',left='+ml+',resizable=no,scrollbars=yes');
	}

	function go_location(){

		var key = $("#location option:selected").val();
		var url = "";

		switch (key) {
		case "1":
			return;
			break;
		case "2":
			url = "http://www.gbict.or.kr";
			window.open(url, '_blank');
			break;
		}

	}

	function messanger(){
		var url_id = "http://pohangtp.gomurae.com/gomurae/login.do?loginId=<%=user.getId()%>@ptp.or.kr&password=<%=user.getPasswordCnsr()%>";
		//var url = "http://gbict.gomurae.com/gomurae/";
		window.open(url_id,"messanger",'resizable=yes,location=yes,width=750,height=700,left=300,top=300');
	}

</script>
<script type="text/javascript" src="<c:url value='/js/dashboard.js' />"></script>
</head>
<body>
	<div id="loading">데이터 가져오는중 ...</div>

	<!-- 헤더 -->
	<div class="header">
		 <!-- member menu start -->
 <div class="top">
  <div class="connection log"></div>
  <div class="member">
   <ul>
    <li><a href="#!" data-toggle="tooltip" data-placement="bottom" title="도움말">도움말</a></li>
    <li><a href="<c:url value='/pohangTp/mainView.do'/>" data-toggle="tooltip" data-placement="bottom" title="메인">home</a></li>
    <li><a href="<c:url value='/pohangTp/login.do'/>" data-toggle="tooltip" data-placement="bottom" title="로그아웃">logout</a></li>
   </ul>
  </div>
 </div>
 <!-- member menu end -->

<div class="hh1">
		<h1>
			<a href="<c:url value='/pohangTp/mainView.do'/>">
			<img src="<c:url value='/img/new/nemo_ll.png'/>" alt="" style="height:28px;">
			</a>
		</h1>
		<!-- 상단메뉴 -->
		<ul class="topmenu30">
		<!--프로필 -->
		<li><a href="#" id="profile" data-toggle="tooltip" data-placement="bottom" title="프로필"><img src="<c:url value='/img/new/button_gnb1.png'/>" alt="프로필"></a></li>
		<li id="topmenuhiddenmenu"><a id="mainLeftmenu" title="메뉴관리" aria-describedby="popover" href="#" data-original-title="메뉴관리" data-toggle="popover"
				data-content="
				<ul class='topmenulist'>
					<li>
						<h3>좌측메뉴</h3>
		 				<label><input id='Checkboxleft0' onclick='changeleftmenu()' type='checkbox' value='0'>웹메일</label>
		 				<br><label><input id='Checkboxleft1' onclick='changeleftmenu()' type='checkbox' value='1'>전자결재</label>
						<br><label><input id='Checkboxleft2' onclick='changeleftmenu()' type='checkbox' value='2'>일정</label>
						<br><label><input id='Checkboxleft3' onclick='changeleftmenu()' type='checkbox' value='3'>업무지원</label>
		  				<br><label><input id='Checkboxleft4' onclick='changeleftmenu()' type='checkbox' value='4'>공지사항</label>
						<br><label><input id='Checkboxleft5' onclick='changeleftmenu()' type='checkbox' value='5'>지식관리</label>
<%-- 					<br><label><input id='Checkboxleft6' onclick='changeleftmenu()' type='checkbox' value='6'>연구성과 관리</label>
						<br><label><input id='Checkboxleft7' onclick='changeleftmenu()' type='checkbox' value='7'>지원사업 관리</label>
						<br><label><input id='Checkboxleft3' onclick='changeleftmenu()' type='checkbox' value='8'>지식관리</label> --%>
					</li>
					<li>
						<h3>메인화면</h3>
						<label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup0' value='0' id='CheckboxGroup0'>사용자정보</label>
						<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup1' value='1' id='CheckboxGroup1'>결재함</label>
						<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup2' value='2' id='CheckboxGroup2'>상신함</label>
						<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup3' value='3' id='CheckboxGroup3'>공지사항</label>
						<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup4' value='4' id='CheckboxGroup4' >캘린더</label>
			 			<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup5' value='5' id='CheckboxGroup5' >나의일정/공유일정</label>
<%--	   				<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup5' value='5' id='CheckboxGroup5' >업무보고</label>
	 				<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup6' value='6' id='CheckboxGroup6' >자유게시판</label>
					<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup7' value='7' id='CheckboxGroup7' >설문조사</label>
	 				<br><label><input type='checkbox' onclick='changeCollapse()' name='CheckboxGroup8' value='7' id='CheckboxGroup7' >노사협의회</label> --%>
				</li>"
				data-html="true" data-placement="bottom" data-container="body"><img src="<c:url value='/img/new/button_gnb2.png'/>" alt="메뉴관리">
				<!--
				<i class="fa fa-bars" aria-hidden="true" style="top: -2px; font-size: 2.4rem; position: relative;"></i>-->
				</a></li>

			<c:if test="${author.indexOf('A') > -1}">
			<li><a href="<c:url value='/admin/comcode/ComCodeDetailList.do'/>" data-toggle="tooltip" data-placement="bottom" title="설정"><img src="<c:url value='/img/new/button_gnb3.png'/>" alt="설정"></a></li>
			</c:if>
			<%-- <li><a href="#" id="menualList" title="매뉴얼">
			<img src="<c:url value='/images/pohangTp/common/topmenu03.png'/>" alt="매뉴얼" data-toggle="popover" data-content="<ul class='topmenulist2'><li><h3>매뉴얼</h3>
			<label><a href='#' onclick='menual_down(1);'>로그인</a></label><br>
			<label><a href='#' onclick='menual_down(2);'>메인화면</a></label><br>
			<label><a href='#' onclick='menual_down(3);'>웹메일</a></label><br>
			<label><a href='#' onclick='menual_down(4);'>전자결재</a></label><br>
			<label><a href='#' onclick='menual_down(5);'>지식관리</a></label><br>
			<label><a href='#' onclick='menual_down(6);'>일정</a></label><br>
			<label><a href='#' onclick='menual_down(7);'>연구성과관리</a></label><br>
			<label><a href='#' onclick='menual_down(8);'>지원사업관리</a></label><br>
			<label><a href='#' onclick='menual_down(9);'>전표관리</a></label><br>
			<label><a href='#' onclick='menual_down(10);'>업무지원</a></label><br>
			<label><a href='#' onclick='menual_down(11);'>커뮤니티</a></label><br>
			<label><a href='#' onclick='menual_down(12);'>메신져</a></label><br>
			<label><a href='#' onclick='menual_down(13);'>지원사업기업</a></label>
				</li>" data-html="true" data-placement="bottom" data-container="body">
			</a></li> --%>
<!-- 			<li><a href="#" onclick="javascript:messanger();" title="메신저"><i class="fa fa-commenting" aria-hidden="true" style="top: -2px; font-size: 2.4rem; position: relative;"></i></a></li> -->
			<li>
				<select id="location" class="search_detail width100" onchange="javascript:go_location();">
					<option value="1">바로가기</option>
					<option value="2">협회 홈페이지</option>
				</select>
			</li>
		</ul>
		</div>
		<!-- //상단메뉴 -->
	</div>
	<!-- //헤더 -->
	<!-- 메인영역 -->

	<div class="main">
		<!-- 메인메뉴 -->
		<div id="navleft" class="nav">
			<ul>
 				<li class="navleftmenu 0" <c:if test="${fn:containsIgnoreCase(jspName,'webmail')}">class="actived"</c:if>><a href="<c:url value='http://www.daum.net'/>" target="_blank"><img src="<c:url value='/images/pohangTp/common/menu01.png'/>" alt="웹메일"><span>웹메일</span></a></li>
				<li class="navleftmenu 1" <c:if test="${fn:containsIgnoreCase(jspName,'efd')}">class="actived"</c:if>><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/> "><img src="<c:url value='/images/pohangTp/common/menu02.png'/>" alt="전자결재"><span>전자결재</span></a></li>
				<li class="navleftmenu 2" <c:if test="${fn:containsIgnoreCase(jspName,'EgovIndvdlSchdul')}">class="actived"</c:if>><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageList.do'/> "><img src="<c:url value='/images/pohangTp/common/menu04.png'/>" alt="일정"><span>일정</span></a></li>
				<li class="navleftmenu 3" <c:if test="${fn:containsIgnoreCase(jspName,'EgovDeptJob') or fn:containsIgnoreCase(jspName,'MtgPlace') or fn:containsIgnoreCase(jspName,'address') or fn:containsIgnoreCase(jspName,'cmnuseAssets') }">class="actived"</c:if>>
				<a href="<c:url value='/rep/week/list.do'/>"><img src="<c:url value='/images/pohangTp/common/menu03.png'/>" alt="업무지원"><span>업무지원</span></a></li>
<%-- 				<a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=1'/>"><img src="<c:url value='/images/pohangTp/common/menu08.png'/>" alt="업무지원"><span>업무지원</span></a></li> <c:url value='/img/new/menu03.png'/>--%>
<%--  				<li class="navleftmenu 4" <c:if test="${fn:containsIgnoreCase(jspName,'fund')}">class="actived"</c:if>>
 					<c:choose>
 						<c:when test="${author.indexOf('O') != -1 or author.indexOf('A') != -1}">
 							<a href="<c:url value='/pohangTp/common/fund/fund.do'/>">
 							<img src="<c:url value='/images/pohangTp/common/menu07.png'/>" alt="전표관리"><span>전표관리</span></a>
 						</c:when>
 						<c:otherwise>
 							<a href="<c:url value='/pohangTp/common/fund/fundApproval.do'/>">
 							<img src="<c:url value='/images/pohangTp/common/menu07.png'/>" alt="전표관리"><span>전표관리</span></a>
 						</c:otherwise>
 					</c:choose>
 				</li>  --%>
 				<li class="navleftmenu 4" <c:if test="${fn:containsIgnoreCase(jspName,'comBbsTemplate') || fn:containsIgnoreCase(jspName,'EgovQustnr')}">class="actived"</c:if>>
 				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000120'/>"><img src="<c:url value='/images/pohangTp/common/menu09.png'/>" alt="공지사항"><span>공지사항</span></a></li>
<%-- 				<li class="navleftmenu 6" <c:if test="${fn:containsIgnoreCase(jspName,'pblanc') || fn:containsIgnoreCase(jspName,'taskReqst')}">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"><img src="<c:url value='/images/pohangTp/common/menu05.png'/>" alt="연구성과 관리"><span>연구성과<br> 관리</span></a></li> --%>
<%-- 				<li class="navleftmenu 7" <c:if test="${fn:containsIgnoreCase(jspName,'bsns') || fn:containsIgnoreCase(jspName,'evl') || fn:containsIgnoreCase(jspName,'suprealm') || fn:containsIgnoreCase(jspName,'spmg')}">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"><img src="<c:url value='/images/pohangTp/common/menu06.png'/>" alt="지원사업 관리"><span>지원사업<br> 관리</span></a></li> --%>
				<li class="navleftmenu 5" <c:if test="${fn:containsIgnoreCase(jspName,'EgovComDam')}">class="actived"</c:if>>
					<a href="<c:url value='/dam/per/EgovComDamPersonalList.do'/> "><img src="<c:url value='/images/pohangTp/common/menu06.png'/>" alt="지식관리"><span>지식관리</span></a>
				</li>
			</ul>
		</div>

<!-- 		<div id="navleft" class="nav" style="background:rgba(46, 50, 58, 1); padding-top:10px;"> -->
<!-- 			<ul> -->
<%-- 				<li class="navleftmenu 0" <c:if test="${fn:containsIgnoreCase(jspName,'webmail')}">class="actived"</c:if>><a href="<c:url value='${webmailUrl }'/>" target="_blank"><img src="<c:url value='/images/pohangTp/common/menu01.png'/>" alt="웹메일"><span>웹메일</span></a></li> --%>
<%-- 				<li class="navleftmenu 1" <c:if test="${fn:containsIgnoreCase(jspName,'efd')}">class="actived"</c:if>><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/> "><img src="<c:url value='/images/pohangTp/common/menu02.png'/>" alt="전자결재"><span>전자결재</span></a></li> --%>
<%-- 				<li class="navleftmenu 2" <c:if test="${fn:containsIgnoreCase(jspName,'EgovIndvdlSchdul')}">class="actived"</c:if>><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageList.do'/> "><img src="<c:url value='/images/pohangTp/common/menu04.png'/>" alt="일정"><span>일정</span></a></li> --%>
<%-- 				<li class="navleftmenu 3" <c:if test="${fn:containsIgnoreCase(jspName,'EgovDeptJob') or fn:containsIgnoreCase(jspName,'MtgPlace') or fn:containsIgnoreCase(jspName,'address') or fn:containsIgnoreCase(jspName,'cmnuseAssets') }">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/rep/week/list.do'/>"><img src="<c:url value='/images/pohangTp/common/menu08.png'/>" alt="업무지원"><span>업무지원</span></a></li> --%>
<%-- <%-- 				<a href="<c:url value='/cop/smt/djm/selectDeptJobList.do?searchDeptId=1'/>"><img src="<c:url value='/images/pohangTp/common/menu08.png'/>" alt="업무지원"><span>업무지원</span></a></li> --%>
<%-- 				<li class="navleftmenu 4" <c:if test="${fn:containsIgnoreCase(jspName,'fund')}">class="actived"</c:if>> --%>
<%-- 					<c:choose> --%>
<%-- 						<c:when test="${author.indexOf('O') != -1 or author.indexOf('A') != -1}"> --%>
<%-- 							<a href="<c:url value='/pohangTp/common/fund/fund.do'/>"> --%>
<%-- 							<img src="<c:url value='/images/pohangTp/common/menu07.png'/>" alt="전표관리"><span>전표관리</span></a> --%>
<%-- 						</c:when> --%>
<%-- 						<c:otherwise> --%>
<%-- 							<a href="<c:url value='/pohangTp/common/fund/fundApproval.do'/>"> --%>
<%-- 							<img src="<c:url value='/images/pohangTp/common/menu07.png'/>" alt="전표관리"><span>전표관리</span></a> --%>
<%-- 						</c:otherwise> --%>
<%-- 					</c:choose>				 --%>
<!-- 				</li> -->
<%-- 				<li class="navleftmenu 5" <c:if test="${fn:containsIgnoreCase(jspName,'comBbsTemplate') || fn:containsIgnoreCase(jspName,'EgovQustnr')}">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/pohangTp/community/BoardControll.do?bbsId=BBSMSTR_000000000120'/>"><img src="<c:url value='/images/pohangTp/common/menu09.png'/>" alt="커뮤니티"><span>커뮤니티</span></a></li> --%>
<%-- 				<li class="navleftmenu 6" <c:if test="${fn:containsIgnoreCase(jspName,'pblanc') || fn:containsIgnoreCase(jspName,'taskReqst')}">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"><img src="<c:url value='/images/pohangTp/common/menu05.png'/>" alt="연구성과 관리"><span>연구성과<br> 관리</span></a></li> --%>
<%-- 				<li class="navleftmenu 7" <c:if test="${fn:containsIgnoreCase(jspName,'bsns') || fn:containsIgnoreCase(jspName,'evl') || fn:containsIgnoreCase(jspName,'suprealm') || fn:containsIgnoreCase(jspName,'spmg')}">class="actived"</c:if>> --%>
<%-- 				<a href="<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"><img src="<c:url value='/images/pohangTp/common/menu06.png'/>" alt="지원사업 관리"><span>지원사업<br> 관리</span></a></li> --%>
<%-- 				<li class="navleftmenu 8" <c:if test="${fn:containsIgnoreCase(jspName,'EgovComDam')}">class="actived"</c:if>> --%>
<%-- 					<a href="<c:url value='/dam/per/EgovComDamPersonalList.do'/> "><img src="<c:url value='/images/pohangTp/common/menu03.png'/>" alt="지식관리"><span>지식관리</span></a> --%>
<!-- 				</li> -->
<!-- 			</ul> -->
<!-- 		</div> -->

		<!-- //메인메뉴 -->
