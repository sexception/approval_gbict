<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<%@ taglib prefix="jwork" uri="http://www.egovframe.go.kr/tags/ext/jfile/jsp"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<%
	LoginVO loginUser = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("loginUser", loginUser);
%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>개인기록카드</title>
<link rel="stylesheet" type="text/css"	href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css"	href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css"	href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css"	href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css"	href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript"
	src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
</head>

<body>

	<div class="popupprofilewrap">
		<h1 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>개인기록카드
		</h1>
		<div class="space20"></div>
		<div id="Layer1">
			<!--메뉴-->

				<span id = "detailInfoY">
				<div class="tabs">
				<ul>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
				</div>
				</span>
				<span id = "detailInfoN">
				<div class="tabs">
				<ul>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
				</ul>
				</div>
				</span>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="width130">
						<col class="width130">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<td rowspan="4">
								<%-- <img width="150" src="<c:url value='/images/pohangTp/main/nophoto.png'/>" alt="증명사진"> --%>
								<c:if test="${not empty adbUser.fileId}">
									<img src="<c:url value='/imageview.do'/>?fileId=${adbUser.fileId}" style="height:150px !important; width:auto !important" />
								</c:if>
								<c:if test="${empty adbUser.fileId}">
									<img src="<c:url value='/images/pohangTp/main/nophoto.png'/>" style="height:150px !important; width:auto !important">
								</c:if>
							</td>
							<th>성명</th>
							<td>${adbUser.userNm}</td>
						</tr>
						<tr>
							<th>부서명</th>
							<td>${adbUser.orgnztNm}</td>
						</tr>
						<tr>
							<th>직급</th>
							<td>${adbUser.ofcpsNm}</td>
						</tr>
						<tr>
							<th>직책</th>
							<td>${adbUser.rspofcNm}</td>
						</tr>
						<tr>
							<th>이메일</th>
							<td colspan="2">${adbUser.emailAdres}</td>
						</tr>
						<tr>
							<th>사무실 전화번호</th>
							<td colspan="2" name="offmTelno">${adbUser.offmTelno}</td>
						</tr>
						<tr>
							<th>팩스 번호</th>
							<td colspan="2" name="fxnum">${adbUser.fxnum}</td>
						</tr>
						<tr>
							<th>휴대전화</th>
							<td colspan="2" name="mbtlnum">${adbUser.mbtlnum}</td>
						</tr>
<!-- 						<tr> -->
<!-- 							<th>주민번호</th> -->
<!-- 							<td colspan="2"></td> -->
<!-- 						</tr> -->
<!-- 						<tr> -->
<!-- 							<th>계좌번호</th> -->
<!-- 							<td colspan="2"></td> -->
<!-- 						</tr> -->
						<tr>
							<th>주소</th>
							<td colspan="2">${adbUser.houseAdres}</td>
						</tr>
						<tr id="passwordModifyTr">
							<th>패스워드</th>
							<td colspan="2">
								<input type="hidden" class="inputText width200" name="password" value=""/>
								<button type="button" class="btn password" esntlId="${adbUser.esntlId}" emplyrId="${adbUser.emplyrId}">패스워드 변경</button>
							</td>
						</tr>
<!-- 				emplyrId		<tr> -->
<!-- 							<th>패스워드 힌트</th> -->
<!-- 							<td colspan="2"> 비밀번호 변경</td> -->
<!-- 						</tr> -->
<!-- 						<tr> -->
<!-- 							<th>패스워드 정답</th> -->
<!-- 							<td colspan="2"> 비밀번호 변경</td> -->
<!-- 						</tr> -->
						<tr>
							<th>상태</th>
							<td colspan="2">${adbUser.statusNm}</td>
						</tr>
						<c:if test="${delegate.agentAt == 'Y'}">
							<tr>
								<th>대결자 정보</th>
								<td colspan="2">${delegate.agentSDate} ~ ${delegate.agentEDate} [[${delegate.agentNm}]]</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
		<div id="Layer2">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="width130">
						<col class="widthauto">
						<col class="width130">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>학교</th>
							<td colspan="3">${adbUser.univNm}</td>
						</tr>
						<tr>
							<th>구분</th>
							<td>
								<c:if test="${adbUser.se eq 1}">졸업</c:if>
								<c:if test="${adbUser.se eq 2}">재학중</c:if>
								<c:if test="${adbUser.se eq 3}">휴학중</c:if>
								<c:if test="${adbUser.se eq 4}">수료</c:if>
								<c:if test="${adbUser.se eq 5}">중퇴</c:if>
								<c:if test="${adbUser.se eq 6}">자퇴</c:if>
								<c:if test="${adbUser.se eq 7}">졸업예정</c:if>
							</td>
							<th>졸업년도</th>
							<td>${adbUser.grdtnDe}</td>
						</tr>
						<tr>
							<th>전공</th>
							<td>${adbUser.major}</td>
							<th>부전공</th>
							<td>${adbUser.minor}</td>
						</tr>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
		<!--내용-->
		<div id="Layer3">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="width50">
						<col class="widthauto">
						<col class="widthauto">
						<col class="width80">
					</colgroup>
					<tbody class="alignC">
						<tr>
							<th>번호</th>
							<th>근무기간</th>
							<th>이동부서</th>
							<th>상태</th>
						</tr>
						<c:if test="${empty adbDeptMvmnList }">
							<tr>
								<td colspan="4">부서이동 내역이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="adbDeptMvmn" items="${adbDeptMvmnList}" varStatus="status">
						<tr>
							<td>${status.count}</td>
							<td>
								<fmt:parseDate var="eeptMvmnDate" value="${adbDeptMvmn.frstRegistPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
								<fmt:formatDate value="${eeptMvmnDate}" pattern="yyyy.MM.dd"/>
							</td>
							<td>${adbDeptMvmn.beforeOrgnztNm} - ${adbDeptMvmn.nowOrgnztNm}</td>
							<td>부서이동</td>
						</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
		<div id="Layer4">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="width130">
						<col class="widthauto">
						<col class="width130">
						<col class="widthauto">
					</colgroup>
					<tbody class="alignC">
						<tr>
							<th>총 휴가일수</th>
							<td>${creatTotal}일</td>
							<th>잔여휴가일수</th>
							<td>${creatTotal - useTotal + cancelTotal}일</td>
						</tr>
						<tr>
							<th>구분</th>
							<th colspan="2">휴가기간</th>
							<th>휴가일</th>
						</tr>
						<c:if test="${empty vcatnUseList }">
							<tr>
								<td colspan="4">휴가정보 내역이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="vcatnUse" items="${vcatnUseList}" varStatus="status">
							<tr>
								<td>
									<c:if test="${vcatnUse.vcatnSe eq '01'}">전일</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '02'}">반일</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '03'}">반일</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '04'}">공가</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '05'}">특별휴가</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '06'}">대체휴가</c:if>
									<c:if test="${vcatnUse.vcatnSe eq '07'}">병가</c:if>
								</td>
								<td colspan="2">
									<fmt:parseDate var="bgnde" value="${vcatnUse.bgnde}" pattern="yyyyMMdd"/>
									<fmt:formatDate value="${bgnde}" pattern="yy.MM.dd"/>
									-
									<fmt:parseDate var="endde" value="${vcatnUse.endde}" pattern="yyyyMMdd"/>
									<fmt:formatDate value="${endde}" pattern="yy.MM.dd"/>
								</td>
								<td>${vcatnUse.useDaycnt}</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
		<!--내용-->
		<div id="Layer5">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--//내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="widthauto">
						<col class="width100">
						<col class="width150">
					</colgroup>
					<thead>
						<tr>
							<th>출장목적</th>
							<th>출장지</th>
							<th>출장기간</th>
						</tr>
					</thead>
					<tbody class="alignC">
						<c:if test="${empty dtCnsulList }">
							<tr>
								<td colspan="3">국내출장정보 내역이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="item" items="${dtCnsulList }">
							<tr>
								<td>${item.DT_PURPOSE }</td>
								<td>${item.DT_LOCATION }</td>
								<td>
									<fmt:parseDate var="sDate" value="${item.SDATE}" pattern="yyyy-MM-dd"/>
									<fmt:formatDate value="${sDate}" pattern="yy.MM.dd"/>
									-
									<fmt:parseDate var="eDate" value="${item.EDATE}" pattern="yyyy-MM-dd"/>
									<fmt:formatDate value="${eDate}" pattern="yy.MM.dd"/>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
		<div id="Layer6">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<table class="tablewrite">
					<colgroup>
						<col class="widthauto">
						<col class="width100">
						<col class="width150">
					</colgroup>
					<thead>
						<tr>
							<th>출장목적</th>
							<th>출장지</th>
							<th>출장기간</th>
						</tr>
					</thead>
					<tbody class="alignC">
						<c:if test="${empty btCnsulList }">
							<tr>
								<td colspan="3">해외출장정보 내역이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="item" items="${btCnsulList }">
							<tr>
								<td>${item.BT_PURPOSE }</td>
								<td>${item.BT_LOCATION }</td>
								<td>
									<fmt:parseDate var="sDate" value="${item.SDATE}" pattern="yyyy-MM-dd"/>
									<fmt:formatDate value="${sDate}" pattern="yy.MM.dd"/>
									-
									<fmt:parseDate var="eDate" value="${item.EDATE}" pattern="yyyy-MM-dd"/>
									<fmt:formatDate value="${eDate}" pattern="yy.MM.dd"/>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
		<div id="Layer7">
			<!--메뉴-->
			<div class="tabs">
				<ul>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','show','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">직원정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','show','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">학력정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','show','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','hide')">부서이동</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','show','Layer5','','hide','Layer6','','hide','Layer7','','hide')">휴가정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','show','Layer6','','hide','Layer7','','hide')">국내출장정보</a></li>
					<li><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','show','Layer7','','hide')">해외출장정보</a></li>
					<li class="actived"><a href="#" onclick="MM_showHideLayers('Layer1','','hide','Layer2','','hide','Layer3','','hide','Layer4','','hide','Layer5','','hide','Layer6','','hide','Layer7','','show')">초과근무</a></li>
				</ul>
			</div>
			<div class="tabmenuline"></div>
			<!--//메뉴-->
			<!--내용-->
			<div class="profilesection">
				<c:forEach var="item" items="${otoCnsulList }">
					<c:set var="otoTotal" value="${otoTotal + item.DIFF }"/>
				</c:forEach>

				<table class="tablewrite">
					<colgroup>
						<col class="width80">
						<col class="widthauto">
						<col class="width100">
						<col class="width100">
					</colgroup>
					<tbody class="alignC">
						<tr>
							<th colspan="2">총 사용시간</th>
							<td colspan="2">${otoTotal / 60 }시간</td>
							<%-- <th>잔여휴가일수</th>
							<td>${creatTotal - useTotal}</td> --%>
						</tr>
						<tr>
							<th>종류</th>
							<th>내용</th>
							<th>근무일자</th>
							<th>근무시간</th>
						</tr>
						<c:if test="${empty otoCnsulList }">
							<tr>
								<td colspan="4">초과근무정보 내역이 없습니다.</td>
							</tr>
						</c:if>
						<c:forEach var="item" items="${otoCnsulList }">
							<tr>
								<td>${item.OTO_TY }</td>
								<td>${item.OTO_CN }</td>
								<td>
									<fmt:parseDate var="sDate" value="${item.OTO_DATE}" pattern="yyyy-MM-dd"/>
									<fmt:formatDate value="${sDate}" pattern="yy.MM.dd"/>
								</td>
								<td>
									${item.STIME } - ${item.ETIME }
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
			<!--//내용-->
		</div>
	</div>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script>
		function MM_findObj(n, d) { //v4.01
			var p,i,x;  if(!d) d=document; if((p=n.indexOf("?"))>0&&parent.frames.length) {
			d=parent.frames[n.substring(p+1)].document; n=n.substring(0,p);}
			if(!(x=d[n])&&d.all) x=d.all[n]; for (i=0;!x&&i<d.forms.length;i++) x=d.forms[i][n];
			for(i=0;!x&&d.layers&&i<d.layers.length;i++) x=MM_findObj(n,d.layers[i].document);
			if(!x && d.getElementById) x=d.getElementById(n); return x;
			}

			function MM_showHideLayers() { //v6.0
			var i,p,v,obj,args=MM_showHideLayers.arguments;
			for (i=0; i<(args.length-2); i+=3) if ((obj=MM_findObj(args[i]))!=null) { v=args[i+2];
			if (obj.style) { obj=obj.style; v=(v=='show')?'visible':(v=='hide')?'hidden':v; }
			obj.visibility=v; }
		}
		(function() {
				$('#detailInfoN').show();
				$('#detailInfoY').hide();
			var author = "<c:out value='${loginUser.author}'/>";
			var esntlId = "<c:out value='${loginUser.uniqId}'/>";
			if (author.indexOf('A') > -1 || esntlId == '${adbUser.esntlId}') {
				$('#detailInfoY').show();
				$('#detailInfoN').hide();
			}
			else{
				$('#passwordModifyTr').hide();
			}
		})();
		// 패스워드 변경 버튼 클릭
		$('.password').click(function() {
			var esntlId = $(this).attr('esntlId');
			var emplyrId = $(this).attr('emplyrId');
			var url = "<c:url value='/sppartners/adb/selectPasswordPopup.do?esntlId='/>" + esntlId + '&emplyrId=' + emplyrId + '&cmd=P';
			window.open(url,'','scrollbars=no,menubar=no,left=200,top=200,width=400,height=300, resizable=no,toolbar=no,location=no,status=no');
		});

	$(document).ready(function() {
		/* 전화번호 포맷 변경. */
		$('[name=offmTelno]').text(phoneFomatter($('[name=offmTelno]').text()));
		$('[name=fxnum]').text(phoneFomatter($('[name=fxnum]').text()));
		$('[name=mbtlnum]').text(phoneFomatter($('[name=mbtlnum]').text()));

		/**
		 * 전화번호 포맷.
		 */
		function phoneFomatter(num, type){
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