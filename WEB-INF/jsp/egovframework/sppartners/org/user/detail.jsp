<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("author", user.getAuthor());
%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>사용자 상세보기</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
</head>

<body>
<div class="popupwrap">
	<div class="space10"></div>
	<h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>사용자 상세보기</h3>
	<table class="tableview">
		<colgroup>
			<col class="width130">
			<col class="width130">
			<col class="widthauto">
		</colgroup>
		<tbody>
		<tr>
			<td rowspan="4">
				<c:if test="${!empty user.fileId}">
				<img height="140" width="100" src="<c:url value="/imageview.do"/>?fileId=${user.fileId}">
				</c:if>
				<c:if test="${empty user.fileId}">
				<img height="140" width="100" src="${ctx}/images/pohangTp/main/nophoto.png"/>
				</c:if>
			</td>
			<th>성명</th>
			<td>${user.userNm}</td>
		</tr>
		<tr>
			<th>부서명</th>
			<td>${user.orgnztNm}</td>
		</tr>
		<tr>
			<th>직위</th>
			<td>${user.ofcpsNm}</td>
		</tr>
		<tr>
			<th>직책</th>
			<td>${user.rspofcNm}</td>
		</tr>
		<tr>
			<th>학력</th>
				<td colspan="2">
					<table>
						<tr>
							<th>학교명</th>
							<th>구분</th>
							<th>졸업년도</th>
							<th>전공</th>
							<th>부전공</th>
						</tr>
						<tr>
							<td>${user.univNm}</td>
							<td>
								<c:if test="${user.se eq ''}"></c:if>
								<c:if test="${user.se eq 1}">졸업</c:if>
								<c:if test="${user.se eq 2}">재학중</c:if>
								<c:if test="${user.se eq 3}">휴학중</c:if>
								<c:if test="${user.se eq 4}">수료</c:if>
								<c:if test="${user.se eq 5}">중퇴</c:if>
								<c:if test="${user.se eq 6}">자퇴</c:if>
								<c:if test="${user.se eq 7}">졸업예정</c:if>
							</td>
							<td>${user.grdtnDe}</td>
							<td>${user.major}</td>
							<td>${user.minor}</td>
						<tr>
					</table>

				</td>
			</tr>
		<tr>
			<th>입사일</th>
			<td colspan="2">
				<fmt:parseDate var="encpn" value="${user.encpn}" pattern="yyyyMMdd" />
				<fmt:formatDate value="${encpn}" type="both" pattern="yyyy-MM-dd"/>
			</td>
		</tr>
		<tr>
			<th>생년월일</th>
			<td colspan="2">
				<fmt:parseDate var="brthdy" value="${user.brthdy}" pattern="yyyyMMdd" />
				<fmt:formatDate value="${brthdy}" type="both" pattern="yyyy-MM-dd"/>
			</td>
		</tr>
		<tr>
			<th>내부메일</th>
			<td colspan="2">${user.systemMail}</td>
		</tr>
		<tr>
			<th>외부메일</th>
			<td colspan="2">${user.emailAdres}</td>
		</tr>
		<tr>
			<th>사무실 전화번호</th>
			<td colspan="2" name="offmTelno">${user.offmTelno}</td>
		</tr>
		<tr>
			<th>팩스 번호</th>
			<td colspan="2" name="fxnum">${user.fxnum}</td>
		</tr>
		<tr>
			<th>휴대전화</th>
			<td colspan="2" name="mbtlnum">${user.mbtlnum}</td>
		</tr>
		<tr>
			<th>주소</th>
			<td colspan="2">${user.houseAdres}</td>
		</tr>
		<tr>
			<th>서명이미지</th>
			<td colspan="2">
				<c:if test="${!empty user.offcsId}">
				<img height="50" src="<c:url value="/imageview.do"/>?fileId=${user.offcsId}">
				</c:if>
			</td>
		</tr>
		<tr>
			<th>공유자</th>
			<td colspan="2">${user.transferNm}</td>
		</tr>
		<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
		<tr>
			<th>권한</th>
			<td colspan="2">
				<input type="hidden" name="authorArr" value="${user.author}">
				<c:forEach var="author" items="${authorList}">
					<input type="checkbox" name="author" value="${author.code}" disabled>${author.codeNm}
				</c:forEach>
			</td>
		</tr>
		</c:if>
		</tbody>
	</table>
</div>
<script>
$(document).ready(function() {
	/* 권한 체크박스 값 세팅. */
	var authorArr = [];
	var authorArrStr = $('[name=authorArr]').val();
	if (authorArrStr != null && authorArrStr != '') {
		authorArr = authorArrStr.split(',');
	}
	$.each(authorArr, function(i, author) {
		$.each($('[name=author]'), function() {
			if ($(this).val() == author) {
				$(this).prop('checked', true);
			}
		})
	});

	/* 전화번호 포맷 변경. */
	$('[name=offmTelno]').text(phoneFomatter($('[name=offmTelno]').text()));
	$('[name=fxnum]').text(phoneFomatter($('[name=fxnum]').text()));
	$('[name=mbtlnum]').text(phoneFomatter($('[name=mbtlnum]').text()));

	/**
	 * 전화번호 포맷.
	 */
	function phoneFomatter(num,type){
		var formatNum = '';
		if (num.length==11) {
			if (type == 0) {
				formatNum = num.replace(/(\d{3})(\d{4})(\d{4})/, '$1-****-$3');
			} else {
				formatNum = num.replace(/(\d{3})(\d{4})(\d{4})/, '$1-$2-$3');
			}
		} else if (num.length == 8){
			formatNum = num.replace(/(\d{4})(\d{4})/, '$1-$2');
		} else {
			if (num.indexOf('02') == 0) {
				if (type == 0){
					formatNum = num.replace(/(\d{2})(\d{4})(\d{4})/, '$1-****-$3');
				} else {
					formatNum = num.replace(/(\d{2})(\d{4})(\d{4})/, '$1-$2-$3');
				}
			} else {
				if ( type == 0) {
					formatNum = num.replace(/(\d{3})(\d{3})(\d{4})/, '$1-***-$3');
				} else {
					formatNum = num.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
				}
			}
		}
		return formatNum;
	}
});
</script>
</body>
</html>