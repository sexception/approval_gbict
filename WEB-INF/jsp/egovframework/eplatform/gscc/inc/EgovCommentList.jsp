<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="egovframework.com.cmm.service.EgovProperties"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<%
	/**
	 * @Class Name : EgovCommentList.jsp
	 * @Description : 댓글
	 * @Modification Information
	 * @
	 * @  수정일      수정자            수정내용
	 * @ -------        --------    ---------------------------
	 * @ 2016.06.17  전한석         sw융합센터 댓글
	 *
	 *  @author 공통컴포넌트개발팀 한성곤
	 *  @since 2009.06.29
	 *  @version 1.0
	 *  @see
	 *
	 */
%>

<c:if test="${type == 'head'}">
	<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
	<validator:javascript formName="comment" staticJavascript="false" xhtml="true" cdata="false" />
	<script type="text/javascript">
		function fn_egov_insert_comment() {
			var length = $("#commentCn").val().length;
		if(length > 200){
			alert("200자 이하의 댓글을 입력해주세요\n "+length+"/200");
			$("#commentCn").val($("#commentCn").val().substring(0,190));
			return;
		}
			if (confirm('<spring:message code="common.regist.msg" />')) {
				//document.frm.action = "<c:url value='/cop/cmt${prefix}/insertComment.do'/>";
				document.frm.action = "<c:url value='/eplatform/gscc/insertComment.do'/>";
				document.frm.submit();
			}
		}
		//댓글 삭제
		function fn_egov_delete_comment(commentNo,i) {
			if (confirm('<spring:message code="common.delete.msg" />')) {
				document.frm.modified.value = "true";
				document.frm.commentNo.value = commentNo;
				//document.frm.action = "<c:url value='/cop/cmt${prefix}/deleteComment.do'/>";
				document.frm.action = "<c:url value='/eplatform/gscc/deleteComment.do'/>";
				document.frm.submit();
			}
		}

		function fn_egov_select_commentList(pageNo) {
			document.frm.subPageIndex.value = pageNo;
			document.frm.commentNo.value = '';
			document.frm.action = "<c:url value='/cop/bbs${prefix}/selectBoardArticle.do'/>";
			document.frm.submit();
		}
	</script>

</c:if>

<c:if test="${type == 'body'}">
	<input name="subPageIndex" type="hidden" value="<c:out value='${searchVO.subPageIndex}'/>">
	<input name="commentNo" type="hidden" value="<c:out value='${searchVO.commentNo}'/>">
	<input name="modified" type="hidden" value="false">
	<input name="wrterNm" type="hidden" size="20" value='<c:out value="${searchVO.wrterNm}" />'>
	<input name="confirmPassword" type="hidden">

	<c:if test="${anonymous != 'true'}">
		<input type="hidden" name="commentPassword" value="dummy">
		<!-- validator 처리를 위해 지정 -->
	</c:if>
	<table width="100%" cellpadding="8" class="listTable">
		<tbody>
			<c:forEach var="result" items="${resultList}" varStatus="status">
				<tr>
					<th class="width18p">
						답변<c:if test="${isAuthenticated == true}"> <a href="javascript:fn_egov_delete_comment('<c:out value="${result.commentNo}" />', '<c:out value="${status.index}" />');"><i class="fa fa-times" aria-hidden="true"></i></a></c:if>
					</th>
					<!--<c:out value="${result.frstRegisterPnttm}" /> -->

					<td colspan="3" class="replyview">
						<c:out value="${result.commentCn}" escapeXml="false"/>
					</td>

					<td class="listLeft" style="padding-left: 10px;" nowrap></td>
				</tr>

			</c:forEach>

			<c:if test="${fn:length(resultList) == 0}">
<!-- 				<tr> -->
<!-- 					<td class="listCenter" nowrap colspan="2">댓글이 없습니다.</td> -->
<!-- 				</tr> -->
			</c:if>
		</tbody>
		<c:if test="${isAuthenticated == true}">
		<tr>
			<th>답변</th>
			<td colspan="3" class="replyview">
				<textarea class="width85p height150" name="commentCn" id="commentCn" title="댓글내용입력"><c:out value="${searchVO.commentCn}" /></textarea>
				<button type="button" class="btn01 bgcolor01 fright" onclick="javascript:fn_egov_insert_comment();">답변</button>
		</tr>
		</c:if>
	</table>
	<c:if test="${not empty subMsg}">
		<script>
			alert("<c:out value='${subMsg}'/>");
		</script>
	</c:if>
</c:if>