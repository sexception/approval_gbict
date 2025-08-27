<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", loginVO.getAuthor());
	pageContext.setAttribute("uniqId", loginVO.getUniqId());
%>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>조직도</h2>
		<div class="rbtn"></div>
	</div>

	<div class="tabWrap">
		<div class="fl" style="margin-top:7px;padding-left:10px;">
			<div class="fl">
				<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
				<button type="button" class="btn_search width80 bgcolor13 deptCreate">부서등록</button>
				<button type="button" class="btn_search width80 bgcolor13 deptUpdate">부서수정</button>
				<button type="button" class="btn_search width80 bgcolor13 deptDelete">부서삭제</button>
				<button type="button" class="btn_search width80 bgcolor13 deptRestore">부서복원</button>
				<!--<button type="button" class="btn companyRestore">회사정보관리</button>-->
				<input type="checkbox" name="isDeleteDept" value="Y">삭제된 부서 보기 &nbsp;
				</c:if>
			</div>
			<div class="fr">
				<!-- 검색 -->
				<input type="text" value="" class="inputText width150" name="searchKeyword" placeholder="검색어 입력"/>
				<button type="button" class="btn_search width50 bgcolor13 search">검색</button>

				<button type="button" class="btn_search width110 bgcolor13 excel">엑셀다운로드</button>

				<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
				<button type="button" class="btn_search width50 bgcolor13 userCts">겸직</button>
				</c:if>
	
				<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
				<button type="button" class="btn_search width100 bgcolor13 userCreate">사용자 등록</button>
				</c:if>
	
				<button type="button" class="btn_search width100 bgcolor13 userUpdate">사용자 수정</button>
	
				<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
				<button type="button" class="btn_search width100 bgcolor13 userDelete">사용자 삭제</button>
				<button type="button" class="btn_search width100 bgcolor13 userRestore">사용자 복구</button>
				<input type="checkbox" name="isDeleteUser" value="Y">삭제된 사용자 보기 &nbsp;

				<!-- <button type="button" class="btn userSuspend">중지</button>
				<button type="button" class="btn userApproval">사용</button> -->

				<button type="button" class="btn_search width70 bgcolor13 userHidden">숨기기</button>
				<button type="button" class="btn_search width70 bgcolor13 userShow">보이기</button>
				</c:if>

				<button type="button" class="btn_search width80 bgcolor13 usermap">사용자맵</button>
			</div>
		</div>
		<div class="tabmenuline"></div>
		<div class="space10"></div>
		<ul class="tabmenu">
			<!-- <li class="actived" rel="tab1"><a href="#">조직도</a></li> -->
		</ul>
		<!-- <div class="tabmenuline"></div> -->
	</div>

	<div class="subcontents restart_contents_wrap_2" style="padding:0;">
		<div class="jstreeWrap"></div>
		<div class="addbookWrap fr">
			<div id="render"></div>
		</div>
	</div>
</div>

<form name="excelForm" action="<c:url value='/sppartners/org/user/excel.do'/>"></form>
<iframe id="hidden" name="hiddenifr" src="" class="displaynone"></iframe>

<script>
var uniqId = '${uniqId}';
var author = '${author}';
</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/org.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/dept.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/company.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/user.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />