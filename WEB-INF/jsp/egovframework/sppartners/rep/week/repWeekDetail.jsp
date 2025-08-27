<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Calendar" %>
<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>

<%
DecimalFormat df = new DecimalFormat("00");
Calendar currentCalendar = Calendar.getInstance();
//현재 날짜 구하기
String strYear = Integer.toString(currentCalendar.get(Calendar.YEAR));
String strMonth = df.format(currentCalendar.get(Calendar.MONTH) + 1);
String strDay = df.format(currentCalendar.get(Calendar.DATE));
String strDate = strYear + strMonth + strDay;
%>
<c:set var="strYear"><%=strYear%></c:set>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("uniqId", user.getUniqId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<%
 /**
  * @Class Name  : docFormRegist.jsp
  * @Description : docFormRegist 화면
  * @Modification Information
  * @
  * @  수정일       수정자                   수정내용
  * @ -------      --------    ---------------------------
  * @ 2016.07.06  	임종호                  최초 생성
  *
  *  @author 임종호
  *  @since 2016.07.06
  *  @version 1.0
  *  @see
  *
  */
%>

<%pageContext.setAttribute("crlf", "\r\n"); %>
<%pageContext.setAttribute("crlf2", "\n"); %>
<%pageContext.setAttribute("space", "\u0020"); %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 초기화
 ******************************************************** */
jQuery(function() {
});

/* ********************************************************
* 수정 으로 가기
******************************************************** */
function fncModifiView() {
	document.wrVO.action = "<c:url value='/rep/week/registView.do'/>";
	document.wrVO.submit();
}

/* ********************************************************
* 삭제 처리
******************************************************** */
function fncDelete() {
	if( confirm("삭제하시겠습니까?") ) {
		document.wrVO.action = "<c:url value='/rep/week/delete.do'/>";
		document.wrVO.submit();
	}
}

/* ********************************************************
* 목록 으로 가기
******************************************************** */
function fncList(){
	document.wrVO.action = "<c:url value='/rep/week/list.do'/>";
	document.wrVO.submit();
	//location.href = "<c:url value='/efd/DocFormList.do'/>";
}

/* ********************************************************
* 업무추가
******************************************************** */
function fncAdd(obj, gubun) {
	if( gubun == 'PERFORM' ) {
		var clone = $('#clonePerform').clone(true).removeAttr('style').removeAttr('id');
		$(obj).closest('tr').before(clone);
	} else {
		var clone = $('#clonePlan').clone(true).removeAttr('style').removeAttr('id');
		$(obj).closest('tr').before(clone);
	}
}

/* ********************************************************
* 업무삭제
******************************************************** */
function fncRemove(obj, gubun) {
	$(obj).closest('tr').remove();
}
</script>

<!-- 컨텐츠영역 -->
<form name="wrVO" method="post">
	<input type="hidden" name="searchCondition" value="${param.searchCondition }"/>
	<input type="hidden" name="wrYear" value="${param.wrYear }"/>
	<input type="hidden" name="wrMonth" value="${param.wrMonth }"/>
	<input type="hidden" name="wrWeek" value="${param.wrWeek }"/>
	<input type="hidden" name="searchKeyword" value="${param.searchKeyword }"/>
	<input type="hidden" name="pageIndex" value="${param.pageIndex }"/>
	<input type="hidden" name="wrId" value="${param.wrId }"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>주간업무보고</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncList();">목록</button>
      	</div>
      	<div class="fr">
      		<c:if test="${author.indexOf('A') > -1 or uniqId eq result.wrWriterId or author.indexOf('Q') > -1}">
	        	<button type="button" class="btn_search width50 bgcolor13" onClick="fncModifiView();">수정</button>
	        	<button type="button" class="btn_search width50 bgcolor13" onClick="fncDelete();">삭제</button>
      		</c:if>
      	</div>
	</div>
	<div class="subcontents">
		<!-- <div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div> -->
		<table class="tablewrite" style="border-top:none;">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width100">
			</colgroup>
			<tbody>
				<tr>
					<th style="border-top:none;">등록차수</th>
					<td colspan="2" style="border-top:none;padding-left:20px;">
						${result.wrYear }년 ${result.wrMonth }월 ${result.wrWeek }주차
					</td>
				</tr>
				<tr>
					<th colspan="3">실적</th>
				</tr>
				<c:forEach var="item" items="${result.wrDetailList }">
					<c:if test="${item.wrdGubun eq 'PERFORM' }">
					<tr>
						<th style="vertical-align:middle">프로젝트명<br/>상세내용</th>
						<td colspan="2" style="padding-left:20px;">
							<c:out value="${item.projectNm }"/><br/>
							<c:out value="${fn:replace(fn:replace(fn:replace(item.detailCn, crlf, '<br/>'), space, '&nbsp;'), crlf2, '<br/>') }"  escapeXml="false"/>
						</td>
					</tr>
					</c:if>
				</c:forEach>
				<tr>
					<th colspan="3">계획</th>
				</tr>
				<c:forEach var="item" items="${result.wrDetailList }">
					<c:if test="${item.wrdGubun eq 'PLAN' }">
					<tr>
						<th style="vertical-align:middle">프로젝트명<br/>상세내용</th>
						<td colspan="2" style="padding-left:20px;">
							<c:out value="${item.projectNm }"/><br/>
							<c:out value="${fn:replace(fn:replace(fn:replace(item.detailCn, crlf, '<br/>'), space, '&nbsp;'), crlf2, '<br/>') }"  escapeXml="false"/>
						</td>
					</tr>
					</c:if>
				</c:forEach>
			</tbody>
		</table>


	</div>
</div>
</form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />