<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- <link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>"> --%>
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />
<link rel="stylesheet" href="<c:url value='/css/vendor/css/default/style.min.css'/>" />
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script src="<c:url value='/js/egovframework/com/sppartners/efd/approval.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>
<script type="text/javascript">
$(function() {
	$(".slidehidden").hide();
	$(".table_list .slidelist").click(function(event) {
		if( event.target.localName == 'a' || event.target.localName == 'i' || event.target.localName == 'input' || event.target.localName == 'button' ) return;
		$(this).next(".slidehidden").slideToggle({
			duration: 0
			, start: function(obj) {
				$('.slidehidden').not($(this)).hide();
			}
		});
	});
});

function fncSearchKey() {
	if(event.keyCode == 13) { fncSearch(); };
}
</script>
<div class="submenu">
	<h2>전자결재</h2>
	<ul>
		<!-- badge 게시판 총 게시물 수 -->
		<li><h3>기안함</h3>
			<ul>
				<li><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>" class="list-group-item list-group-item-action">- 기안문서</a></li>

				<li><a href="<c:url value='/efd/draft/DraftingRegistView.do?cnsulSttus=02&pageUnit=20&pageIndex=1'/>" class="list-group-item list-group-item-action">- 기안작성</a></li>
				<li><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=01'/>" class="list-group-item list-group-item-action">- 임시저장문서<span class="badge" id="C2">0</span></a></li>
			</ul>
		</li>
		<li><h3>결재함</h3>
			<ul>
				<li><a href="<c:url value='/efd/approval/WaitingList.do'/>">- 결재대기문서<span class="badge" id="C3">0</span></a></li>
				<li><a href="<c:url value='/efd/approval/ProceedingList.do?cnsulSttus=02'/>">- 진행문서<span class="badge" id="C4">0</span></a></li>
			</ul>
		</li>
		<li><h3>문서함</h3>
			<ul>
				<li><a href="<c:url value='/efd/document/DocumentList.do'/>">- 문서대장</a></li>
				<li><a href="<c:url value='/efd/document/DocumentList.do?formTy=FORM02'/>">- 출장대장</a></li>
				<li><a href="<c:url value='/efd/document/DocumentList.do?formTy=FORM05'/>">- 지급요청</a></li>
				<%-- <li><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=04'/>">- 기안문서<span class="badge">0</span></a></li> --%>
				<li><a href="<c:url value='/efd/approval/ProceedingList.do?cnsulSttus=04'/>">- 결재문서<span class="badge" id="C6">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/CCList.do'/>">- 참조문서<span class="badge" id="C7">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/AgentList.do'/>">- 대결/후열문서<span class="badge" id="C8">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/ShareList.do'/>">- 전달문서<span class="badge" id="C9">0</span></a></li>
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/pre/PreApprovalList.do'/>">- 이전데이터</a></li>
				</c:if>
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/document/DocumentMasterList.do'/>">- 문서마스터</a></li>
				</c:if>
			</ul>
		</li>
		<li><h3>접수함</h3>
			<ul>
				<li><a href="<c:url value='/efd/receive/WaitingList.do'/>">- 수신대기문서<span class="badge" id="C10">0</span></a></li>
				<li><a href="<c:url value='/efd/receive/OdRequestList.do'/>">- 공문접수신청<span class="badge" id="C11">0</span></a></li>
				<%-- <li><a href="<c:url value='/efd/receive/CertificateList.do'/>">- 증명서발급신청<span class="badge" id="C12">0</span></a></li> --%>
				<c:if test="${author.indexOf('J') > -1 or author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/receive/OutsideClassList.do'/>">- 외부강의신고서<span class="badge" id="C13">0</span></a></li>
				</c:if>
				<c:if test="${author.indexOf('M') > -1 or author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/receive/BtresultList.do'/>">- 출장복명서<span class="badge" id="C14">0</span></a></li>
				</c:if>
			</ul>
		</li>
		<%-- <li>문서함
			<ul>
				<li><a href="<c:url value='/efd/document/DocumentList.do'/>">- 문서관리<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/pre/PreApprovalList.do'/>">- 이전데이터</a></li>
			</ul>
		</li> --%>
		<li><h3>설정</h3>
			<ul>
				<!--<c:if test="${author eq 'A'}"/> -->
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/config/DocFormList.do'/>">- 문서양식관리</a></li>
				</c:if>
				<li><a href="<c:url value='/sppartners/sanctnAgent/list.do'/>">- 대결자관리</a></li>
			</ul>
		</li>
	</ul>
</div>

<script type="text/javascript">
	var pUrl = "<c:url value='/efd/LeftMenuBedge.do'/>";
	/* jQuery.ajax({
		url: pUrl
		, type: 'post'
	})
	.done(function(data) {
		jQuery('.badge').each(function(i) {
			var param = "C" + parseInt(i+1);
			jQuery(this).html(data[param]);
		});
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	}); */
	jQuery.post(pUrl, function(data) {
		jQuery('.badge').each(function(i) {
			//var param = "C" + parseInt(i+1);
			var param = jQuery(this).attr('id');
			jQuery(this).html(data[param]);
		});
	});
</script>
