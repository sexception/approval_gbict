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
<title>회사 정보</title>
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
	<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>법인정보</h3>
	<div class="space20"></div>
	<form name="company" action="" method="post">
	<table class="tableview">
		<colgroup>
			<col class="width100">
			<col class="widthauto">
			<col class="width100">
			<col class="widthauto">
		</colgroup>
		<tbody>
		<tr>
			<th colspan="4">전화번호</th>
		</tr>
		<tr>
			<th>사무국장</th>
			<td>
				<input type="text" name="repNumber" class="inputText width100p" value="${companyList.repNumber}" placeholder="054-000-0000"/>
			</td>
			<th>안내실</th>
			<td>
				<input type="text" name="infNumber" class="inputText width100p" value="${companyList.repNumber}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th>중앙감사실</th>
			<td>
				<input type="text" name="centralAudNumber" class="inputText width100p" value="${companyList.centralAudNumber}" placeholder="054-000-0000"/>
			</td>
			<th>접견실</th>
			<td>
				<input type="text" name="recNumber" class="inputText width100p" value="${companyList.recNumber}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th>다목적실</th>
			<td>
				<input type="text" name="multiNumber" class="inputText width100p" value="${companyList.multiNumber}" placeholder="054-000-0000"/>
			</td>
			<th>작업준비실</th>
			<td>
				<input type="text" name="workNumber" class="inputText width100p" value="${companyList.workNumber}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th>구내식당(풀무원)</th>
			<td>
				<input type="text" name="cantreenNumber" class="inputText width100p" value="${companyList.cantreenNumber}" placeholder="054-000-0000"/>
			</td>
			<th>갤럭시<br>TAB(공용)</th>
			<td>
				<input type="text" name="commonTabNumber" class="inputText width100p" value="${companyList.commonTabNumber}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th>1인창조기업 <br> 비즈니스센터</th>
			<td colspan="3">
				<input type="text" name="businessCenterNumber" class="inputText width100p" value="${companyList.businessCenterNumber}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th colspan="4">팩스번호</th>
		</tr>
		<tr>
			<th>총무팀</th>
			<td>
				<input type="text" name="corporateFax" class="inputText width100p" value="${companyList.corporateFax}" placeholder="054-000-0000"/>
			</td>
			<th>기업협력팀</th>
			<td>
				<input type="text" name="managementFax" class="inputText width100p" value="${companyList.managementFax}" placeholder="054-000-0000"/>
			</td>
		</tr>
		<tr>
			<th>교육전시사업팀</th>
			<td>
				<input type="text" name="softwareFax" class="inputText width100p" value="${companyList.softwareFax }" placeholder="054-000-0000"/>
			</td>
			<th>ICT컴플렉스운영TF팀</th>
			<td>
				<input type="text" name="bioInformationFax" class="inputText width100p" value="${companyList.bioInformationFax}" placeholder="054-000-0000"/>
			</td>
		</tr>
		</tbody>
	</table>
	</form>
	<div class="space20"></div>
	<div class="fr">
		<button type="button" class="btn update">수정</button>
		<button type="button" class="btn cancel">취소</button>
	</div>
</div>

<script type="text/javascript">
$(document).ready(function() {
	/* 저장 버튼 클릭. */
	$('.update').click(function() {
		if (confirm('저장하시겠습니까?')) {
			$.post(ctx + '/sppartners/org/company/list/update.do', $('[name=company]').serialize(), function(data) {
				alert('저장하였습니다.');
				window.close();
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