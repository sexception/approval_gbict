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

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javaScript" language="javascript">
/* ********************************************************
 * 초기화
 ******************************************************** */
jQuery(function() {
});

/* ********************************************************
* 저장처리화면
******************************************************** */
function fncRegist(form) {
	if(confirm("<spring:message code="common.save.msg" />")){
		$('form[name="wrVO"] table').find('tr').not('#clonePerform, #clonePlan').find('[name="wrDetailList.wrdGubun"]').each(function(i) {
			fncRename(this, i);
		});
		$('form[name="wrVO"] table').find('tr').not('#clonePerform, #clonePlan').find('[name="wrDetailList.projectNm"]').each(function(i) {
			fncRename(this, i);
		});
		$('form[name="wrVO"] table').find('tr').not('#clonePerform, #clonePlan').find('[name="wrDetailList.detailCn"]').each(function(i) {
			fncRename(this, i);
		});
		form.action = "/rep/week/regist.do";
		form.submit();
	}
}

/*
 * object의 name 속성을 재정의한다.(배열로 만들기 위함)
 */
function fncRename(obj, i) {
	var names = $(obj).attr('name').split('.');
	var rname = names[0] + '[' + i + '].' + names[1];
	$(obj).attr('name', rname);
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
<form:form commandName="wrVO" name="wrVO" method="post">
	<form:hidden path="searchCondition"/>
	<form:hidden path="searchKeyword"/>
	<form:hidden path="pageIndex"/>
	<form:hidden path="wrId"/>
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
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fncRegist(document.wrVO);">저장</button>
      	</div>
	</div>
	<div class="subcontents">
		<!-- <div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div> -->
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width100">
			</colgroup>
			<tbody>
				<tr>
					<th>등록차수</th>
					<td colspan="2">
						<form:select path="wrYear" cssClass="selectText width200">
							<c:forEach begin="${strYear }" end="${strYear +2 }" var="item">
								<form:option value="${item }" label="${item }년"/>
							</c:forEach>
						</form:select>
						<form:select path="wrMonth" cssClass="selectText width200">
							<c:forEach begin="1" end="12" var="item">
								<c:set var="wrMonth">${item }</c:set>
								<c:if test="${item < 10 }">
									<c:set var="wrMonth">0${item }</c:set>
								</c:if>
								<form:option value="${wrMonth }" label="${wrMonth }월"/>
							</c:forEach>
						</form:select>
						<form:select path="wrWeek" cssClass="selectText width200">
							<c:forEach begin="1" end="6" var="item">
								<form:option value="${item }" label="${item }주차"/>
							</c:forEach>
						</form:select>
					</td>
				</tr>
				<tr>
					<th colspan="3">실적</th>
				</tr>
				<tr id="clonePerform" style="display:none">
					<th>프로젝트명<br/>상세내용</th>
					<td>
						<input type="hidden" name="wrDetailList.wrdGubun" value="PERFORM"/>
						<input type="text" name="wrDetailList.projectNm" title="프로젝트명" maxlength="200" class="inputText width100p"/>
						<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"></textArea>
					</td>
					<td class="alignC"><button type="button" class="btn_search width50 bgcolor14" onclick="fncRemove(this)">삭제</button></td>
				</tr>
				<c:if test="${empty wrVO.wrId }">
					<tr>
						<th>프로젝트명<br/>상세내용</th>
						<td colspan="2">
							<input type="hidden" name="wrDetailList.wrdGubun" value="PERFORM"/>
							<input type="text" name="wrDetailList.projectNm" title="프로젝트명" maxlength="200" class="inputText width100p"/>
							<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"></textArea>
						</td>
					</tr>
				</c:if>
				<c:forEach var="item" items="${wrVO.wrDetailList }">
					<c:if test="${item.wrdGubun eq 'PERFORM' }">
					<tr>
						<th style="vertical-align:top">프로젝트명<br/>상세내용</th>
						<td colspan="2">
							<input type="hidden" name="wrDetailList.wrdGubun" value="PERFORM"/>
							<input type="text" name="wrDetailList.projectNm" value="<c:out value='${item.projectNm }'/>" title="프로젝트명" maxlength="200" class="inputText width100p"/>
							<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"><c:out value="${item.detailCn }"/></textArea>
						</td>
					</tr>
					</c:if>
				</c:forEach>
				<tr>
					<td colspan="3" class="alignC"><button type="button" class="btn_search width50 bgcolor14" onclick="fncAdd(this, 'PERFORM')">추가</button></td>
				</tr>
				<tr>
					<th colspan="3">계획</th>
				</tr>
				<tr id="clonePlan" style="display:none">
					<th style="vertical-align:top">프로젝트명<br/>상세내용</th>
					<td>
						<input type="hidden" name="wrDetailList.wrdGubun" value="PLAN"/>
						<input type="text" name="wrDetailList.projectNm" title="프로젝트명" maxlength="200" class="inputText width100p"/>
						<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"></textArea>
					</td>
					<td class="alignC"><button type="button" class="btn_search width50 bgcolor14" onclick="fncRemove(this)">삭제</button></td>
				</tr>
				<c:if test="${empty wrVO.wrId }">
				<tr>
					<th style="vertical-align:top">프로젝트명<br/>상세내용</th>
					<td colspan="2">
						<input type="hidden" name="wrDetailList.wrdGubun" value="PLAN"/>
						<input type="text" name="wrDetailList.projectNm" title="프로젝트명" maxlength="200" class="inputText width100p"/>
						<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"></textArea>
					</td>
				</tr>
				</c:if>
				<c:forEach var="item" items="${wrVO.wrDetailList }">
					<c:if test="${item.wrdGubun eq 'PLAN' }">
					<tr>
						<th style="vertical-align:top">프로젝트명<br/>상세내용</th>
						<td colspan="2">
							<input type="hidden" name="wrDetailList.wrdGubun" value="PLAN"/>
							<input type="text" name="wrDetailList.projectNm" value="<c:out value='${item.projectNm }'/>" title="프로젝트명" maxlength="200" class="inputText width100p"/>
							<textArea name="wrDetailList.detailCn" title="상세내용" maxlength="1500" class="textArea width100p height100"><c:out value="${item.detailCn }"/></textArea>
						</td>
					</tr>
					</c:if>
				</c:forEach>
				<tr>
					<td colspan="3" class="alignC"><button type="button" class="btn_search width50 bgcolor14" onclick="fncAdd(this, 'PLAN')">추가</button></td>
				</tr>
			</tbody>
		</table>
	</div>

</div>

</form:form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />