<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
		<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
		<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
		<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
		<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
		<title>Insert title here</title>
		<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
		<script type="text/javascript">
			function fnKnoSttemntRegist(varForm){
				if(confirm("신고하시겠습니까?")){
/* 					varForm.action="<c:url value='/dam/per/EgovComDamSttemntRegist.do'/>";
					varForm.submit();
					opener.location.reload();
					window.close(); */
					var url = "<c:url value='/dam/per/EgovComDamSttemntRegist.do'/>";
					var params = jQuery(varForm).serialize();
					jQuery.post(url, params, function(data) {
						var retVal = "closeY";
						setReturnValue(retVal);
						window.returnValue = retVal;
				  		window.close();		
/* 						window.opener.location.reload(true);
						self.close(); */
					});
				}
			}
		</script>
	</head>
	<body>
		<form name="listForm" method="post">
			<div class="popupwrap">
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>신고
				</h3>
				<div class="space10"></div>
				<table class="table_view">
					<colgroup>
						<col class="widthauto">
					</colgroup>
					<thead>
						<tr>
							<th>의견</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>
								<input type="hidden" name="knoId" value="${knoId}"/>
								<textarea name="knoSttemntCn" class="textArea width100p height300"></textarea>
							</td>
						</tr>
						<tr>
							<td class="alignR"><button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoSttemntRegist(document.listForm)">확인</button></td>
						</tr>
					</tbody>
				</table>
			</div>
		</form>
	</body>
</html>