<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<%@ taglib prefix="jwork" uri="http://www.egovframe.go.kr/tags/ext/jfile/jsp"%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", user.getAuthor());
	pageContext.setAttribute("esntlId", user.getUniqId());
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("orgnztId", user.getOrgnztId());
	pageContext.setAttribute("domain", EgovProperties.getProperty("webmail.domain"));
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>조직도</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn excel">엑셀파일저장</button>
			<button type="button" class="btn create">등록</button>
			<button type="button" class="btn update">수정</button>
			<button type="button" class="btn delete">삭제</button>
		</div>
		<div class="fr">
			<!-- <select class="selectText width100">
				<option>전체</option>
				<option>이름</option>
				<option>전화번호</option>
				<option>부서</option>
				<option>직책</option>
			</select> -->
			<input type="text" class="inputText width200" placeholder="검색어 입력" id="searchNode"/>
			<!-- <button type="button" class="btn">검색</button> -->
		</div>
	</div>
	<div class="tabWrap">
		<ul class="tabmenu">
			<li class="actived" rel="tab1"><a href="#">조직도</a></li>
			<!-- 임시로 주석 처리. <li rel="tab2"><a href="#">기업</a></li> -->
			<li rel="tab3"><a href="#">개인</a></li>
		</ul>
		<div class="tabmenuline"></div>
	</div>
	<div class="subcontents" style="height:calc(100% - 135px);">
		<div class="jstreeWrap"></div>
		<div id="render" class="addbookWrap fr"></div>
	</div>
	
	<form name="excelForm" action="<c:url value='/sppartners/adb/user/excel.do'/>"></form>
	<iframe id="hidden" name="hiddenifr" src="" style="display:none;"></iframe>
</div>
<!-- //컨텐츠영역 -->

<%@ include file="/html/egovframework/com/sppartners/adb/template_jstree.html" %>
<%@ include file="/html/egovframework/com/sppartners/adb/template_adbDept.html" %>
<%@ include file="/html/egovframework/com/sppartners/adb/template_adbUser.html" %>
<%@ include file="/html/egovframework/com/sppartners/adb/template_adbNcrd.html" %>

<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript">
var $render = $('#render'), $jstreeWrap = $('.jstreeWrap');
var esntlId = '${esntlId}';
var emplyrId = '${emplyrId}';
var orgnztId = '${orgnztId}';
var author = '${author}';
var domain = '${domain}';

function callbackReload(){
    setTimeout(function() {
        window.location.reload(true);
     }, 300);
};

$(document).ready(function() {
	/* 탭 메뉴 설정 */
	$(function() {
		//$(".tabWrap").hide();
		//$(".tabWrap:first").show();

		$("ul.tabmenu li").click(function () {
			var activeTab = $(this).attr("rel");

			if ('tab1' == activeTab) {
				util.selectTreeList('INTERNAL');
				// 관리자외 버튼 숨기기
				if (author.indexOf('A') < 0 && author.indexOf('D') < 0) {
					$('.topbtngroup .fl .create').hide();
					$('.topbtngroup .fl .update').hide();
					$('.topbtngroup .fl .delete').hide();
				}
				
			} else if ('tab2' == activeTab) {
				util.selectTreeList('EXTERNAL');
			} else if ('tab3' == activeTab) {
				util.selectTreeList('PERSONAL');
				
				// 버튼 보이기.
				$('.topbtngroup .fl .create').show();
				$('.topbtngroup .fl .update').show();
				$('.topbtngroup .fl .delete').show();
			}
			$render.html('');

			$("ul.tabmenu li").removeClass("actived");
			$(this).addClass("actived");
			//$(".tab_content").hide()

			$("#" + activeTab).fadeIn();
		});
	});

	var $btns = $('.topbtngroup');

	// 관리자외 버튼 숨기기
	if (author.indexOf('A') < 0 && author.indexOf('D') < 0) {
		$('.topbtngroup .fl .create').hide();
		$('.topbtngroup .fl .update').hide();
		$('.topbtngroup .fl .delete').hide();
	}

	// 엑셀저장 버튼 클릭.
	$btns.on('click', '.excel', function() {
		var treeId = util.treeId;
		var $form = $('[name=excelForm]');
		$form.target = 'hiddenifr';
		if (treeId == 'INTERNAL') {
			$form.attr('action', "<c:url value='/sppartners/adb/user/excel.do'/>");
		} else if (treeId == 'PERSONAL') {
			$form.attr('action', "<c:url value='/sppartners/adb/ncrd/excel.do'/>");
		}
		$form.submit();
	});

	// 노드 등록 버튼 클릭.
	$btns.on('click', '.create', function() {
		if ($('#jstree').jstree(true).get_selected() == '') {
			alert('부서 혹은 사용자를 선택하여 주십시오');
			return false;
		}
		util.createNode();
	});
	// 노드 수정 버튼 클릭
	$btns.on('click', '.update', function() {
		var selectedId = $('#jstree').jstree(true).get_selected();
		if (selectedId == '') {
			alert('부서 혹은 사용자를 선택하여 주십시오');
			return false;
		}

		var nodeType = $('#jstree').jstree(true).get_type(selectedId);
		if ('user_' == nodeType) {
			alert('겸직 사용자는 수정할 수 없습니다.');
			return false;
		}

		util.updateNode();
	});
	// 노드 삭제 버튼 클릭
	$btns.on('click', '.delete', function() {
		if (!confirm('삭제하시겠습니까?')) {
			return false;
		}

		var selectedId = $('#jstree').jstree(true).get_selected();
		if (selectedId == '') {
			alert('부서 혹은 사용자를 선택하여 주십시오');
			return false;
		}

		var nodeType = $('#jstree').jstree(true).get_type(selectedId);
		if ('user_' == nodeType) {
			alert('겸직 사용자는 삭제할 수 없습니다.');
			return false;
		}

		util.deleteNode();
	});

	// 저장 버튼 클릭
	$render.on('click', '.save', function() {
		util.saveNode();
	});
	// 노드타입 라디오 클릭
	$render.on('click', '[name=nodeType]', function() {
		var nodeType = $(this).val();
		util.setInternalCreateTmpl(nodeType);
	});

	// 겸직 버튼 클릭
	$render.on('click', '.cts', function() {
// 		var url = "<c:url value='/sppartners/adb/selectCtsPopup.do?esntlId='/>" + $('#jstree').jstree(true).get_selected();
// 		window.open(url,'','width=400, height=600, menubar=no, status=no, toolbar=no');
		var retVal;
		var url = "<c:url value='/sppartners/adb/selectCtsPopup.do?esntlId='/>" + $('#jstree').jstree(true).get_selected();
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 610px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
	});
	
	// 부서 이동 내역
	$render.on('click', '.adbDeptMvmn', function() {
		var esntlId = $(this).attr('esntlId');
		var url = "<c:url value='/sppartners/adb/selectDeptMvmnPopup.do?esntlId='/>"+ esntlId;
		window.open(url,'','width=600, height=300, menubar=no, status=no, toolbar=no, location=no');
	});

	// 사용자 사진 등록
	$render.on('click', '#userImg', function() {
		var retVal;
		var url = "<c:url value='/sppartners/adb/userImg.do?prevId=userImgThumbnail&name=fileId'/>"
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 900px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
// 		window.open('<c:url value="/sppartners/adb/userImg.do?prevId=userImgThumbnail&name=fileId"/>','userImg','width=900, height=300, menubar=no, status=no, toolbar=no');
	});
	
	// 서명 사진 등록
	$render.on('click', '#offcsImg', function() {
		var retVal;
		var url = "<c:url value='/sppartners/adb/userImg.do?prevId=offcsImgThumbnail&name=offcsId'/>"
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 900px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
// 		window.open('<c:url value="/sppartners/adb/userImg.do?prevId=offcsImgThumbnail&name=offcsId"/>','offcsImg','width=900, height=300, menubar=no, status=no, toolbar=no');
	});
	
	// 공유 버튼 클릭
	$render.on('click', '.cnrs', function() {
		var retVal;
		var url = "<c:url value='/sppartners/adb/selectNcrdListPopup.do?ncrdId='/>" + $('#jstree').jstree(true).get_selected();
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 310px; dialogHeight: 620px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
// 		var url = "<c:url value='/sppartners/adb/selectNcrdListPopup.do?ncrdId='/>" + $('#jstree').jstree(true).get_selected();
// 		window.open(url,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=620, resizable=no,toolbar=no,location=no,status=no');
	});

	// 패스워드 변경 버튼 클릭
	$render.on('click', '.password', function() {
		var esntlId = $(this).attr("esntlId");
		var emplyrId = $(this).attr("emplyrId");
		var retVal;
		var url = "<c:url value='/sppartners/adb/selectPasswordPopup.do?esntlId='/>" + esntlId + '&emplyrId=' + emplyrId;
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 400px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
// 		var url = "<c:url value='/sppartners/adb/selectPasswordPopup.do?esntlId='/>" + esntlId + '&emplyrId=' + emplyrId;
// 		window.open(url,'','scrollbars=no,menubar=no,left=200,top=200,width=400,height=300, resizable=no,toolbar=no,location=no,status=no');
	});

	// 트리 목록 불러오기
	util.selectTreeList('INTERNAL');
	
	/* 입력값 체크 */
	$render.on('keyup', '.alphabet-number-bar', function(){
		var pattern = /^[a-zA-Z0-9-_]+$/; // 영문, 숫자, _, - 만 입력 가능.
		var val = $(this).val();
		var result = '';
		for (var i = 0, n = val.length; i < n; i++) {
			var ch = val.charAt(i);
			if (pattern.test(ch)) {
				result += ch;
			}
		}
		$(this).val(result);
	});

	/* 입력값 체크 */
	$render.on('keyup', '.onlyNumber', function() {
		var pattern = /^[0-9-]+$/;
		var val = $(this).val();
		var result = '';
		for (var i = 0, n = val.length; i < n; i++) {
			var ch = val.charAt(i);
			if (pattern.test(ch)) {
				result += ch;
			} 
		}
		$(this).val(result);
	});
	
	/* 날짜 입력값 체크 */
/* 	$render.on('focusout', '.dateCheck', function() {
		var val = $(this).val();
		var result = '';
		val= val.replace(/-/gi,''); 
		result = val.substring(0,4)+"-"+val.substring(4,6)+"-"+val.substring(6,8);
		$(this).val(result);
	}); */
});
</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/adb/adb.js'/>"></script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />