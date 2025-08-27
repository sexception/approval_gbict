<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<base target="_self">
<title>근거문서</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/new/css/style.css'/>">

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<script type="text/javascript">
	var groundsTabs = $("#groundsTabs ul>li");
	
	$(document).ready(function () {
		$("li").click(function () {
			$("li").removeClass();
			$(this).addClass("active");
			//  li 를 클릭한 this 에 active 클래스 추가
		})
	});
</script>

<script type="text/javascript">
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo) {
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리 
	 ******************************************************** */
	function fncSearch() {
		//document.frmList.pageUnit.value = 3;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 선택완료 처리 
	 ******************************************************** */
	function fncSelected() {
		//var retrunCnsulId = jQuery('input[name="cnsulId"]').val();
		var returnBasisDoc = jQuery('input[name="basisDoc"]').val();
		
		var item = new Object();
		//item.retrunCnsulId = retrunCnsulId;				// 품의정보ID
		item.returnBasisDoc = returnBasisDoc;				// 문서번호
		
		var json = JSON.stringify(item);		// Object 객체 Json으로 변환
		// window.open 함수 시
		//window.opener.fncPopBasisDocListCallback(json);
		//self.close();
		
		window.returnValue = json;
		window.close();
	}	
	/* ********************************************************
	 * 문서대장 조회 처리 
	 ******************************************************** */
	function fncDocList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 0;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 기안문서 조회 처리 
	 ******************************************************** */
	function fncDraftingList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 1;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 결재문서 조회 처리 
	 ******************************************************** */
	function fncProceedingList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 2;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 대결/후열문서 조회 처리
	 ******************************************************** */
	function fncAgentList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 3;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 참조문서 조회 처리
	 ******************************************************** */
	function fncCCList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 4;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 전달문서 조회 처리
	 ******************************************************** */
	function fncShareList() {
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.classification.value = 5;
		document.frmList.action = "<c:url value='/popup/popBasisDocList.do'/>";
		document.frmList.submit();
	}
	/* ********************************************************
	 * 체크박스 클릭 처리 
	 ******************************************************** */
	function fncCheckBox(checkbox) {
		var basisDoc = jQuery('input[name="basisDoc"]');
		
		var _chkValue = checkbox.value;

		if (checkbox.checked == true) {
			basisDoc.val(basisDoc.val() + "," + _chkValue);
		} else {
			basisDoc.val(basisDoc.val().replace(_chkValue, ''));
		}
		fncSubStrComma(basisDoc);
	}
	/* ********************************************************
	 * 콤마 처리 
	 ******************************************************** */
	function fncSubStrComma(obj) {
		var _arr = obj.val().split(',');
		var _txt = "";
		for (var i = 0; i < _arr.length; i++) {
			if (_arr[i] != "") {
				_txt += _arr[i];
				_txt += ",";
			}
		}
		obj.val(_txt.substr(0, _txt.length - 1));
	}
	/* jQuery(function() {
		window.dialogWidth = (document.body.scrollWidth + 50) + 'px';
		window.dialogHeight = (document.body.scrollHeight + 20) + 'px';
	}); */

	function fncSearchKey() {
		if (event.keyCode == 13) { fncSearch(); };
	}
</script>

</head>

<body>
	<form name="frmList" action="<c:url value='/popup/popBasisDocList.do'/>" method="get">
		<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
		<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
		<input type="hidden" name="applcntId" value="${cnsulVO.applcntId }" />
		<input type="hidden" name="classification" value="${cnsulVO.classification }" />
		<%-- <input type="hidden" name="cnsulId" value="${cnsulVO.cnsulId }" /> --%>
		<input type="hidden" name="basisDoc" value="${cnsulVO.basisDoc }" />
	<div class="popupwrap" style="width:900px !important; position:fixed; left:10px; ">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>근거문서 선택
		</h3>
		<div class="space20"></div>
		<div class="fl">
			<%-- <select class="selectText width120" name="docFormId">
				<option value="">문서양식 전체</option>
				<c:forEach var="docForm" items="${docFormList }">
					<option value="${docForm.docFormId}" <c:if test="${docForm.docFormId eq cnsulVO.docFormId }"> selected</c:if>>${docForm.formSj }</option>
				</c:forEach>
			</select> --%>
			<select class="selectText width200" name="searchCondition">
				<option value="0" <c:if test="${cnsulVO.searchCondition eq 0 }"> selected</c:if>>전체</option>
				<option value="1" <c:if test="${cnsulVO.searchCondition eq 1 }"> selected</c:if>>제목</option>
				<option value="2" <c:if test="${cnsulVO.searchCondition eq 2 }"> selected</c:if>>작성자</option>
				<option value="3" <c:if test="${cnsulVO.searchCondition eq 3 }"> selected</c:if>>양식명</option>
				<option value="4" <c:if test="${cnsulVO.searchCondition eq 4 }"> selected</c:if>>문서번호</option>
			</select> 
			<input type="text" name="searchKeyword" class="inputText width200" placeholder="검색어 입력" value="${cnsulVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<!-- <button type="button" class="btn" onClick="fncDocList(this);">문서대장</button>
			<button type="button" class="btn" onClick="fncDraftingList(this);">기안함</button> -->
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncSelected();">선택완료</button>
		</div>
		<div class="space10"></div>
					<div class="fl">
				<div class="groundsTabs">
					<ul>
						<li<c:if test="${cnsulVO.classification eq 0 }"> class="active"</c:if>><a href="#" onclick="fncDocList(this)">문서대장</a></li>
						<li<c:if test="${cnsulVO.classification eq 1 }"> class="active"</c:if>><a href="#" onclick="fncDraftingList(this)">기안문서</a></li>
						<li<c:if test="${cnsulVO.classification eq 2 }"> class="active"</c:if>><a href="#" onclick="fncProceedingList(this)">결재문서</a></li>
						<li<c:if test="${cnsulVO.classification eq 3 }"> class="active"</c:if>><a href="#" onclick="fncAgentList(this)">대결/후열문서</a></li>
						<li<c:if test="${cnsulVO.classification eq 4 }"> class="active"</c:if>><a href="#" onclick="fncCCList(this)">참조문서</a></li>
						<li<c:if test="${cnsulVO.classification eq 5 }"> class="active"</c:if>><a href="#" onclick="fncShareList(this)">전달문서</a></li>
					</ul>
				</div>
			</div>
		
			<table class="tablelist" style="table-layout:fixed">

			<colgroup>
				<col class="width50">
				<col class="width100">
				<col class="width130">
				<col class="widthauto">
				<col class="width70">
				<col class="width80">
				<col class="width10">
			</colgroup>
			<thead>
				<tr>
					<th>선택</th>
					<th>문서양식</th>
					<th>문서번호</th>
					<th>제목</th>
					<th>상신일</th>
					<th>작성자</th>
					<th></th>
				</tr>
			</thead>
			<tbody>
			</tbody>
		</table>
		<div style="width:900px !important;height:410px !important; overflow-y:auto;border-bottom:1px solid #eee;">
		<table class="tablelist" style="table-layout:fixed; font-size:12px !important;">

			<colgroup>
				<col class="width50">
				<col class="width100">
				<col class="width130">
				<col class="widthauto">
				<col class="width70">
				<col class="width80">
			</colgroup>
			<thead>
<!-- 				<tr>
					<th>선택</th>
					<th>문서양식</th>
					<th>문서번호</th>
					<th>제목</th>
					<th>상신일</th>
					<th>작성자</th>
				</tr> -->
			</thead>
			
			<tbody>
			
				<c:forEach var="item" items="${cnsulList }">
					<tr>
						<td>
							<input type="checkbox" name="checkbox" value="${item.cnsulId }" onclick="fncCheckBox(this);" <c:if test="${fn:contains(cnsulVO.basisDoc, item.cnsulId)}">checked</c:if>/>
						</td>
						<td>${item.docFormVO.formSj }</td>
						<td>${item.docNo }</td>
						<td class="alignL">${item.cnsulSj }</td>
						<td>
							<fmt:parseDate var="dateString" value="${item.reqstDt }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
						</td>
						<td>${item.loginVO.name }</td>
					</tr>
				</c:forEach>
				
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty cnsulList}">
					<tr> 
						<td colspan="6">
							<spring:message code="common.nodata.msg" />
						</td>
					</tr>   	          				 			   
				</c:if>
				
			</tbody>
			
		</table>
		</div>
		<div class="popupbtngroup" style="height:0px !important; margin-top:10px !important;">
			<div class="pageNum fl" style="margin-top:10px !important;">
				<ul class="pagination pagination-sm">
					<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
				</ul>
			</div>
			<div class="fr">
				<button type="button" class="btn_search width80 bgcolor13" onClick="fncSelected();">선택완료</button>
			</div>
		</div>
	</div>
	</form>
</body>
</html>