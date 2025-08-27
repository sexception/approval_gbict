<%
/**
 * @Class Name : EgovMtgPlaceResveDplactCeck.java
 * @Description : EgovMtgPlaceResveDplactCeck jsp
 * @Modification Information
 * @
 * @  수정일                    수정자                수정내용
 * @ ---------     --------    ---------------------------
 * @ 2010.08.02    이      용                최초 생성
 *
 *  @author 이      용
 *  @since 2010.08.02
 *  @version 1.0
 *  @see
 *  
 *  Copyright (C) 2009 by MOPAS  All right reserved.
 */
%>

<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>
<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>회의실 중복 체크</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
	/* ********************************************************
	 * Window Close()  처리
	 ******************************************************** */
	/*설명 : 중복체크 결과값 리턴및 화면 close */
	function fn_egov_dplact_ceck() {
		// 		getDialogArguments();	
		// 		var opener = parent.window.dialogArguments;
		var sDplactCeck = null;
		if (dplactCeckForm.dplactCeck.value == 0) {
			sDplactCeck = "Y";
		} else {
			sDplactCeck = "N";
		}
		var agent = navigator.userAgent.toLowerCase();
		if (agent.indexOf("chrome") != -1) {
			opener.document.getElementById("dplactCeck").value = sDplactCeck;
			window.close();
		}
		else{
			window.returnValue = sDplactCeck;
	  		window.close();
		}
// 		opener.document.getElementById("dplactCeck").value = sDplactCeck;
// 		opener.setChildValue(sDplactCeck);
// 		setReturnValue(sDplactCeck);
	}
</script>
</head>

<body>
<form name="dplactCeckForm" method="post">
	<input type="hidden" name="dplactCeck" value="<c:out value='${dplactCeck}'/>">
</form>
	<div class="popupwrap">
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>회의실 중복 체크
		</h3>
		<div class="space20"></div>
		<table class="tablelist">
			<colgroup>
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>
						<c:if test="${dplactCeck > 0 }">
							회의실 예약이 불가능합니다.<br/>
							회의실 중복 예약입니다.
						</c:if>
						<c:if test="${dplactCeck eq 0 }">
							회의실 예약 가능합니다.
						</c:if>
					</th>
				</tr>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="fn_egov_dplact_ceck(); return false;">닫기</button>
			</div>
		</div>
	</div>
</body>
</html>