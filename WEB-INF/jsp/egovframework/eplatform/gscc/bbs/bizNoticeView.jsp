<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<script type="text/javascript">
function fn_egov_delete_notice() {
	if (confirm('<spring:message code="common.delete.msg" />')) {
		document.frm.action = "<c:url value='/eplatform/gscc/bizNoticeDelete.do'/>";
		document.frm.submit();
	}
}
function fn_egov_update_notice()
{
	document.frm.action = "<c:url value='/eplatform/gscc/BoardControllModify.do'/>";
	document.frm.submit();
}
</script>
<form name="frm" method="post" action="">
<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>" >
<input type="hidden" name="nttId" value="<c:out value='${boardVO.nttId}'/>" >
<input type="hidden" name="parnts" value="<c:out value='${boardVO.parnts}'/>" >
<input type="hidden" name="sortOrdr" value="<c:out value='${boardVO.sortOrdr}'/>" >
<input type="hidden" name="replyLc" value="<c:out value='${boardVO.replyLc}'/>" >
<input type="hidden" name="nttSj" value="<c:out value='${boardVO.nttSj}'/>">
<div class="subcontents">
	<table class="tableview">
		<colgroup>
			<col class="width120">
			<col class="width300">
			<col class="width120">
			<col class="width200">
		</colgroup>
		<tbody>
			<tr>
				<th>제목</th>
				<td colspan="3"><c:out value="${boardVO.nttSj}"/></td>
			</tr>
			<tr>
				<th>사업명</th>
				<td colspan="3"><c:out value="${boardVO.businessNm}"/></td>
			</tr>
			<tr>
				<th>공고명</th>
				<td colspan="3"><c:out value="${boardVO.noticeNm}"/></td>
			</tr>
			<tr>
				<th>작성자</th>
				<td><c:out value="${boardVO.frstRegisterNm}"/></td>
				<th>작성일</th>
				<td><c:out value="${boardVO.frstRegisterPnttm}"/></td>
			</tr>
			<tr>
				<th>소속</th>
				<td>${boardVO.orgnztNm}</td>
				<th>연락처</th>
				<td>${boardVO.areaNo}-${boardVO.middleTelNo}-${boardVO.endTelNo}</td>
			</tr>
			<tr>
				<fmt:parseDate var="acceptStartDt" value="${boardVO.acceptStartDt}" pattern="yyyyMMdd" />
				<fmt:parseDate var="acceptEndDt" value="${boardVO.acceptEndDt}" pattern="yyyyMMdd" />
				<fmt:parseDate var="businessStartDt" value="${boardVO.businessStartDt}" pattern="yyyyMMdd" />
				<fmt:parseDate var="businessEndDt" value="${boardVO.businessEndDt}" pattern="yyyyMMdd" />

				<th>접수기간</th>
				<td><fmt:formatDate value="${acceptStartDt}" pattern="yyyy-MM-dd" /> ~ <fmt:formatDate value="${acceptEndDt}" pattern="yyyy-MM-dd" /></td>
				<th>사업기간</th>
				<td><fmt:formatDate value="${businessStartDt}" pattern="yyyy-MM-dd" /> ~ <fmt:formatDate value="${businessEndDt}" pattern="yyyy-MM-dd" /></td>
			</tr>
			<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
			<c:import url="/eplatform/gscc/selectBizNoticeFileInfs.do" charEncoding="utf-8">
				<c:param name="param_atchFileId" value="${boardVO.atchFileId}" />
			</c:import>
			</td>
			<!-- //여기까지 반복 -->
<!-- 							<tr> -->
<!-- 								<th>첨부파일</th> -->
<!-- 								<td colspan="3"> -->
<!-- 									<a href="#" onClick="return false;">첨부파일.pdf</a> -->
<!-- 								</td> -->
<!-- 							</tr> -->
			<tr>
				<td class="pd20" colspan="4">
					<p>
						<c:out value="${boardVO.nttCn}" escapeXml="false"/>
					</p>
				</td>
			</tr>
		</tbody>
	</table>
	<c:if test="${isAuthenticated eq true}"> 
		<div class="btngroup fleft">
			<button type="button" class="btn01 bgcolor01" onClick="fn_egov_delete_notice()">삭제</button>
			<button type="button" class="btn01 bgcolor01" onClick="fn_egov_update_notice()">수정</button>
		</div>
	</c:if>
	<div class="btngroup fright">
		<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=${boardVO.bbsId}&bbsAttrbCode=BBSA03'">목록보기</button>
	</div>
</div>
</form>