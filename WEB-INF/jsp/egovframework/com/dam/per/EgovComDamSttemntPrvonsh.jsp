<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<!DOCTYPE html>
<html lang="ko">
	<head>
	<meta charset="UTF-8">
	<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
	<title>신고사유</title>
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
	<script type="text/javascript">
	</script>
	</head>
	<body>
		<div class="popupwrap">
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>신고사유
			</h3>
			<div class="space10"></div>
			<table class="table_view">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody>
					<c:forEach var="resultInfo" items="${resultList}" varStatus="status">
						<tr>
							<th>사유</th>
							<td><span style="font-weight: 600;">${resultInfo.userNm}</span> ${resultInfo.frstRegisterPnttm}<br>${resultInfo.knoSttemntCn}</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</body>
</html>