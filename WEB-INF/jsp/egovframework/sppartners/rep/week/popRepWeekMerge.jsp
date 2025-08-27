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
		fncHwpFileOpen("${docFormVO.atchFileId}");
	});
function callBackHwpFileOpen() {
	vHwpCtrl.PutFieldText('부서', "${result[0].loginVO.orgnztNm}");
	vHwpCtrl.PutFieldText('년도', "${result[0].wrYear}");
	vHwpCtrl.PutFieldText('월', "${result[0].wrMonth}");
	vHwpCtrl.PutFieldText('주차', "${result[0].wrWeek}");
	vHwpCtrl.MoveToField('보고', false, false, false);
	$('.data').each(function(i) {
		var name = $(this).find('[name="name"]').val();
		var perform = "";
		var plan = "";
		$(this).find('.performData').each(function() {
			perform += "◆ " + $(this).find('[name="projectNm"]').val() + "\r\n";
			perform += $(this).find('[name="detailCn"]').val().replace(/\n/g, '\r\n') + "\r\n";
		});
		$(this).find('.planData').each(function() {
			plan += "◆ " + $(this).find('[name="projectNm"]').val() + "\r\n";
			plan += $(this).find('[name="detailCn"]').val().replace(/\n/g, '\r\n') + "\r\n";
		});
		if( i == 0 ) {
			TableColumnContents(new Array(name, perform, plan));
		} else {
			TableAppendRowContents('보고', new Array(name, perform, plan));
		}
	});
	vHwpCtrl.EditMode = 1;
}	
</script>
</head>
<body>

<!-- 컨텐츠영역 -->
<form name="cnsulVO" method="post" enctype="multipart/form-data">
	<textarea name="hwpData" style="display: none;"></textarea>
	
<div class="popupwrap">
	<div class="write_Area fr" id="write_Area" style="width: calc(100%); height: 750px;">
		<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
		</OBJECT> -->
	</div>
</div>
</form>
<c:forEach var="item" items="${result }">
	<div class="data" style="display:none;">
		<input type="text" name="name" value="${item.loginVO.name }"/>
		<c:forEach var="detail" items="${item.wrDetailList }">
			<c:choose>
				<c:when test="${detail.wrdGubun eq 'PERFORM' }">
					<div class="performData">
						<input type="text" name="projectNm" value="${detail.projectNm }"/>
						<textarea name="detailCn" >${detail.detailCn }</textarea>
					</div>
				</c:when>
				<c:otherwise>
					<div class="planData">
						<input type="text" name="projectNm" value="${detail.projectNm }"/>
						<textarea name="detailCn" >${detail.detailCn }</textarea>
					</div>
				</c:otherwise>
			</c:choose>
		</c:forEach>
	</div>
</c:forEach>

<!-- //컨텐츠영역 -->
</body>
</html>