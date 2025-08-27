<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>사용자맵</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">

		<div class="fl">
			<h3 style="padding-top:5px;padding-left:10px;font-size:1.3em;">전체 사용자</h3>
		</div>
	</div>


	<div class="subcontents">
	<ul>
<!-- 		<li style="width: 100%; height: 40px; display: inline-block;">
			<table class="tablelist">
				<tr>
					<td></td>
				</tr>
			</table>
		</li> -->
		<c:forEach var="user" items="${userList}">
		<li style="width: 32%; display: inline-block; padding: 5px; margin: 5px;">
			<table class="tablelist" style="border: solid #3399CC;">
			<tr>
				<td>
					<c:if test="${!empty user.fileId}">
					<img height="140" width="100" src="<c:url value="/imageview.do"/>?fileId=${user.fileId}">
					</c:if>
					<c:if test="${empty user.fileId}">
					<img height="140" width="100" src="${ctx}/images/pohangTp/main/nophoto.png"/>
					</c:if>
				</td>
			</tr>
			<tr>
				<td style="font-size: 1.3em; text-align: left;">
					성명 : <a href="#" esntlId="${user.esntlId}">${user.userNm}</a>
				</td>
			</tr>
			<tr>
				<td style="font-size: 1.3em; text-align: left;">부서 : ${user.orgnztNm}</td>
			</tr>
			<tr>
				<td style="font-size: 1.3em; text-align: left;">직책 : ${user.rspofcNm}</td>
			</tr>
			<tr>
				<td style="font-size: 1.3em; text-align: left;">직위 : ${user.ofcpsNm}</td>
			</tr>
			<tr>
				<td style="font-size: 1.3em; text-align: left;">최근접속 : ${user.loginlog}</td>
			</tr>
			<tr>
				<td style="text-align: left; font-size: 1.3em; color: blue;">상태 : ${user.statusNm}</td>
			</tr>
			</table>
		</li>
		</c:forEach>
	</ul>

	</div>
	<div class="bottombtngroup">
		<div class="fl">

		</div>
		<div class="fr">

		</div>
	</div>
</div>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />

<script>
/* 상세보기 */
$('.contents_wrap').on('click', 'a', function() {
	var esntlId = $(this).attr('esntlId');
	var url = ctx + '/sppartners/org/user/select.do?esntlId=' + esntlId;
	var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 960px; dialogHeight: 800px; resizable=no;toolbar=no;location=no;status=no';
	window.showModalDialog(url, self, openParam);
});
</script>