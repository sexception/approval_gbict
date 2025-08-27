<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javascript">
	function fncChooseDocForm() {
		var frm = jQuery('form[name="frmFormType"]');
		//var docForm = frm.find('select[name="docForm"]').val();
		var docForm = frm.find('input[name="docFormId"]').val();
		if( docForm == "" ) {
			alert("작성할 문서양식을 선택해 주세요.");
		} else {
			frm.submit();
		}
	}
	function fncChangeSel(obj) {
		var selVal = jQuery(obj).val();
		var frm = jQuery('form[name="frmFormType"]');
		frm.find('input[name="docFormId"]').val(selVal);
		
		jQuery(obj).closest('tr').find('select').not(jQuery(obj)).each(function() {
			jQuery(this).val('');
		});
	}
	function fncCancleWrite() {
		location.href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>";
	}
</script>
<!-- 컨텐츠영역 -->
<form name="frmFormType" action="<c:url value='/efd/draft/DraftingRegistView.do'/>" method="get">
	<input type="hidden" name="docFormId" />
	<input type="hidden" name="pageUnit" value="${param.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${param.pageIndex }" />
	<input type="hidden" name="cnsulSttus" value="${param.cnsulSttus }"/>
	<input type="hidden" name="searchCondition" value="${param.searchCondition }" />
	<input type="hidden" name="searchKeyword" value="${param.searchKeyword }" />
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>기안작성</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncCancleWrite();">작성취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncChooseDocForm();">기안작성</button>
		</div>
	</div>
	<div class="subcontents">
		<!-- 작성문서정보 -->
		<div class="space30"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>문서정보
		</h3>
		<table class="table_write">
			<colgroup>
				<col class="width200">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>문서양식</th>
					<td>
						<c:forEach var="item" items="${formTy }">
							<label>
								<%-- <input type="radio" name="RadioGroup1" value="${item.code }" onChange="fncChooseFormTy();" <c:if test="${docFormVO.formTy eq item.code }">checked</c:if>/> --%>
								${item.codeNm }&nbsp;&nbsp;
							</label>
							<select class="selectText width150" onchange="fncChangeSel(this);">
								<option value="">양식 선택</option>
								<c:forEach var="item2" items="${docFormList }">
									<c:if test="${item.code eq item2.formTy }">
										<option value="${item2.docFormId }" <c:if test="${docFormVO.docFormId eq item2.docFormId }">selected</c:if>>${item2.formSj }</option>
									</c:if>
								</c:forEach>
							</select>&nbsp;&nbsp;&nbsp;&nbsp;
						</c:forEach>
					</td>
				</tr>
				<tr>
					<th>부서선택</th>
					<td>
						<span>겸직부서가 있을 시 부서를 선택함</span><br/>
						<select name="applcntId" class="selectText width100">
							<option value="${userVO.uniqId }" <c:if test="${userVO.uniqId eq param.applcntId }"> selected</c:if>>${userVO.orgnztNm }</option>
							<c:forEach var="item" items="${userVO.adbCtsList }">
								<option value="${item.ctsEsntlId }" <c:if test="${item.ctsEsntlId eq param.applcntId }"> selected</c:if>>${item.orgnztNm }</option>
							</c:forEach>
						</select>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
	<!-- 하단메뉴 -->
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncCancleWrite();">작성취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncChooseDocForm();">기안작성</button>
		</div>
	</div>
	<!-- 하단메뉴 -->
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import
	url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
