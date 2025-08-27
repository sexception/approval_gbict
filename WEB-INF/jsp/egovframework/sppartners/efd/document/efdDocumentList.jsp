<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>">

<style type="text/css">
/* popover */
.popover { position: absolute; top: 0; left: 0; z-index: 1060; display: none; max-width: 276px; padding: 1px; font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; font-size: 1.4rem; font-weight: 400; line-height: 1.42857143; text-align: left; white-space: normal; background-color: #fff; -webkit-background-clip: padding-box; background-clip: padding-box; border: 1px solid #ccc; border: 1px solid rgba(0,0,0,.2); border-radius: 6px; -webkit-box-shadow: 0 5px 10px rgba(0,0,0,.2); box-shadow: 0 5px 10px rgba(0,0,0,.2) }
.popover.top { margin-top: -10px }
.popover.right { margin-left: 10px }
.popover.bottom { margin-top: 10px }
.popover.left { margin-left: -10px }
.popover-title { padding: 8px 14px; margin: 0; font-size: 1.4rem; font-weight:600; background-color: #f7f7f7; border-bottom: 1px solid #ebebeb; border-radius: 5px 5px 0 0 }
.popover-content { padding: 9px 14px; font-size:1.2rem; height:auto;}
.popover>.arrow, .popover>.arrow:after { position: absolute; display: block; width: 0; height: 0; border-color: transparent; border-style: solid }
.popover>.arrow { border-width: 11px }
.popover>.arrow:after { content: ""; border-width: 10px }
.popover.top>.arrow { bottom: -11px; left: 50%; margin-left: -11px; border-top-color: #999; border-top-color: rgba(0,0,0,.25); border-bottom-width: 0 }
.popover.top>.arrow:after { bottom: 1px; margin-left: -10px; content: " "; border-top-color: #fff; border-bottom-width: 0 }
.popover.right>.arrow { top: 50%; left: -11px; margin-top: -11px; border-right-color: #999; border-right-color: rgba(0,0,0,.25); border-left-width: 0 }
.popover.right>.arrow:after { bottom: -10px; left: 1px; content: " "; border-right-color: #fff; border-left-width: 0 }
.popover.bottom>.arrow { top: -11px; left: 50%; margin-left: -11px; border-top-width: 0; border-bottom-color: #999; border-bottom-color: rgba(0,0,0,.25) }
.popover.bottom>.arrow:after { top: 1px; margin-left: -10px; content: " "; border-top-width: 0; border-bottom-color: #fff }
.popover.left>.arrow { top: 50%; right: -11px; margin-top: -11px; border-right-width: 0; border-left-color: #999; border-left-color: rgba(0,0,0,.25) }
.popover.left>.arrow:after { right: 1px; bottom: -10px; content: " "; border-right-width: 0; border-left-color: #fff }
</style>

<c:set var="SQUOT">'</c:set>

<script type="text/javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo) {
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/efd/document/DocumentList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리
	 ******************************************************** */
	function fncSearch() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/document/DocumentList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리
	 ******************************************************** */
	function fncPageUnit(unit) {
		document.frmList.pageUnit.value = unit;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/document/DocumentList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 첨부파일 다운로드
	 ******************************************************** */
	function fn_egov_downFile(atchFileId, fileSn){
		window.open("<c:url value='/cmm/fms/PortalFileDown.do?atchFileId="+atchFileId+"&fileSn="+fileSn+"'/>");
	}
	/* ********************************************************
	 * 상세화면 처리
	 ******************************************************** */
	function fncDetail(id){
		document.frmList.action = "<c:url value='/efd/document/DocumentView.do'/>";
		document.frmList.cnsulId.value = id;
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 이전 상세화면 처리
	 ******************************************************** */
	function fncPreDetail(id){
		/* document.frmList.action = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		document.frmList.documentId.value = id;
	   	document.frmList.submit(); */
		var pUrl = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		if (id != null) {
			pUrl += '?documentId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 이전 첨부파일 다운로드
	 ******************************************************** */
	function fn_pre_egov_downFile(fileStreCours, streFileNm, orignlFileNm){
		var fileNm = encodeURIComponent(orignlFileNm);
		window.open("<c:url value='/efd/pre/PreApprovalFileDown.do?fileStreCours="+fileStreCours+"&streFileNm="+streFileNm+"&orignlFileNm="+fileNm+"'/>");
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
<form name="frmList" action="<c:url value='/efd/document/DocumentList.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="cnsulId" />
	<input type="hidden" name="formTy" value="${cnsulVO.formTy}"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<c:choose>
			<c:when test="${cnsulVO.formTy eq 'FORM02' }"><h2>출장대장</h2></c:when>
			<c:otherwise><h2>문서대장</h2></c:otherwise>
		</c:choose>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select name="loginVO.orgnztId" class="selectText fl width150" onchange="fncSearch();">
				<%-- <option value="${userVO.uniqId}" <c:if test="${userVO.uniqId eq applcntId}"> selected</c:if>>${userVO.orgnztNm }</option>
				<c:forEach var="item" items="${userVO.adbCtsList}" varStatus="status">
					<option value="${item.ctsEsntlId}" <c:if test="${item.ctsEsntlId eq param.applcntId}"> selected</c:if> >${item.orgnztNm }</option>
				</c:forEach> --%>
				<option value="">전체</option>
				<c:forEach var="item" items="${ctsChildList }">
					<option value="${item.orgnztId }" <c:if test="${item.orgnztId eq cnsulVO.loginVO.orgnztId}"> selected</c:if>>${item.orgnztNm }</option>
				</c:forEach>
			</select>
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
				<option value="3" <c:if test="${cnsulVO.searchCondition eq 3 }"> selected</c:if>>상신일</option>
				<option value="4" <c:if test="${cnsulVO.searchCondition eq 4 }"> selected</c:if>>부서명</option>
				<option value="5" <c:if test="${cnsulVO.searchCondition eq 5 }"> selected</c:if>>문서번호</option>
			</select>
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${cnsulVO.searchKeyword }" onkeydown="fncSearchKey();" />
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
		<table class="table_list" style="table-layout:fixed">
			<colgroup>
				<col class="width50">
				<col class="width220">
				<col class="width130">
				<col class="widthauto">
				<col class="width50">
				<col class="width70">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th style="display: none;"><input type="checkbox" id="allCheck" onclick="fncAllCheck(this);"/></th>
					<th>번호</th>
					<th>문서번호</th>
					<th>문서양식</th>
					<th>제목</th>
					<th>첨부</th>
					<th>작성자</th>
					<th>상신일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${cnsulList }" varStatus="status">
					<c:choose>
						<c:when test="${fn:substring(item.cnsulId, 0, 1) eq 'C'}">
							<tr class="slidelist">
								<td style="display: none;"><input type="checkbox" name="arrCnsulId" value="${item.cnsulId }" docNo="${item.docNo }"/></td>
								<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
								<td class="alignR">${item.docNo }</td>
								<td>${item.docFormVO.formSj }</td>
								<td class="alignL"><a href="#" onclick="fncDetail('${item.cnsulId}')">${item.cnsulSj }</a></td>
								<td>
									<a href="#" data-container="body" data-toggle="popover"	title="첨부" data-placement="bottom" data-html="true"
										data-content='
										<c:forEach var="file" items="${item.fileList }">
											<a href="#" onclick="fn_egov_downFile(&#39;${file.atchFileId }&#39;,&#39;${file.fileSn }&#39;);">${fn:replace(file.orignlFileNm, SQUOT, "&#39;") }</a><br>
										</c:forEach>
										'>
										<i class="fa fa-files-o" aria-hidden="true"></i>
									</a>
								</td>
								<td>${item.loginVO.name }</td>
								<td>
									<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
									<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
								</td>
							</tr>
							<tr class="slidehidden">
					            <td colspan="7">
					            <div class="approvalbox">
									<p><span>문서 :</span>${item.docFormVO.formSj }</p>
					                <p style="overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;"><span>제목 :</span>${item.cnsulSj }</p>
					                <p><span>작성 :</span>${item.loginVO.name }</p>
								</div>
					            <c:forEach var="history" items="${item.historyList }">
					            	<c:if test="${history.SANCTN_TY_NM ne '기안자' and history.SANCTN_TY_NM ne '참조자' }">
										<div class="arrow"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i></div>
										<div class="approvalbox">
											<p>[${history.SANCTN_TY_NM }]${history.USER_NM }&nbsp;</p>
											<p>${history.CONFM_TY_NM } ${history.AGENT_USER_NM }&nbsp;</p>
											<p>
												<c:if test="${not empty history.CONFM_TY_NM }">
													<fmt:parseDate var="dateString" value="${history.SANCTN_DT }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
													<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd HH:mm"/>
												</c:if>&nbsp;
											</p>
										</div>
					            	</c:if>
					            </c:forEach>
								</td>
							</tr>
						</c:when>
						<c:otherwise>
							<tr>
								<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
								<td>${item.docNo }</td>
								<td>${item.docFormVO.formSj }</td>
								<td class="alignL"><a href="#" onclick="fncPreDetail('${item.cnsulId}')">${item.cnsulSj }</a></td>
								<td>
									<a href="#" data-container="body" data-toggle="popover"	title="첨부" data-placement="bottom" data-html="true"
										data-content='
										<c:forEach var="file" items="${item.attachfileList }">
											<c:set var="fileNm" value="${fn:replace(file.fileName, SQUOT, \"\") }"/>
											<a href="#" onclick="fn_pre_egov_downFile(&#39;${file.filePath }&#39;,&#39;${file.fileGUID }&#39;,&#39;${fileNm }&#39;);">${fileNm }</a><br>
										</c:forEach>
										'>
										<i class="fa fa-files-o" aria-hidden="true"></i>
									</a>
								</td>
								<td>${item.loginVO.name }</td>
								<td>
									<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
									<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
								</td>
							</tr>
						</c:otherwise>
					</c:choose>
				</c:forEach>

				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->
				<c:if test="${empty cnsulList}">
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