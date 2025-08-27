<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	
<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", user.getAuthor());
%>

<div class="submenu">
	<h2>지식관리</h2>
	<ul>
		<!-- badge 게시판 총 게시물 수 -->
		<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=1'/>"><h3 class="h3border-sy">지식정보관리<span class="badge knoList1">0</span></h3></a></li>
		<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=7'/>"><h3 class="h3border-sy">지식Q&A<span class="badge knoList7">0</span></h3></a></li>
		<li><h3>지식마스터</h3>
			<ul>
				<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=2'/>">- 즐겨찾기<span class="badge knoList2">0</span></a></li>
				<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=3'/>">- 등록한지식<span class="badge knoList3">0</span></a></li>
				<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=5'/>">- 요청한지식<span class="badge knoList5">0</span></a></li>
				<li><a href="<c:url value='/dam/per/EgovComDamKnoQnAList.do?knoListKind=6'/>">- 답변한지식<span class="badge knoList6">0</span></a></li>
				<li><a href="<c:url value='/dam/per/EgovComDamPersonalList.do?knoListKind=4'/>">- 임시저장<span class="badge knoList4">0</span></a></li>
			</ul>
		</li>
		<c:if test="${author.indexOf('A') > -1}">
			<li><a href="<c:url value='/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind=11'/>"><h3 class="h3border-sy">지식마스터(관리자모드)</h3></a></li>
		</c:if>
	</ul>
</div>

<script>
$(document).ready(function() {
	// 지식정보관리 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=1'/>", function(data) {
		//console.log(data);
		$('.knoList1').text(data.totCnt);
	});
	
	// 지식Q&A 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=7'/>", function(data) {
		//console.log(data);
		$('.knoList7').text(data.totCnt);
	});
	
	// 즐겨찾기 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=2'/>", function(data) {
		//console.log(data);
		$('.knoList2').text(data.totCnt);
	});
	
	// 등록한지식 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=3'/>", function(data) {
		//console.log(data);
		$('.knoList3').text(data.totCnt);
	});
	
	// 요청한지식 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=5'/>", function(data) {
		$('.knoList5').text(data.totCnt);
	});
	
	// 답변한지식 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoQnAListCount.do?knoListKind=6'/>", function(data) {
		$('.knoList6').text(data.totCnt);
	});
	
	// 임시저장 개 수
	$.post("<c:url value='/dam/per/EgovComDamKnoListCount.do?knoListKind=4'/>", function(data) {
		$('.knoList4').text(data.totCnt);
	});
});

</script>