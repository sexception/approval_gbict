<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공용자산관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 save">저장</button>
		</div>
	</div>

	<div class="subcontents" style="padding:10px;">
		<div class="space10"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>공용자산수정</h3>

		<form:form commandName="cmnuseAssets" name="cmnuseAssets" method="post" action="<c:url value='/sppartners/cmnuse/assets/updateCmnuseassets.do'/>">
		<input type="hidden" name="cmnuseassetsId" value="${cmnuseAssets.cmnuseassetsId}" >
		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>자산명</th>
					<td>
						<form:input path="assetsNm" title="자산명" class="inputText width100p" />
						<br/><form:errors path="assetsNm"/>
					</td>
				</tr>
				<tr>
					<th>자산코드</th>
					<td>
						<form:input path="assetsCode" title="자산코드" class="inputText width100p" />
						<br/><form:errors path="assetsCode"/>
					</td>
				</tr>
				<tr>
					<th>소유부서</th>
					<td>
						<select class="selectText width150" name="manageDept"></select>
					</td>
				</tr>
			</tbody>
		</table>
		</form:form>
	</div>

	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn save">저장</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="cmnuseAssets" staticJavascript="false" xhtml="true" cdata="false"/>
<script type="text/javascript">
(function() {
	/* 조직 정보 가져오기 */
	$.post("<c:url value='/sppartners/adb/selectOrgnztInfo.do'/>", '', function(data) {
		var orgntList = data.orgntList
		var html = '';
		$.each(orgntList, function(n, orgnt) {
			html += '<option value="' + orgnt.orgnztId + '"';
			if ('${cmnuseAssets.manageDept}' == orgnt.orgnztId) {
				html +=  'selected';
			}
			html += '>';
			html += orgnt.orgnztNm;
			html += '</option>'
		});
		$('[name=manageDept]').html(html);
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		if (!validateCmnuseAssets(document.cmnuseAssets)) {
			return;
		} else {
			document.cmnuseAssets.action = "<c:url value='/sppartners/cmnuse/assets/updateCmnuseassets.do'/>";
			document.cmnuseAssets.submit();
		}
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		location.href = "<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do?searchCondition=1'/>";
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />

<%-- <html lang="ko">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<link href="<c:url value='/css/egovframework/com/com.css'    />" rel="stylesheet" type="text/css">
<link href="<c:url value='/css/egovframework/com/button.css' />" rel="stylesheet" type="text/css">
<title>공용자산관리 수정</title>
<style type="text/css">
	h1 {font-size:12px;}
	caption {visibility:hidden; font-size:0; height:0; margin:0; padding:0; line-height:0;}
</style>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="cmnuseAssets" staticJavascript="false" xhtml="true" cdata="false"/>
<script type="text/javascript">
function fncUpdateCmnuseAssets() {
	if(!validateCmnuseAssets(document.cmnuseAssets)){
		return;
	}else{
		document.cmnuseAssets.submit();
	}
}
</script>
</head>

<body>
<div id="border" style="width:730px">
<table border="0">
<tr>
<td width="700">

<!-- ********** 여기서 부터 본문 내용 *************** -->
<form:form commandName="cmnuseAssets" name="cmnuseAssets" method="post" action="${pageContext.request.contextPath}/sppartners/cmnuse/assets/updateCmnuseassets.do">
	<input type="hidden" name="cmnuseassetsId" value="<c:out value='${cmnuseAssets.cmnuseassetsId}'/>" >
	<table width="100%" cellpadding="8" class="table-search" border="0">
		<tr>
			<td width="40%"class="title_left">
				<h1><img src="<c:url value='/images/egovframework/com/cmm/icon/tit_icon.gif' />" width="16" height="16" hspace="3" style="vertical-align: middle" alt="제목아이콘이미지">&nbsp;공용자산 수정</h1>
			</td>
			<td width="60%">&nbsp;</td>
			<th width="10%" align="right">
				<table border="0" cellspacing="0" cellpadding="0">
					<tr>
						<td align="right">
							<span class="button"><input type="submit" value="<spring:message code="button.save" />"></span>
							<span class="button"><a href="<c:url value='/sppartners/cmnuse/assets/updateCmnuseAssets.do'/>" onclick="fncUpdateCmnuseAssets(); return false;"><spring:message code="button.create" /></a></span>
						</td>
						<td>&nbsp;&nbsp;&nbsp;</td>
						<td align="right"><span class="button"><a href="<c:url value='/sppartners/cmnuse/assets/selectCmnuseAssetsList.do'/>?searchCondition=1"><spring:message code="button.list" /></a></span></td>
					</tr>
				</table>
			</th>
		</tr>
	</table>

	<table width="100%" border="0" cellpadding="0" cellspacing="1" class="table-register" summary="공용자산  등록" >
		<caption>공용자산 등록</caption>
		<tr>
			<th height="23" height="23" class="required_text" scope="row"><label for="assetsNm">자산명</label><img src="/images/egovframework/com/cmm/icon/required.gif" width="15" height="15" alt="필수입력표시"></th>
			<td colspan ="3">
				<form:input path="assetsNm" title="자산명" size="80" />
				<br/><form:errors path="assetsNm"/>
			</td>
		</tr>
		<tr>
			<th width="20%" height="23" class="required_text"  scope="row"><label for="assetsCode">자산코드</label><img src="/images/egovframework/com/cmm/icon/required.gif" width="15" height="15" alt="필수입력표시"></th>
			<td colspan ="3">
				<form:input path="assetsCode" title="자산코드" size="80" />
				<br/><form:errors path="assetsCode"/>
			</td>
		</tr>
		<tr>
			<th width="20%" height="23" class="required_text"  scope="row"><label for="manageDept">소유부서</label><img src="/images/egovframework/com/cmm/icon/required.gif" width="15" height="15" alt="필수입력표시"></th>
			<td colspan ="3">
				<select name="manageDept" title="수용가능인원">
					<option value="" <c:if test="${cmnuseAssets.manageDept == '0'}" > selected </c:if>>부서선택</option>
					<option value="A" <c:if test="${cmnuseAssets.manageDept == 'A'}" > selected </c:if>>A팀</option>
					<option value="B" <c:if test="${cmnuseAssets.manageDept == 'B'}" > selected </c:if>>B팀</option>
					<option value="C" <c:if test="${cmnuseAssets.manageDept == 'C'}" > selected </c:if>>C팀</option>
					<option value="D" <c:if test="${cmnuseAssets.manageDept == 'D'}" > selected </c:if>>D팀</option>
					<option value="E" <c:if test="${cmnuseAssets.manageDept == 'E'}" > selected </c:if>>E팀</option>
				</select>
				<form:errors path="manageDept"/>
			</td>
		</tr>
	</table>
</form:form>
<!-- ********** 여기까지 내용 *************** -->

</td>
</tr>
</table>
</div>
</body>
</html> --%>

