<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<title>겸직</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript">
var ctx = "${pageContext.request.contextPath}";
</script>
</head>

<body>
<div class="popupwrap">
	<table class="table_view">
		<colgroup>
			<col class="width130">
			<col class="widthauto">
			<col class="width130">
		</colgroup>
		<tbody>

		<form:form commandName="orgCts" action="<c:url value=''/>" name="orgCts" method="post">
		<tr>
			<td colspan="3">
				부서 : 
				<form:select path="orgnztId" class="selectText width100">
					<form:options items="${deptList}" itemValue="orgnztId" itemLabel="orgnztNm"/>
				</form:select>
				직책 : 
				<form:select path="rspofcId" class="selectText width100">
					<form:options items="${rspofcList}" itemValue="code" itemLabel="codeNm"/>
				</form:select>
				<button type="button" class="btn fr createCtsUser">추가</button>
			</td>
		</tr>
		<form:hidden path="esntlId"/>
		</form:form>

		<tr>
			<th>부서</th>
			<th>직책</th>
			<th></th>
		</tr>

		<c:forEach var="cts" items="${ctsList}">
		<tr>
			<td class="alignC"">${cts.orgnztNm}</td>
			<td class="alignC">${cts.rspofcNm}</td>
			<td class="alignC">
				<div>
					<div class="fr">
						<button type="button" class="btn deleteCtsUser" esntlId="${cts.esntlId}" ctsEsntlId="${cts.ctsEsntlId}" orgnztId="${cts.orgnztId}" rspofcId="${cts.rspofcId}">삭제</button>
					</div>
				</div>
			</td>
		</tr>
		</c:forEach>

		<c:if test="${empty ctsList}">
		<tr>
			<td colspan="4" class="alignC">데이터가 없습니다.</td>
		</tr>
		</c:if>

		</tbody>
	</table>
	<div style="margin: 10px">
		<div class="fr">
			<button type="button" class="btn cancelCtsUser">닫기</button>
		</div>
	</div>
</div>

<script>
$(document).ready(function() {
	var orgnztId = '${user.orgnztId}';
	$.each($('select[name=orgnztId] option'), function(i, option) {
		if ($(this).val() == orgnztId) {
			$(this).prop('disabled', true);
		}
	});
});
</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/user.js'/>"></script>
</body>
</html>