<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%
 /**
  * @Class Name  : issueList.jsp
  * @Description : issueList 화면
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
  
  HttpServletRequest httpRequest = (HttpServletRequest) request;
	String codeGb = request.getParameter("codeGb");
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
		document.listForm.action = "<c:url value='/issue/IssueList.do'/>";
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
		document.listForm.action = "<c:url value='/issue/IssueRegistView.do' />";
		document.listForm.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fnDetail(id){
		document.listForm.action = "<c:url value='/efd/config/DocFormView.do'/>";
		document.listForm.docFormId.value = id;
	   	document.listForm.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.listForm.pageUnit.value = unit;
		document.listForm.pageIndex.value = 1;
		document.listForm.action = "<c:url value='/issue/IssueList.do'/>";
	   	document.listForm.submit();
	}
	
	/* ********************************************************
	* 발급 추가
	******************************************************** */
	function fncAddIssue(obj) {
		var tbody = jQuery(obj).closest('tbody');
		var tr = tbody.find('tr').first();
		tbody.find('tr').last().prev()
			.after(tr.clone().removeAttr('style'));
		fncOnlyNumber();
	}
	
	/* ********************************************************
	* 발급 삭제
	******************************************************** */
	function fncDelIssue(obj) {
		jQuery(obj).closest('tr').remove();
	}
	
	/* ********************************************************
	* 발급 수정 모드
	******************************************************** */
	function fncModIssue(obj) {
		var tr = jQuery(obj).closest('tr');
		var dom1 = '<input type="text" name="issueNm" value="'+tr.find('td').eq(0).html()+'" size="60" maxlength="60" class="inputText width100"/>';
		var dom2 = '<input type="text" name="issueCnt" value="'+tr.find('td').eq(1).html()+'" size="60" maxlength="60" class="inputText width100 onlyNumber"/>';
		tr.find('td').eq(0).empty().append(dom1);
		tr.find('td').eq(1).empty().append(dom2);
		
		jQuery(obj).attr('style', 'display:none')
			.next().removeAttr('style')
			.next().removeAttr('style');
		
		fncOnlyNumber();
	}
	
	/* ********************************************************
	* 발급 저장
	******************************************************** */
	function fncSaveIssue(obj) {
		var tr = jQuery(obj).closest('tr');
		var issueId = jQuery(obj).closest('td').find('input[name="issueId"]').val();
		var issueNm = tr.find('td').eq(0).find('input').val();
		var issueCnt = tr.find('td').eq(1).find('input').val();
		var codeGb = $('input[name=codeGb]').val();
		tr.find('td').eq(0).empty().html(issueNm);
		tr.find('td').eq(1).empty().html(issueCnt);
		
		var url = ctx + "/issue/IssueRegist.do";
		var param = {
				issueId: issueId
				, issueNm: issueNm
				, issueCnt: issueCnt
				, codeGb : codeGb
		};
		$.post(url, param, function(data) {
			alert('저장되었습니다.');
			jQuery(obj).attr('style', 'display:none')
				.next().attr('style', 'display:none');
			jQuery(obj)
				.prev().removeAttr('style');
		});
	}
	
	/* ********************************************************
	* 발급 저장 취소
	******************************************************** */
	function fncCancelIssue(obj) {
		var tr = jQuery(obj).closest('tr');
		var issueNm = tr.find('td').eq(0).find('input').val();
		var issueCnt = tr.find('td').eq(1).find('input').val();
		tr.find('td').eq(0).empty().html(issueNm);
		tr.find('td').eq(1).empty().html(issueCnt);
		
		jQuery(obj).attr('style', 'display:none')
			.prev().attr('style', 'display:none')
			.prev().removeAttr('style');
	}
	
	function fncOnlyNumber() {
		/* 입력값 체크 */
		$('.onlyNumber').keyup(function() {
			var pattern = /^[0-9]+$/; // 숫자만 입력 가능
			var val = $(this).val();
			var result = '';
			for (var i = 0, n = val.length; i < n; i++) {
				var ch = val.charAt(i);
				if (pattern.test(ch)) {
					result += ch;
				} 
			}
			$(this).val(result);
		});
	}
</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/issue/IssueList.do'/>" method="get">
	<input type="hidden" name="docFormId" />
	<input type="hidden" name="pageUnit" value="${issueVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="<c:out value='${issueVO.pageIndex}'/>">
	<input type="hidden" name="codeGb" value="<%=codeGb %>">
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>증명서발급관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<!-- <button type="button" class="btn_search width50 bgcolor13" onClick="fnRegist();">저장</button> -->
		</div>
	</div>
	<div class="subcontents">
		<%-- <div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${issueVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${issueVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${issueVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${issueVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${issueVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div> --%>
		<table class="table_write">
			<colgroup>
<%-- 				<col class="width70"> --%>
				<col class="widthauto">
				<col class="widthauto">
				<col class="width300">
			</colgroup>
			<thead>
				<tr>
<!-- 					<th>번호</th> -->
					<th>발급명</th>
					<th>발급가능개수</th>
					<th></th>
				</tr>
			</thead>
			<tbody>
				<tr style="display: none;">
					<td class="alignC"><input type="text" name="issueNm" size="60" maxlength="60" class="inputText width100p"/></td>
					<td class="alignC"><input type="text" name="issueCnt" size="60" maxlength="60" class="inputText width100p onlyNumber"/></td>
					<td class="alignC">
						<input type="button" class="btn_search width50 bgcolor13" value="수정" onclick="fncModIssue(this);" style="display: none;">
						<input type="button" class="btn_search width50 bgcolor13" value="저장" onclick="fncSaveIssue(this);">
						<input type="button" class="btn_search width50 bgcolor13" value="삭제" onclick="fncDelIssue(this);">
						<input type="hidden" name="issueId" value=""/>
					</td>
				</tr>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr>
						<td class="alignC">${item.issueNm }</td>
						<td class="alignC">${item.issueCnt }</td>
						<td class="alignC">
							<input type="button" class="btn_search width50 bgcolor13" value="수정" onclick="fncModIssue(this);">
							<input type="button" class="btn_search width50 bgcolor13" value="저장" onclick="fncSaveIssue(this);" style="display: none;">
							<input type="button" class="btn_search width50 bgcolor13" value="취소" onclick="fncCancelIssue(this);" style="display: none;">
							<input type="hidden" name="issueId" value="${item.issueId }"/>
						</td>
					</tr>
				</c:forEach>
				<tr>
					<td colspan="3" class="alignC"><input type="button" class="btn_search width50 bgcolor13" value="추가" onclick="fncAddIssue(this);"></td>
				</tr>
							
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<%-- <c:if test="${empty resultList}">
					<tr> 
						<td class="alignC" colspan="4">
							<spring:message code="common.nodata.msg" />
						</td>
					</tr>
				</c:if> --%>
			</tbody>
		</table>
	</div>
	
	<%-- <div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div> --%>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />