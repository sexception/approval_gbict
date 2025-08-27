<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>전자결재</title>
<!--[if lt IE 9]>
<script src="//html5shiv.googlecode.com/svn/trunk/html5.js"></script>
<![endif]-->
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css' />">

<script type="text/javascript" src="<c:url value='/js/jquery-2.2.4.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/navAccordion.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/multiFile.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/context.js' /> "></script>

<!-- jquery ui -->
<link rel="stylesheet" type="text/css" href="<c:url value='/js/jquery-ui/jquery-ui.min.css' />">
<script type="text/javascript" src="<c:url value='/js/jquery-ui/jquery-ui.min.js' /> "></script>
<script type="text/javascript" src="<c:url value='/js/bootstrap.min.js' /> "></script>

<script type="text/javascript" src="<c:url value='/js/onlyNumber.js' />"></script>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>">
<script src="<c:url value='/js/egovframework/com/sppartners/efd/approval.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/hwpApi.js'/>"></script>

<style type="text/css">
.ui-widget
{
    font-size: 12px;
}
</style>

<script type="text/javascript">
var ctx = "${pageContext.request.contextPath}";
</script>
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
			jQuery('#TdBasisDoc').children().not('button').remove();
			
			var pUrl = "<c:url value='/efd/draft/SelectBasisDocAndPreList.do'/>";
			var param = frm.serialize();
			jQuery.post(pUrl, param, function(data){
				for( var i = 0; i < data.length; i++ ) {
					var gubun = data[i].cnsulId.substring(0, 1);
					if( gubun == 'C' ) {
						var dom = '<span><a href="#" onclick="fncOpDetail(\'' + data[i].cnsulId + '\')">' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a>&nbsp;&nbsp;</span>';
					} else {
						var dom = '<span><a href="#" onclick="fncPreDetail(\'' + data[i].cnsulId + '\')" >' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a>&nbsp;&nbsp;</span>';
					}
					jQuery('#TdBasisDoc').prepend(dom);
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
</script>
</head>
<body>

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
	<!-- 결재이력 데이터 -->
	<input type="hidden" name="sanctnHist.sanctnHistId" value="${cnsulVO.sanctnHist.sanctnHistId }"/>
	<input type="hidden" name="sanctnHist.confmTy" />
	<input type="hidden" name="sanctnHist.hwpFileId" value="${sanctnHist.HWP_FILE_ID}"/>
	<input type="hidden" name="sanctnHist.hwpFileSn" value="${sanctnHist.HWP_FILE_SN}"/>
	<textarea name="hwpData" style="display: none;"></textarea>
	
<div class="popupwrap">
	<h3 class="subtitle2 fl">
		<i class="fa fa-th-large" aria-hidden="true"></i>${result.cnsulSttusNm }(${result.docFormVO.formSj })
	</h3>
	<div class="popupbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="fncPopApprovalHistory('${result.cnsulId}');">결재이력</button>
		</div>
	</div>
	<div class="space20"></div>
	<div class="write_Area fr" id="write_Area" style="width: calc(100%); height: 630px;">
		<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
		</OBJECT> -->
	</div>
	<!--하단메뉴1-->
	<table class="tablewrite">
		<colgroup>
			<col class="width200">
			<col class="widthauto">
		</colgroup>
		<tbody>
			<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
			<c:if test="${empty result.atchFileId}">
				<tr id="atchFile">
					<th style="border-top: none;">첨부파일</th>
					<td style="border-top: none;"></td>
				</tr>
			</c:if>
			<c:if test="${not empty result.atchFileId}">
			<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
				<c:param name="param_atchFileId" value="${result.atchFileId}" />
			</c:import>
			</c:if>
			<tr>
				<th>근거문서</th>
				<td id="TdBasisDoc">
				</td>
			</tr>
		</tbody>
	</table>
</div>
</form>
<!-- //컨텐츠영역 -->
</body>
</html>