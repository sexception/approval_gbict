<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo){
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/efd/receive/BtresultList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리 
	 ******************************************************** */
	function fncSearch(){
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/receive/BtresultList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fncDetail(cnsulId, sanctnerId){
		var frm = jQuery('form[name="frmList"]');
		frm.attr('action', "<c:url value='/efd/receive/BtresultView.do'/>");
		frm.find('input[name="cnsulId"]').val(cnsulId);
		frm.find('input[name="sanctnHist.sanctnerId"]').val(sanctnerId);
		frm.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.frmList.pageUnit.value = unit;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/receive/BtresultList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 파일선택 다운로드
	 ******************************************************** */
	function fncSelDown(obj) {
		if( jQuery(obj).html() == '다운로드선택' ) {
			jQuery(obj).html('다운로드');
			jQuery('.slidelist').each(function(i) {
				var td0 = jQuery(this).find('td:eq(0)');
				var td1 = jQuery(this).find('td:eq(1)');
				td0.css('display', '');
				td1.css('display', 'none');
			});
			jQuery('.table_list thead th:eq(0)').css('display', '');
			jQuery('.table_list thead th:eq(1)').css('display', 'none');

		} else {
			var cnt = jQuery('input[name="arrCnsulId"]:checked').length;
			if (cnt <= 20) {
				if( cnt > 0) {
					var pUrl = "<c:url value='/efd/ApprovalFileDown.do'/>";
					var params = jQuery('form[name="frmList"]').serialize();
					pUrl += '?' + params;
					window.open(pUrl);
				}
			} else {
				alert("현재체크된 파일 갯수 : " + cnt + "개 입니다. 20개만 가능합니다.");
			}

			jQuery(obj).html('다운로드선택');
			jQuery('.slidelist').each(function(i) {
				var td0 = jQuery(this).find('td:eq(0)');
				var td1 = jQuery(this).find('td:eq(1)');
				td0.css('display', 'none')
					.find('input').prop('checked', false);
				td1.css('display', '');
			});
			jQuery('.table_list thead th:eq(0)').css('display', 'none')
												.find('input').prop('checked', false);
			jQuery('.table_list thead th:eq(1)').css('display', '');
		}
	}

	function fncAllCheck(obj) {
		if( $(obj).is(":checked") ) {
			$("input[name=arrCnsulId]").each(function() {
				$(this).prop("checked", true);
			});
		} else {
			$("input[name=arrCnsulId]").each(function() {
				$(this).prop("checked", false);
			});
		}
	}
</script>

<!-- 컨텐츠영역 -->
<form name="frmList" action="<c:url value='/efd/receive/BtresultList.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="cnsulId" />
	<input type="hidden" name="sanctnHist.sanctnerId" />
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>출장복명서</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<!-- <div class="fl">
			<button type="button" class="btn" onClick="fncRegist();">등록</button>
		</div> -->
		<div class="fl">
			<select class="selectText fl width150" name="docFormId">
				<option value="">문서양식 전체</option>
				<c:forEach var="docForm" items="${docFormList }">
					<option value="${docForm.docFormId}" <c:if test="${docForm.docFormId eq cnsulVO.docFormId }"> selected</c:if>>${docForm.formSj }</option>
				</c:forEach>
			</select>
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${cnsulVO.searchCondition eq 0 }"> selected</c:if>>전체</option>
				<option value="1" <c:if test="${cnsulVO.searchCondition eq 1 }"> selected</c:if>>제목</option>
				<option value="2" <c:if test="${cnsulVO.searchCondition eq 2 }"> selected</c:if>>작성자</option>
			</select> 
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${cnsulVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width120 bgcolor13" onclick="fncSelDown(this);">다운로드선택</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${cnsulVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${cnsulVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${cnsulVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${cnsulVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${cnsulVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50">
				<col class="width180">
				<col class="width130">
				<col class="widthauto">
				<col class="width120">
				<col class="width70">
				<col class="width150">
			</colgroup>
			<thead>
				<tr>
					<th style="display: none;"><input type="checkbox" id="allCheck" onclick="fncAllCheck(this);"/></th>
					<th>번호</th>
					<th>문서번호</th>
					<th>문서양식</th>
					<th>제목</th>
					<th>상신일</th>
					<th>작성자</th>
					<th>부서</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${waitingList }" varStatus="status">
					<tr class="slidelist">
						<td style="display: none;"><input type="checkbox" name="arrCnsulId" value="${item.cnsulId }" docNo="${item.docNo }"/></td>
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td>${item.docNo }</td>
						<td>${item.docFormVO.formSj }</td>
						<td class="alignL"><a href="#" onclick="fncDetail('${item.cnsulId }', '${item.sanctnHist.sanctnerId}')">${item.cnsulSj }</a></td>
						<td>
							<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
						</td>
						<td>${item.loginVO.name }</td>
						<td>${item.loginVO.orgnztNm }</td>
					</tr>
				</c:forEach>
				
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty waitingList}">
					<tr> 
						<td colspan="7">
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