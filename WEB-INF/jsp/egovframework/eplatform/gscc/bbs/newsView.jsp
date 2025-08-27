<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<script type="text/javascript">
function fn_egov_delete_notice() {
	if (confirm('<spring:message code="common.delete.msg" />')) {
		document.frm.action = "<c:url value='/eplatform/gscc/comBbsDelete.do'/>";
		document.frm.submit();
	}
}
function fn_egov_update_notice()
{
	document.frm.action = "<c:url value='/eplatform/gscc/BoardControllModify.do'/>";
	document.frm.submit();
	<c:choose>
	<c:when test="${isAuth == false}">
		document.frm.action = "<c:url value='/eplatform/gscc/Context/gbictBbsChkPwdMd.do'/>";
		document.frm.submit();		
	</c:when>
	<c:when test="${isAuth == true}">
		document.frm.action = "<c:url value='/eplatform/gscc/BoardControllModify.do'/>";
		document.frm.submit();
	</c:when>
</c:choose>	
}

String.prototype.replaceAll = function(target, replacement) {
    var reg = new RegExp(target, 'g');
    return this.replace(reg, replacement); // 정규식 사용
}

</script>
<spring:message code="bbs119" var="bbs119" />
<c:if test="${isAuthenticated eq true}">
	<c:import url="/gscc/selectCommentList.do" charEncoding="utf-8">
		<c:param name="type" value="head" />
	</c:import>
</c:if>
<form name="frm" method="post" action="">
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
	<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>">
	<input type="hidden" name="nttId" value="<c:out value='${boardVO.nttId}'/>">
	<input type="hidden" name="parnts" value="<c:out value='${boardVO.parnts}'/>">
	<input type="hidden" name="sortOrdr" value="<c:out value='${boardVO.sortOrdr}'/>">
	<input type="hidden" name="replyLc" value="<c:out value='${boardVO.replyLc}'/>">
	<input type="hidden" name="nttSj" value="<c:out value='${boardVO.nttSj}'/>">

	<div class="subcontents">
		<table class="tableview">
			<colgroup>
				<col class="width120">
				<col class="width300">
				<col class="width120">
				<col class="width120">
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td colspan="3">
						<c:out value="${boardVO.nttSj}" />
					</td>
				</tr>
				<tr>
					<th>작성자</th>
					<td>
						<c:out value="${boardVO.frstRegisterNm}" />
					</td>
					<th>작성일</th>
					<td>
						<c:out value="${boardVO.frstRegisterPnttm}" />
					</td>
				</tr>
				<c:if test="${boardVO.currentFileCnt > 0}">
					<tr>
						<td colspan="3">
							<c:import url="/cmm/fms/selectImageFilePhotoView.do" charEncoding="utf-8">
								<c:param name="atchFileId" value="${boardVO.atchFileId}" />
							</c:import> 
						</td>
					</tr>
				</c:if>
				<tr>
					<th>URL 주소</th>
					<td class="pd20" colspan="3">
						<a href='${boardVO.nttCn}'>${boardVO.nttCn}</a>
					</td>
				</tr>
				<c:if test="${boardVO.bbsId == bbs119}">
					<tr>
						<td colspan="4">
							<c:import url="/gscc/selectCommentList.do" charEncoding="utf-8">
								<c:param name="type" value="body" />
							</c:import>
						</td>
					</tr>
				</c:if>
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
