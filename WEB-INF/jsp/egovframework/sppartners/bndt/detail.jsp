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
%>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>당직 상세보기</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<c:if test="${author.indexOf('Q') > -1 || author.indexOf('A') > -1}">
			<button type="button" class="btn update" bndtId="${bndt.bndtId}" sanctnSttus="${bndt.sanctnSttus}">수정</button>
			<button type="button" class="btn delete" bndtId="${bndt.bndtId}" sanctnSttus="${bndt.sanctnSttus}">삭제</button>
			</c:if>
		</div>
	</div>

	<div class="subcontents top110 calc160">
	<table class="tableview">
		<colgroup>
			<col class="width130">
			<col class="widthauto">
		</colgroup>
		<tbody>
			<tr>
				<th>
					당직자 
				</th>
				<td>
					${bndt.dtycmmndUserNm}
				</td>
			</tr>
			<tr>
				<th>
					당직일 
				</th>
				<td>
					${bndt.dtycmmndDate}
				</td>
			</tr>
		</tbody>
	</table>
	</div>
</div>

<script>
var author = '${author}';
</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/bndt/bndt.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
