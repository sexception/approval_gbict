<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript">

	function fncDelPayInfo(obj, info) {
		location.href = "/sppartners/paySend/DelPayinfo.do?payInfoNo=" + info;
	}
	
	$(document).ready(function() {
		var resultMsg = "${error_message}";
		
		if (resultMsg != "") {
			alert('엑셀 업로드 중 오류가 발생했습니다. 다시시도해주십시오.');
		}
	});
	
	function fncSave() {
		if( $("#xlxsfile").val() != "" ) {
			var ext = $('#xlxsfile').val().split('.').pop().toLowerCase();
			if($.inArray(ext, ['xlsx']) == -1) {
				alert('등록 할수 없는 파일명입니다.');
				$("#xlxsfile").val(""); // input file 파일명을 다시 지워준다.
				return;
			}
		}
		
		jQuery("form[name='fm']").submit();
	}
</script>
<base target="_self">
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
			<h2>급여목록 전송관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
	</div>
	<div class="subcontents">
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>엑셀업로드
		</h3>
		<form name="fm" action="/sppartners/paySend/read.do" method="post" enctype="multipart/form-data">		
			<table class="table_write">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>파일업로드<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
								<input name="xlxsfile" id="xlxsfile" type="file" title="첨부파일입력" accept="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"/>
						</td>
						<td>
							<span class="button" style="text-align: left;">
								<button class="btn_search width50 bgcolor13 create" type="button" onclick="fncSave();">확인</button>
							</span>
						</td>
					</tr>
				</tbody>
			</table>
		</form>
		
		<table class="table_write">
			<colgroup>
				<col>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>등록일자</th>
					<th>비고</th>
				</tr>
				<c:choose>
					<c:when test="${list.size() ne 0 }">
						<c:forEach var="list" items="${list }" varStatus="status">
							<tr>
								<td style="text-align: center;">
									<fmt:parseDate var="dateString" value="${list.registDate }" pattern="yy-MM-dd"/>
									<a href="/sppartners/paySend/View.do?payInfoNo=${list.payInfoNo }"><fmt:formatDate value="${dateString}" pattern="yyyy-MM-dd"/></a>
								</td>
								<td style="text-align: center;">
									<span class="button" style="text-align: left;">
										<button class="btn_search width50 bgcolor13 create" onclick="fncDelPayInfo(this, ${list.payInfoNo });">삭제</button>
									</span>
								</td>
							</tr>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<tr>
							<td colspan="2" style="text-align: center;">데이터가 없습니다.</td>
						</tr>
					</c:otherwise>
				</c:choose>
			</tbody>
		</table>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />