<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>
<% pageContext.setAttribute("crlf", "\r\n"); %>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("author", user.getAuthor());
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu03" />

<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<script type="text/javaScript" language="javascript">
	/* ********************************************************
	 * 지식 답변 등록화면
	 ******************************************************** */
	function fnKnoAnswerRegist(knoId){
		var retVal;
		var url = "<c:url value='/dam/per/EgovComDamKnoAnswerRegistView.do?knoId=' />"+knoId;
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 610px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
		//IE에서만 작동
/* 		if(retVal)
		{	
			fnCallback(retVal);
		} */
// 		window.open("<c:url value='/dam/per/EgovComDamKnoAnswerRegistView.do?knoId='/>"+knoId,'',' scrollbars=yes,menubar=no,left=200,top=200,width=600,height=500 resizable=no,toolbar=no,location=no,status=no')
	}
	/* ********************************************************
	 * 지식 답변 수정화면
	 ******************************************************** */
	function fnKnoAnswerModify(knoAnswerId){
		var retVal;
		var url = "<c:url value='/dam/per/EgovComDamKnoAnswerModifyView.do?knoId=' />"+knoAnswerId;
		var varParam = new Object();
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 610px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
		//IE에서만 작동
		if(retVal)
		{	
			fnCallback(retVal);
		}
// 		window.open('<c:url value="/dam/per/EgovComDamKnoAnswerModifyView.do?knoId="/>'+knoAnswerId,'',' scrollbars=yes,menubar=no,left=200,top=200,width=600,height=500 resizable=no,toolbar=no,location=no,status=no')
	}
	
	function fnCallback(result){
		if(result != null){
			window.location.reload(true);
		}
	}
	function showModalDialogCallback() {
		setTimeout(function() {
		window.location.reload(true);
		}, 1100);
 	}
/* 	//크롬에서만 작동
	function showModalDialogCallback(retVal) {
		fnCallback(retVal);
	}
	function fnCallback(result){
		if(result != null){
			window.location.reload(true);
		}
	} */
	/* ********************************************************
	 * 지식 답변 삭제
	 ******************************************************** */
	function fnKnoAnswerRemove(knoAnswerId,frst){
		if (confirm("삭제하시겠습니까?")){
			var varForm = document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamKnoQnARemove.do?knoAnswerId='/>"+knoAnswerId+"&ansFrstRegisterId="+frst;
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}

	}
	/* ********************************************************
	 * 지식 QnA 삭제
	 ******************************************************** */
	 function fnKnoQnARemove(){
		if (confirm("삭제하시겠습니까?")){
			var varForm = document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamKnoQnARemove.do'/>";
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	/* ********************************************************
	 * 지식 QnA 수정화면 이동
	 ******************************************************** */
	function fnKnoQnAModify(){
		var varForm = document.all["Form"];
		varForm.action      = "<c:url value='/dam/per/EgovComDamKnoQnAModifyView.do?knoListKind='/>"+${param.knoListKind};
		varForm.knoId.value = "${result.knoId}";
		varForm.submit();
	}
</script>
<!-- 컨텐츠영역 -->
<base target="_self" />
<form name="Form" action="<c:url value='/dam/per/EgovComDamKnoQnAModify.do'/>" method="post" enctype="multipart/form-data">
	<input name="knoId" type="hidden" value=""/>
	<input name="cmd" type="hidden" value="Modify">
	<input name="frstRegisterId" type="hidden" value="<c:out value='${result.frstRegisterId }'/>">
	<input name="knoListKind" type="hidden" value="${param.knoListKind}"/>
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>
				<c:if test="${param.knoListKind eq 5}">요청한지식</c:if>
				<c:if test="${param.knoListKind eq 6}">답변한지식</c:if>
				<c:if test="${param.knoListKind eq 7}">지식Q&A</c:if>
				<c:if test="${param.knoListKind eq 11}">지식마스터(관리자모드)</c:if>
			</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<c:choose>
					<c:when test="${param.knoListKind ne 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoQnAList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
				</c:choose>
			</div>
			<div class="fr">
				<c:choose>
					<c:when test="${param.knoListKind ne 11}">
						<c:if test="${userLoginId eq result.frstRegisterId || author.indexOf('A') > -1}">
							<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoQnAModify();">수정</button>
							<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoQnARemove();">삭제</button>
						</c:if>
					</c:when>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoQnARemove();">삭제</button>
					</c:when>
				</c:choose>
			</div>
		</div>
		<div class="subcontents">
			<!-- 작성문서정보 -->
			<table class="table_view">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
					<col class="width150">
					<col class="widthauto">
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody>
					<tr>
						<th>지식유형</th>
						<td>
							<c:set var="knoTypeCd" value="${fn:split(result.knoTypeCd,',')}"/>
							<c:forEach var="TypeCd" items="${knoTypeCd}" varStatus="status">
								<c:forEach var="codeResult" items="${codeResultList}" varStatus="status">
									<c:if test="${codeResult.knoTypeCd eq TypeCd}">
										${codeResult.knoTypeNm}
									</c:if> 
								</c:forEach>
							</c:forEach>
						</td>
						<th>요청자</th>
						<td>${result.userNm}</td>
						<th>요청일자</th>
						<td>
							<fmt:parseDate var="dateString" value="${result.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
						</td>
					</tr>
					<tr>
						<th>제목</th>
						<td colspan="5">${result.knoNm}</td>
					</tr>
					<tr>
						<th>내용</th>
						<td colspan="5">${fn:replace(result.knoCn, crlf, '<br>')}</td>
					</tr>
					<tr>
						<th>태그</th>
						<td colspan="5">				
							<c:set var="knoKwrd" value="${fn:split(result.knoKwrd,',')}"/>
							<c:forEach var="kwrd" items="${knoKwrd}" varStatus="status">
								${kwrd} &nbsp;&nbsp;
							</c:forEach>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space20"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="table_view">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<td>
							<div id="egovComFileList">
								<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
									<c:param name="param_atchFileId" value="${result.atchFileId}" />
									<c:param name="param_sp" value="Y" />
								</c:import>
							</div>
						</td>
					</tr>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				</tbody>
			</table>
			<div class="space20"></div>
			<h3 class="subtitle2">
				<c:if test="${!empty resultList}"><i class="fa fa-th-large" aria-hidden="true"></i>답변</c:if>
			</h3>
			<c:forEach var="resultInfo" items="${resultList}" varStatus="i">
				<table class="<c:if test="${i.index eq 0}">tableview</c:if><c:if test="${i.index ne 0}">tablewrite</c:if>">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
						<col class="width150">
						<col class="width200">
						<col class="width150">
						<col class="width200">
					</colgroup>
					<tbody>
						<tr>
							<th>작성자</th>
							<td class="alignL">
								${resultInfo.userNm}
								<fmt:parseDate var="dateString" value="${resultInfo.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
								<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
							 </td>
							<th>출처</th>
							<td class="alignL">${resultInfo.knoOrigin}</td>
						</tr>
						<tr>
							<th>내용</th>
							<td colspan="5" class="alignL">${resultInfo.knoCn}</td>
						</tr>
						<!-- 답변첨부파일 -->
						<tr>
							<th>첨부파일</th>
							<td colspan="5" class="alignL">
								<div id="egovComFileList">
									<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
										<c:param name="param_atchFileId" value="${resultInfo.atchFileId}" />
										<c:param name="param_sp" value="Y" />
									</c:import>
								</div>
							</td>
						</tr>
					</tbody>
					<tbody>
						<tr>
							<td colspan="6" align="right">
								<c:if test="${resultInfo.frstRegisterId eq userLoginId || author.indexOf('A') > -1}">
									<button type="button" class="btn" onClick="javascript:fnKnoAnswerModify('${resultInfo.knoId}');">수정</button>
									<button type="button" class="btn" onClick="javascript:fnKnoAnswerRemove('${resultInfo.knoId}','${resultInfo.frstRegisterId }');">삭제</button>
								</c:if>
							</td>
						</tr>
					</tbody>
				</table>
			</c:forEach>
			<!-- 문서작성 -->
		</div>
		<!-- 하단메뉴 -->
		<div class="bottombtngroup">
			<div class="fl">
				<c:choose>
					<c:when test="${param.knoListKind ne 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoQnAList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
				</c:choose>
			</div>
			<div class="fr">
				<c:choose>
					<c:when test="${param.knoListKind ne 11}">
						<button type="button" class="btn_search width80 bgcolor13" onClick="javascript:fnKnoAnswerRegist('${result.knoId}')">답변등록</button>
					</c:when>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoQnARemove();">삭제</button>
					</c:when>
				</c:choose>
			</div>
		</div>
		<!-- 하단메뉴 -->
	</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
