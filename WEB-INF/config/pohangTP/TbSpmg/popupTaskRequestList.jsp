
<%
	/*
	 * 날짜 : 20160818
	 * 작성자 : 채종욱
	 * 목적 : 지원사업 연구 과제 팝업 리스트 
	 * 변경내용 : 디자인 작성 및 리스트, 입력 구현
	 * 
	 */
%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<base target="_self" />
<title>사업공고검색</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta http-equiv="content-language" content="ko">

<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/popup.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>"></script>

<script type="text/javascript">
	function fnClick(taskReqstSeq, taskNameKo) {
		var retVal = taskReqstSeq + "|" + taskNameKo;
		
		setReturnValue(retVal);
		
		window.returnValue = retVal;
		
  		window.close();
	}
	/* pagination 페이지 링크 function */
	function fnLinkPage(pageNo) {
		document.f_form.pageIndex.value = pageNo;
		document.f_form.action = "<c:url value='/eplatform/Project/PopupAcceptInfo.do'/>";
		document.f_form.submit();
	}
</script>
</head>

<body>
	<form name="searchForm" method="post">
		<div class="popupwrap">

			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>연구 사업공고검색
			</h3>
			<div class="fr topsch">
				<select class="selectText width100" name="searchCondition">
					<option>선택</option>
					<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>사업연도</option>
					<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>과제명</option>
					<option value="5" <c:if test="${searchVO.searchCondition == '5'}">selected="selected"</c:if>>지원기관</option>
				</select>
				<input type="text" class="inputText width200" value="${searchVO.searchKeyword}" placeholder="검색어 입력" name="searchKeyword">
				<button type="submit" class="btn">검색</button>
			</div>
			<table class="tablelist">
				<colgroup>
					<col class="width70">
					<col class="width120">
					<col>
					<col class="width150">
					<col class="width150">
					<col class="width80">
				</colgroup>
				<thead>
					<tr>
						<th>번호</th>
						<th>사업연도</th>
						<th>과제명</th>
						<th>지원기관</th>
						<th>등록일</th>
						<th>선택</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="result" items="${resultList}" varStatus="status">
						<tr>
							<td>
								<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
							</td>
							<td><c:out value="${result.bsnsNum}" />년</td>
							<td>
								<c:out value="${result.taskNameKo}" />
							</td>
							<td>
								<c:out value="${result.spnt}" />
							</td>
							<td>
								<fmt:formatDate value="${result.cdate}" pattern="yyyy.MM.dd" />
							</td>
							<td>
								<button type="button" class="btn popupselect" onclick="javascript:fnClick('<c:out value='${result.taskReqstSeq}'/>','<c:out value='${result.taskNameKo}'/>')">선택</button>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
			<div class="bottombtngroup">
				<div class="pageNum">
					<ul class="pagination pagination-sm">
						<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
					</ul>
				</div>
			</div>
		</div>
	</form>
</body>
</html>