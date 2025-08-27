<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<%
	/**
	 * @Class Name  : docFormDetail.jsp
	 * @Description : docFormDetail 화면
	 * @Modification Information
	 * @
	 * @  수정일     수정자                   수정내용
	 * @ -------    --------    ---------------------------
	 * @ 2016.07.06  임종호                  최초 생성
	 *
	 *  @author 임종호
	 *  @since 2016.07.06
	 *  @version 1.0
	 *  @see
	 *  
	 */
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javaScript">
	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	function fnInit(){
	}
	/* ********************************************************
	 * 목록 으로 가기
	 ******************************************************** */
	function fnList(){
		var frm = jQuery('form[name="frmDocForm"]');
		frm.attr('action', "<c:url value='/efd/config/DocFormList.do'/>");
		frm.submit();
	}
	/* ********************************************************
	 * 수정화면으로  바로가기
	 ******************************************************** */
	function fnModify(){
		var frm = jQuery('form[name="frmDocForm"]');
		frm.attr('action', "<c:url value='/efd/config/DocFormModifyView.do'/>");
		frm.find('input[name="docFormId"]').val('${result.docFormId}');
		frm.submit();
	}
	/* ********************************************************
	 * 삭제 처리 함수
	 ******************************************************** */
	/* function fnDelete(){
		if (confirm("<spring:message code="common.delete.msg" />")) {
			var varForm			= document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalRemove.do'/>";
			varForm.docFormId.value = "${result.docFormId}";
			varForm.submit();
		}
	} */
</script>

<!-- 컨텐츠영역 -->
<form name="frmDocForm" method="get">
	<input type="hidden" name="searchCondition" value="${docFormVO.searchCondition }"/>
	<input type="hidden" name="searchKeyword" value="${docFormVO.searchKeyword }"/>
	<input type="hidden" name="pageIndex" value="${docFormVO.pageIndex }"/>
	<input type="hidden" name="docFormId" type="hidden">

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>문서양식관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnList();">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnModify();">수정</button>
			<!-- <button type="button" class="btn" onClick="fncRemoveBkmk();">삭제</button> -->
		</div>
	</div>
	<div class="subcontents">
		<table class="table_view">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>순번</th>
					<td>${result.formOrdr}</td>
				</tr>
				<tr>
					<th>양식유형</th>
					<td>${result.formTyNm}</td>
				</tr>
				<tr>
					<th>양식명</th>
					<td>${result.formSj }</td>
				</tr>
				<tr>
					<th>양식설명</th>
					<td>${result.formDc}</td>
				</tr>
				<tr>
					<th>보존연한</th>
					<td>
						<c:choose>
							<c:when test="${result.prsrvTrm == 99}">영구</c:when>
							<c:otherwise>${result.prsrvTrm }&nbsp;년</c:otherwise>
						</c:choose>
					</td>
				</tr>
				<tr>
					<th>보안구분</th>
					<td>
				    	<c:if test="${result.scrtyAt eq 'Y'}">공개</c:if>
						<c:if test="${result.scrtyAt eq 'N'}">비공개</c:if>
					</td>
				</tr>
				<tr>
					<th>사용여부</th>
					<td>
					    <c:if test="${result.useAt == 'Y'}">사용</c:if>
				    	<c:if test="${result.useAt == 'N'}">미사용</c:if>
				    </td>
				</tr>
			</tbody>
		</table>
		<div class="space30"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="table_view">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${result.atchFileId}" />
				</c:import>
			</tbody>
		</table>
		
		<%-- <div class="space30"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>문서양식결재선
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="width300">
			</colgroup>
			<thead>
				<tr>
					<th>결재순서</th>
					<th>결재유형</th>
					<th>결재자ID</th>
					<th>직책명</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${sanctnLnList }">
					<tr>
						<td class="alignC">${fn:split(item.sanctnOrdr, '_')[1] }</td>
						<td class="alignC">${item.sanctnTyNm }</td>
						<td class="alignC"><c:if test="${not empty item.sanctnerId }">${item.userNm }(${item.orgnztNm })</c:if></td>
						<td class="alignC">${item.rspofcNm }</td>
					</tr>
				</c:forEach>
				<c:if test="${empty sanctnLnList}">
					<tr> 
						<td class="alignC" colspan="3">문서양식결재선이 없습니다.</td>
					</tr>   	          				 			   
				</c:if>
			</tbody>
		</table> --%>
		
		<div class="space30"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>문서양식관리 변수
		</h3>
		<table class="table_view">
			<colgroup>
				<col class="widthauto">
				<col class="widthauto">
				<col class="width300">
			</colgroup>
			<thead>
				<tr>
					<th>테이블명</th>
					<td colspan="2">${result.tableName }</td>
				</tr>
				<tr>
					<th>한글변수</th>
					<th>DB변수</th>
					<th>기능</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${paramList }">
					<tr>
						<td class="alignC">${item.hwpParam }</td>
						<td class="alignC">${item.dbParam }</td>
						<td class="alignC">
							<c:choose>
								<c:when test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCallEogvCal.do') }">달력</c:when>
								<c:when test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCmmnCode.do?type=one&codeId=COM056')}">휴가구분</c:when>
								<c:when test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCmmnCode.do?type=one&codeId=COM107')}">초과근무종류구분</c:when>
								<c:otherwise>없음</c:otherwise>
							</c:choose>
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty paramList}">
					<tr> 
						<td class="alignC" colspan="3">문서양식관리 변수가 없습니다.</td>
					</tr>   	          				 			   
				</c:if>
			</tbody>
		</table>
		<!-- 문서작성 -->
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />