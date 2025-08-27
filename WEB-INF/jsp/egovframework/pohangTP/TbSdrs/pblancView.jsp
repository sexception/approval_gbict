<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_goList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"
		document.subForm.submit();
	}

	function fn_goModify() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancModify.do'/>"
		document.subForm.submit();
	}

	function fn_goDelete() {
		if(confirm("해당 공고정보를 삭제 하시겠습니까?") == true){
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancDelete.do'/>"
			document.subForm.submit();
		}else{
			return;
		}
	}
	function fn_goApproval() {
		var dom = '<input type="hidden" name="formTyNm" value="공고정보양식" />';
		jQuery('form[name="subForm"]').append(dom);
		document.subForm.action = "<c:url value='/efd/draft/DraftingTargetRegistView.do' />";
		document.subForm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<form name="subForm" method="post">
		<input type="hidden" name="pblancseq" value="${tbSdrsPblancVO.pblancseq}"/>
		<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}"/>
		<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}"/>
		<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
		<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	</form>
	<div class="topbtngroup">
		<c:if test="${tbSdrsPblancVO.sanctnCode == '01'}">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_goModify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_goDelete();">삭제</button>
		</div>
		</c:if>
		<div class="fl">
			<c:if test="${tbSdrsPblancVO.sanctnCode == '01'}">
			<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
			</c:if>
			<button type="button" class="btn" onClick="javascript:fn_goList();">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="space20"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>공고정보
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>사업연도</th>
					<td><c:out value="${tbSdrsPblancVO.bsnsnum}"/></td>
					<th>공고번호</th>
					<td><c:out value="${tbSdrsPblancVO.pblancnum}"/></td>
				</tr>
				<tr>
					<th>지원기관</th>
					<td><c:out value="${tbSdrsPblancVO.spnt}"/></td>
					<th>사업유형</th>
					<td><c:out value="${tbSdrsPblancVO.bsnstype}"/></td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3"><c:out value="${tbSdrsPblancVO.bsnsname}"/></td>
				</tr>
				<tr>
					<th>총 사업기간</th>
						<fmt:parseDate var="tosdate" value="${tbSdrsPblancVO.bsnstotsdate}" pattern="yyyyMMdd" />
						<fmt:parseDate var="toedate" value="${tbSdrsPblancVO.bsnstotedate}" pattern="yyyyMMdd" />
						<fmt:parseDate var="rqsdate" value="${tbSdrsPblancVO.rqstsdate}" pattern="yyyyMMdd" />
						<fmt:parseDate var="rqedate" value="${tbSdrsPblancVO.rqstedate}" pattern="yyyyMMdd" />						
					<td><fmt:formatDate value="${tosdate}" pattern="yyyy.MM.dd" /> ~ <fmt:formatDate value="${toedate}" pattern="yyyy.MM.dd" /></td>
					<th>신청기간</th>
					<td><fmt:formatDate value="${rqsdate}" pattern="yyyy.MM.dd" /> ~ <fmt:formatDate value="${rqedate}" pattern="yyyy.MM.dd" /></td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${tbSdrsPblancVO.atchFileId}" />
				</c:import>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>공고내용
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>내용</th>
					<td>
						<c:out value="${tbSdrsPblancVO.pblanccn}" escapeXml="false"/>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
<%-- 	<div class="bottombtngroup">
		<c:if test="${tbSdrsPblancVO.sanctnCode == '01'}">
			<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_goModify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_goDelete();">삭제</button>
		</div>
		</c:if>
		
		<div class="fr">
			<c:if test="${tbSdrsPblancVO.sanctnCode == '01'}">
			<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
			</c:if>
			<button type="button" class="btn" onClick="javascript:fn_goList();">목록</button>
		</div>
	</div> --%>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
