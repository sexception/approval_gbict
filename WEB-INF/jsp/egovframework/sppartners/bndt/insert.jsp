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
	pageContext.setAttribute("uniqId", loginVO.getUniqId());
%>

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>당직 명령 등록</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 insertSave">저장</button>
		</div>
	</div>

	<div class="subcontents">
	<form:form commandName="bndt" name="bndt" method="post">
		<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
		<input type="hidden" name="dtycmmndUserId">
		<input type="hidden" name="charger" value="${uniqId}">
		<table class="table_write">
			<colgroup>
				<col class="width150" />
				<col class="widthauto" />
			</colgroup>
			<tbody>
				<tr>
					<th>
						당직자<i class="fa fa-check" aria-hidden="true"> 
					</th>
					<td>
						<input class="inputText width200" name="dtycmmndUserNm" readonly>
						<button type="button" class="btn_search width50 bgcolor13 dtycmmndUserSearch" >검색</button>
					</td>
				</tr>
				<tr>
					<th>
						당직일<i class="fa fa-check" aria-hidden="true"> 
					</th>
					<td>
						<!-- <a href="#" onClick="javascript:fn_egov_NormalCalendar(document.bndt, document.bndt.dtycmmndDate);">
							<input class="inputText width150" name="dtycmmndDate" id="dtycmmndDate" value="" readonly>
							<i class="fa fa-calendar-o" aria-hidden="true"></i>
						</a> -->
						<input class="inputText width200 datepic" name="dtycmmndDate" id="dtycmmndDate" value="" readonly>
						<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a>
					</td>
				</tr>
			</tbody>
		</table>
	</form:form>
	</div>
</div>

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/bndt/bndt.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />