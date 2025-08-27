<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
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
  * @Class Name  : docFormList.jsp
  * @Description : docFormList 화면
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

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javaScript">
/* ********************************************************
 * 초기화
 ******************************************************** */
function fnInit(){
}
/* ********************************************************
 * 페이징 처리 함수
 ******************************************************** */
function linkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/rep/week/list.do'/>";
   	document.listForm.submit();
}
/* ********************************************************
 * 조회 처리
 ******************************************************** */
function fncSearch(){
	document.listForm.pageIndex.value = 1;
   	document.listForm.submit();
}
/* ********************************************************
 * 등록 처리 함수
 ******************************************************** */
function fnRegist(){
	document.listForm.action = "<c:url value='/rep/week/registView.do' />";
	document.listForm.submit();
}
/* ********************************************************
 * 상세화면 처리
 ******************************************************** */
function fnDetail(id){
	document.listForm.action = "<c:url value='/rep/week/detail.do'/>";
	document.listForm.wrId.value = id;
   	document.listForm.submit();
}
/* ********************************************************
 * 개시물 건수 처리
 ******************************************************** */
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/rep/week/list.do'/>";
   	document.listForm.submit();
}

/* ********************************************************
 * 취합 처리
 ******************************************************** */
function fncSelMerge(obj) {
	if( jQuery(obj).html() == '취합선택' ) {
		jQuery(obj).html('취합');
		jQuery('.slidelist').each(function(i) {
			var td0 = jQuery(this).find('td:eq(0)');
			var td1 = jQuery(this).find('td:eq(1)');
			td0.css('display', '');
			td1.css('display', 'none');
		});
		jQuery('.tablelist thead th:eq(0)').css('display', '');
		jQuery('.tablelist thead th:eq(1)').css('display', 'none');

	} else {
		var pUrl = "<c:url value='/rep/week/merge.do'/>";
		var params = jQuery('form[name="listForm"]').serialize();
		pUrl += '?' + params;
		var option =  'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:1200px; dialogHeight:800px; resizable:no; status:no';
		window.showModalDialog(pUrl, '', option);

		jQuery(obj).html('취합선택');
		jQuery('.slidelist').each(function(i) {
			var td0 = jQuery(this).find('td:eq(0)');
			var td1 = jQuery(this).find('td:eq(1)');
			td0.css('display', 'none')
				.find('input').prop('checked', false);
			td1.css('display', '');
		});
		jQuery('.tablelist thead th:eq(0)').css('display', 'none')
											.find('input').prop('checked', false);
		jQuery('.tablelist thead th:eq(1)').css('display', '');
	}
}

/* ********************************************************
 * 모든체크 처리
 ******************************************************** */
function fncAllCheck(obj) {
	if( $(obj).is(":checked") ) {
		$("input[name=arrWrId]").each(function() {
			$(this).prop("checked", true);
		});
	} else {
		$("input[name=arrWrId]").each(function() {
			$(this).prop("checked", false);
		});
	}
}
</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/rep/week/list.do'/>" method="post">
	<input type="hidden" name="wrId" />
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>주간업무보고</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="wrYear">
				<option value="">등록년도</option>
				<c:forEach begin="${strYear -2 }" end="${strYear +2 }" var="item">
					<option value="${item }" <c:if test="${item eq searchVO.wrYear }">selected</c:if>>${item }년</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="wrMonth">
				<option value="">등록월</option>
				<c:forEach begin="1" end="12" var="item">
					<c:set var="wrMonth">${item }</c:set>
					<c:if test="${item < 10 }">
						<c:set var="wrMonth">0${item }</c:set>
					</c:if>
					<option value="${wrMonth }" <c:if test="${wrMonth eq searchVO.wrMonth }">selected</c:if>>${wrMonth }월</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="wrWeek">
				<option value="">등록주차</option>
				<c:forEach begin="1" end="6" var="item">
					<option value="${item }" <c:if test="${item eq searchVO.wrWeek }">selected</c:if>>${item }주차</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="searchCondition">
				<option value='0' <c:if test="${searchVO.searchCondition == '0'}">selected="selected"</c:if>>등록자</option>
			</select>
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${searchVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnRegist();">등록</button>
			<c:if test="${author.indexOf('A') > -1 or author.indexOf('Q') > -1}">
				<button type="button" class="btn_search width80 bgcolor13" onClick="fncSelMerge(this);">취합선택</button>
			</c:if>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${searchVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${searchVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${searchVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${searchVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${searchVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width100">
				<col class="widthauto">
				<col class="width150">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th style="display: none;"><input type="checkbox" id="allCheck" onclick="fncAllCheck(this);"/></th>
					<th>번호</th>
					<th>등록차수</th>
					<th>작성자</th>
					<th>상신일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr class="slidelist">
						<td style="display: none;"><input type="checkbox" name="arrWrId" value="${item.wrId }"/></td>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td><a href="#" onclick="fnDetail('${item.wrId}');">${item.wrYear }년  ${item.wrMonth }월  ${item.wrWeek }주차</a></td>
						<td>${item.loginVO.name}, ${item.loginVO.orgnztNm}</td>
						<td>
							<fmt:parseDate var="dateString" value="${item.wrRegDate }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
						</td>
					</tr>
				</c:forEach>

				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->
				<c:if test="${empty resultList}">
					<tr>
						<td class="alignC" colspan="3">
							<spring:message code="common.nodata.msg" />
						</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />