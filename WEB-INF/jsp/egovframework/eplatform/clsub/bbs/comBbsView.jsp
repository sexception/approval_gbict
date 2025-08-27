<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<script type="text/javascript">
function fn_egov_delete_clsub() {
	if (confirm('<spring:message code="common.delete.msg" />')) {
		document.frm.action = "<c:url value='/eplatform/clsub/comBbsDelete.do'/>";
		document.frm.submit();
	}
}

function fn_egov_modify_clsub(){
	var bbsId = '${boardVO.bbsId}';
	<c:choose>
		<c:when test="${isAuth == false}">
			document.frm.action = "<c:url value='/eplatform/clsub/Context/GoChkPwdQnAmd.do'/>";
			document.frm.submit();		
		</c:when>
		<c:when test="${isAuth == true}">
			document.frm.action = "<c:url value='/eplatform/clsub/BoardControllModify.do'/>";
			document.frm.submit();
		</c:when>
	</c:choose>	
	
}

function fn_qnaReply(){
	
}

</script>
<spring:message code="bbs071" var="bbs071" />
<c:if test="${isAuth == true}">
	<c:import url="/clsub/selectCommentList.do" charEncoding="utf-8">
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
	<input type="hidden" name="password">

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
						<c:out value="${boardVO.frstRegisterNm}"/>
					</td>
					<th>작성일</th>
					<td>
						<c:out value="${boardVO.frstRegisterPnttm}" />
					</td>
				</tr>
				<c:if test="${not empty boardVO.atchFileId}">
					<tr>
						<th>첨부파일</th>
						<td colspan="3">
							<c:import url="/cmm/fms/selectFileInfs.do" charEncoding="utf-8">
								<c:param name="param_atchFileId" value="${boardVO.atchFileId}" />
							</c:import>
						</td>
					</tr>
				</c:if>
				<tr>
					<td class="pd20" colspan="4">
						<c:out value="${boardVO.nttCn}" escapeXml="false"/>
					</td>
				</tr>
				<c:if test="${boardVO.bbsId eq bbs071}">
					<tr>
						<td colspan="4">
							<!-- 관리자 답변 등록 -->
							<c:import url="/clsub/selectCommentList.do" charEncoding="utf-8">
								<c:param name="type" value="body" />
							</c:import>
						</td>
					</tr>
				</c:if>
			</tbody>
		</table>
		<c:if test="${isAuth == true}">
			<div class="btngroup fleft">
				<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_delete_clsub();">삭제</button>
				<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_modify_clsub();">수정</button>
			</div>
		</c:if>
		<div class="btngroup fright">
			<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=${boardVO.bbsId}&bbsAttrbCode=BBSA03'">목록보기</button>
		</div>
	</div>
</form>
