<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<script type="text/javascript">
function fn_egov_delete_notice() {
	if (confirm('<spring:message code="common.delete.msg" />')) {
		document.frm.action = "<c:url value='/pohangTp/community/comBbsDelete.do'/>";
		document.frm.submit();
	}
}
function fn_egov_update_notice()
{
	document.frm.action = "<c:url value='/pohangTp/community/BoardControllModify.do'/>";
	document.frm.submit();
	<c:choose>
	<c:when test="${isAuth == false}">
		document.frm.action = "<c:url value='/pohangTp/community/Context/gbictBbsChkPwdMd.do'/>";
		document.frm.submit();		
	</c:when>
	<c:when test="${isAuth == true}">
		document.frm.action = "<c:url value='/pohangTp/community/BoardControllModify.do'/>";
		document.frm.submit();
	</c:when>
</c:choose>	
}

String.prototype.replaceAll = function(target, replacement) {
    var reg = new RegExp(target, 'g');
    return this.replace(reg, replacement); // 정규식 사용
}

function fnGoList()
{
	document.frm.action = "<c:url value='/pohangTp/community/BoardControll.do'/>";
	document.frm.submit();
}

</script>
<spring:message code="bbs119" var="bbs119" />
<spring:message code="bbs121" var="bbs121" />
<spring:message code="bbs123" var="bbs123" />
<spring:message code="bbs124" var="bbs124" />
<spring:message code="bbs125" var="bbs125" />

<c:if test="${boardVO.bbsId eq bbs121 ||boardVO.bbsId eq bbs123 ||boardVO.bbsId eq bbs124 ||boardVO.bbsId eq bbs125}">
	<c:import url="/PohangTP/selectCommentList.do" charEncoding="utf-8">
		<c:param name="type" value="head" />
	</c:import>
</c:if>

<form name="frm"  method="post" action="">
<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
<input type="hidden" name="searchCnd" value="<c:out value='${searchVO.searchCnd}'/>" />
<input type="hidden" name="searchWrd" value="<c:out value='${searchVO.searchWrd}'/>" />


<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>" >
<input type="hidden" name="nttId" value="<c:out value='${boardVO.nttId}'/>" >
<input type="hidden" name="parnts" value="<c:out value='${boardVO.parnts}'/>" >
<input type="hidden" name="sortOrdr" value="<c:out value='${boardVO.sortOrdr}'/>" >
<input type="hidden" name="replyLc" value="<c:out value='${boardVO.replyLc}'/>" >
<input type="hidden" name="nttSj" value="<c:out value='${boardVO.nttSj}'/>">
<input type="hidden" name="frstRegisterId" value="<c:out value='${boardVO.frstRegisterId }'/>">

<!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2 id="portalBbsTitle"></h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fr">
        <c:if test="${author.indexOf('A') > -1 || isCreater}">
	    	<button type="button" class="btn_search width50 bgcolor13" onClick="fn_egov_update_notice()">수정</button>
	     	<button type="button" class="btn_search width50 bgcolor13" onClick="fn_egov_delete_notice()">삭제</button>
	    </c:if>
      </div>
      <div class="fl">
        <button type="button" class="btn_search width50 bgcolor13" onClick="fnGoList()">목록</button>
      </div>
    </div>
    <div class="subcontents" style="padding:10px;">
      <table class="table_view">
        <colgroup>
        <col class="width150">
        <col class="width200"> 
        <col class="width150">
        <col class="width200">
        <col class="width150">
        <col class="width200">
        </colgroup>
        <tbody>
          <tr>
            <th>제목</th>
            <td colspan="5"><c:out value="${boardVO.nttSj}"/></td>
          </tr>
          <tr>
            <th>작성자</th>
            <td><c:out value="${boardVO.frstRegisterNm}"/></td>
            <th>작성일</th>
            <td><c:out value="${boardVO.frstRegisterPnttm}"/></td>
            <th>조회수</th>
            <td>${boardVO.inqireCo}</td>
          </tr>
          <!-- 첨부파일 여러개일 경우 tr태그 반복 -->
		  <c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
			<c:param name="param_atchFileId" value="${boardVO.atchFileId}" />
			<c:param name="param_colspan" value="5" />
		  </c:import>
          <tr>
            <td colspan="6">
            	<c:out value="${boardVO.nttCn}" escapeXml="false"/>
            </td>
          </tr>
          <c:if test="${boardVO.bbsId eq bbs121 ||boardVO.bbsId eq bbs123 ||boardVO.bbsId eq bbs124 ||boardVO.bbsId eq bbs125}">
			<tr>
				<td colspan="6">
					<!-- 관리자 답변 등록 -->
					<c:import url="/PohangTP/selectCommentList.do" charEncoding="utf-8">
						<c:param name="type" value="body" />
					</c:import>
				</td>
			</tr>
		</c:if>
        </tbody>
      </table>
    </div>
 <%--    <div class="bottombtngroup">
      <div class="fl">
	  	<c:if test="${author.indexOf('A') > -1 || isCreater}">
	    	<button type="button" class="btn" onClick="fn_egov_update_notice()">수정</button>
	     	<button type="button" class="btn" onClick="fn_egov_delete_notice()">삭제</button>
	    </c:if>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="fnGoList()">목록</button>
      </div>
    </div> --%>
  </div>
  <!-- //컨텐츠영역 -->
 </form>