<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument_new.css'/>">
<script type="text/javascript" src="<c:url value='/js/hwpApi.js'/>"></script>

<script type="text/javaScript">
	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	var db_param = "";		// 액션이 있는 파라메터 생성 시 필요한 input name
	var hwp_param = "";		// 액션이 있는 파라메터 생성 시 필요한 hwp 필드 명
	var fnctValue = "";		// 액션이 있는 파라메터 생성 시 필요한 선택된 값
	jQuery(function() {
	   	// 한글Api 초기화
	   	//InitHwpApi(document.cnsulVO);
	   	
	  	// 편집 불가 상태로 파일 로드
		var importFormPage = "${importFormPage}";
		if( importFormPage == "" ) {
			fncHwpFileOpenReadOnly("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		} else {
			fncHwpFileOpenReadOnlyForm("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		}
	  	
		// 근거문서 뷰
		fncPopBasisDocListView();
	});
	/* ********************************************************
	 * 파일 로드 콜백 함수 처리
	 ******************************************************** */
	function callBackHwpFileOpen() {
		
	}
	/* ********************************************************
	 * 목록 처리 
	 ******************************************************** */
	function fncList(){
		document.frmList.action = "<c:url value='/efd/draft/DraftingList.do'/>";
		document.frmList.docFormId.value = '';
		document.frmList.submit();
	}
	/* ********************************************************
	 * 상신취소, 회수 처리 
	 ******************************************************** */
	function fncApprovlCancel(gubun){
		if( confirm(gubun + " 하시겠습니까?\n " + gubun + "된 문서는 임시저장문서로 이동됩니다.") ) {
			var params = jQuery('form[name="frmDraftingCancel"]').serialize();
			jQuery.post("<c:url value='/efd/draft/DraftingCancel.do'/>", params, function(data) {
				if( data != '' ) {
					location.href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=01'/>";
				}
			});
		}
	}
	/* ********************************************************
	* 결재이력 모달 팝업창
	******************************************************** */
	function fncPopApprovalHistory(cnsulId) {
		var pUrl = "<c:url value='/popup/popApprovalHistory.do'/>";
		pUrl += "?cnsulId=" + cnsulId;
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=700,height=380, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 근거문서 뷰 함수 
	 ******************************************************** */
	 function fncPopBasisDocListView() {
		var frm = jQuery('form[name="cnsulVO"]');
		var basisDoc = frm.find('input[name="basisDoc"]').val();
		if( basisDoc != '' ) {
			jQuery('#TdBasisDoc').empty();
			
			var pUrl = "<c:url value='/efd/draft/SelectBasisDocAndPreList.do'/>";
			var param = frm.serialize();
			jQuery.post(pUrl, param, function(data){
				for( var i = 0; i < data.length; i++ ) {
					var gubun = data[i].cnsulId.substring(0, 1);
					if( gubun == 'C' ) {
						var dom = '<tr><td><a href="#" onclick="fncOpDetail(\'' + data[i].cnsulId + '\')">' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a></td></tr>';
					} else {
						var dom = '<tr><td><a href="#" onclick="fncPreDetail(\'' + data[i].cnsulId + '\')" >' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a></td></tr>';
					}
					jQuery('#TdBasisDoc').append(dom);
				}
			});
		}
	}
	 /* ********************************************************
	 * 근거문서 이전데이터 뷰 처리(팝업) 
	 ******************************************************** */
	function fncPreDetail(id){
		var pUrl = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		if (id != null) {
			pUrl += '?documentId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 근거문서 OP 뷰 처리(팝업) 
	 ******************************************************** */
	function fncOpDetail(id){
		var pUrl = "<c:url value='/popup/popDocumentView.do'/>";
		if (id != null) {
			pUrl += '?cnsulId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=1000,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 재상신 처리 
	 ******************************************************** */
	function fncReApprovl(){
		if( confirm("재상신 하시겠습니까?") ) {
			var params = jQuery('form[name="frmDraftingCancel"]').serialize();
			jQuery.post("<c:url value='/efd/draft/DraftingCancel.do'/>", params, function(data) {
				if( data != '' ) {
					var pUrl = "<c:url value='/efd/draft/DraftingModifyView.do'/>";
					pUrl += '?' + params;
					location.href=pUrl;
				}
			});
		}
	}
	/* ********************************************************
	 * 문서 삭제 함수 
	 ******************************************************** */
	function fncTmpDeleteCnsul() {
		if( confirm("삭제 하시겠습니까?") ) {
			var params = jQuery('form[name="frmDraftingCancel"]').serialize();
			jQuery.post("<c:url value='/efd/DeleteCnsul.do'/>", params, function(data) {
				if( data != '' ) {
					alert('삭제되었습니다.');
					location.href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>";
				}
			});
		}
	}
</script>

<form name="frmDraftingCancel" action="<c:url value='/efd/draft/DraftingCancel.do'/>" method="post">
	<input type="hidden" name="cnsulId" value="${result.cnsulId }"/>
	<input type="hidden" name="cnsulSttus" value="01"/>
	<input type="hidden" name="docFormId" value="${result.docFormId }"/>
</form>
<form name="frmList" action="<c:url value='/efd/draft/DraftingList.do'/>" method="get">
	<!-- 목록 파라메터 -->
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="searchCondition" value="${cnsulVO.searchCondition }" />
	<input type="hidden" name="searchKeyword" value="${cnsulVO.searchKeyword }" />
	<input type="hidden" name="docFormId" value="${cnsulVO.docFormId }"/>
	<input type="hidden" name="cnsulSttus" value="${cnsulVO.cnsulSttus }"/>
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
</form>
<!-- 컨텐츠영역 -->
<form name="cnsulVO" method="post" enctype="multipart/form-data">
	<input type="hidden" name="basisDoc" value="${result.basisDoc }"/>
	<input type="hidden" name="cnsulSj" />
	<input type="hidden" name="cnsulId" value="${result.cnsulId }"/>
	<input type="hidden" name="sanctnId" value="${result.sanctnId }"/>
	<input type="hidden" name="applcntId" value="${result.applcntId }"/>
	<input type="hidden" name="docFormId" value="${result.docFormId }"/>
	<input type="hidden" name="knwldgCnrsAt" value="${result.knwldgCnrsAt }"/>
	<input type="hidden" name="sanctnHist.histOrdr" value="1"/>	<!-- 최초등록 시 1, 재기안 시 1씩 증가 -->
	<textarea name="sanctnHist.returnResn" style="display: none;"></textarea>
	<input type="hidden" name="cnsulSttus" />
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
	<!-- 변경 여부 (버전관리용) -->
	<input type="hidden" name="hwpFileName" value="${sanctnHist.ORIGNL_FILE_NM}"/>
	<!-- 결재이력 데이터 -->
	<input type="hidden" name="sanctnHist.sanctnHistId" value="${cnsulVO.sanctnHist.sanctnHistId }"/>
	<input type="hidden" name="sanctnHist.confmTy" />
	<input type="hidden" name="sanctnHist.hwpFileId" value="${sanctnHist.HWP_FILE_ID}"/>
	<input type="hidden" name="sanctnHist.hwpFileSn" value="${sanctnHist.HWP_FILE_SN}"/>
	<textarea name="hwpData" style="display: none;"></textarea>
	<!-- 결재이력 상세 데이터 -->
	<c:forEach var="hist" items="${sanctnHist }">
		<c:forEach var="item" items="${docFormParamVO }">
			<c:if test="${hist.key eq item.dbParam }">
				<input type="hidden" name="${hist.key}" value="${hist.value}" />
			</c:if>
		</c:forEach>
	</c:forEach>
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>${result.cnsulSttusNm }(${result.docFormVO.formSj })</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncList();">목록</button>
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncPopApprovalHistory('${result.cnsulId}');">결재이력</button>
		</div>
		<div class="fr">
			<c:choose>
				<c:when test="${empty userVO.adbCtsList }">
					<c:if test="${isApprovalCancel eq 0 }">
						<button type="button" class="btn_search width80 bgcolor13" onClick="fncApprovlCancel('상신보류');">상신보류</button>
					</c:if>
				</c:when>
				<c:otherwise>
					<c:forEach var="item" items="${userVO.adbCtsList }">
						<c:if test="${isApprovalCancel eq 0 and (item.ctsEsntlId eq result.applcntId or userVO.uniqId eq result.applcntId) }">
							<button type="button" class="btn_search width80 bgcolor13" onClick="fncApprovlCancel('상신보류');">상신보류</button>
						</c:if>
					</c:forEach>
				</c:otherwise>
			</c:choose>
			<c:if test="${result.cnsulSttus eq 02 and isApprovalCancel ne 0  }">
				<button type="button" class="btn_search width50 bgcolor13" onClick="fncApprovlCancel('회수');">회수</button>
			</c:if>
			<c:if test="${result.cnsulSttus eq 03 }">
				<button type="button" class="btn_search width70 bgcolor13" onClick="fncReApprovl();">재상신</button>
				<button type="button" class="btn_search width50 bgcolor13" onClick="fncTmpDeleteCnsul();">삭제</button>
			</c:if>
		</div>
	</div>
	<div class="subcontents">
		<!-- 작성문서정보 -->
		<div class="write_Area fr" id="write_Area">
			<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
			</OBJECT> -->
		</div>
		<!-- 작성문서정보 -->
		<!-- 우측 메뉴 -->
		<div class="sidegroup">
			<div class="fileview" >
				<div class="boxtitle" style="border-top:none;">
					<h3>첨부파일</h3>
				</div>
				<div class="fileview_list">
					<table class="tablewrite line_border">
						<colgroup>
							<col class="widthauto">
						</colgroup>
						<tbody>
							<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
							<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
								<c:param name="param_atchFileId" value="${result.atchFileId}" />
								<c:param name="param_noTitle" value="Y" />
							</c:import>
						</tbody>
					</table>
				</div>
			</div>
			<div class="selectdocument">
			<div class="boxtitle" >
				<h3>근거문서</h3>
			</div>
				<div class="selectdocument_list">
				<table class="tablewrite" style="border-top:none; border-bottom:none; ">
					<colgroup>
						<col class="widthauto">
					</colgroup>
					<tbody id="TdBasisDoc">
					</tbody>
				</table>
				</div>
			</div>
			<!-- 결재이력 -->
			<div class="signlist">
				<div class="boxtitle" style="border-top:1px solid #ccc;">
					<h3>결재이력</h3>
				</div>
				<table class="tablelist" >
					<colgroup>
						<col width="52px">
						<col width="70px">
						<col width="100px">
						<col>
					</colgroup>
					<thead>
						<tr>
							<th style="border-top:none;border-bottom:1px solid #ccc;">구분</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;">성명</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;" class="alignC">상태</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;">결재일</th>
						</tr>
					</thead>
				</table>
				<div class="signlistgroup">
					<table class="tablelist" >
						<colgroup>
							<col width="52px">
							<col width="70px">
							<col width="100px">
							<col>
						</colgroup>
						<tbody>
							<c:forEach var="history" items="${result.historyList }">
								<tr>
									<td>${history.SANCTN_TY_NM }</td>
									<td>${history.USER_NM }</td>
<%-- 									/${history.ORGNZT_NM } --%>
									<td>
										${history.CONFM_TY_NM }
										<c:if test="${history.CONFM_TY_NM eq '대결' or history.CONFM_TY_NM eq '후열' }">
											${history.AGENT_USER_NM }
										</c:if>
									</td>
									<td>
										<c:if test="${not empty history.CONFM_TY_NM }">
											<fmt:parseDate var="dateString" value="${history.SANCTN_DT }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
											<fmt:formatDate value="${dateString }" pattern="yy.MM.dd"/>
										</c:if>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<!-- 우측 메뉴 -->
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->
  
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
  