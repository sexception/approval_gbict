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
<title>부서 수정</title>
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
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>부서수정</h3>
	<div class="space20"></div>
	<form:form commandName="dept" action="<c:url value=''/>" name="dept" method="post">
	<table class="tableview">
		<colgroup>
			<col class="width100">
			<col class="widthauto">
			<col class="width100">
			<col class="widthauto">
		</colgroup>
		<tbody>
		<tr>
			<th>상위 부서<i class="fa fa-check" aria-hidden="true"></i></th>
			<td>
				<form:select path="parentOrgnztId" class="selectText width100p">
					<form:options items="${deptList}" itemValue="orgnztId" itemLabel="orgnztNm"/>
				</form:select>
			</td>
		</tr>
		<tr>
			<th>부서아이디<i class="fa fa-check" aria-hidden="true"></i></th>
			<td>
				<form:input path="orgnztId" class="inputText width100p" readonly="true"/>
			</td>
		</tr>
		<tr>
			<th>부서명<i class="fa fa-check" aria-hidden="true"></i></th>
			<td>
				<form:input path="orgnztNm" maxlength="20" class="inputText width100p"/>
			</td>
		</tr>
		<tr>
			<th>부서설명</th>
			<td>
				<form:input path="orgnztDc" maxlength="100" class="inputText width100p"/>
			</td>
		</tr>
		<tr>
			<th>순번</th>
			<td>
				<form:input path="seq" maxlength="2" class="inputText width100p"/>
			</td>
		</tr>
		</tbody>
	</table>
	</form:form>
	<div class="space20"></div>
	<div class="fr">
		<button type="button" class="btn save">저장</button>
		<button type="button" class="btn cancel">취소</button>
	</div>
</div>

<script type="text/javascript">
$(document).ready(function() {
	/* 저장 버튼 클릭. */
	$('.save').click(function() {
		var parentOrgnztId = $('[name=parentOrgnztId]').val();
		var orgnztId = $('[name=orgnztId]').val();
		if (parentOrgnztId == orgnztId) {
			alert('현재 부서를 상위 부서로 설정할 수 없습니다.');
			return false;
		}

		if (confirm('저장하시겠습니까?')) {
			$.post(ctx + '/sppartners/org/dept/update.do', $('[name=dept]').serialize(), function(data) {
				if (data.success) {
					alert('저장하였습니다.');
					window.close();
					parent.location.href = ctx + '/sppartners/org/main.do';
				} else {
					alert('저장에 실패하였습니다.');
				}
			});
		}
	});

	/* 취소 버튼 클릭. */
	$('.cancel').click(function() {
		window.close();
	});
});
</script>
</body>
</html>