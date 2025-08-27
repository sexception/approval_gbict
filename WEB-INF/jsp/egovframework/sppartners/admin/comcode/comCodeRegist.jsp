<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu10" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공통코드관리 등록</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 save">저장</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
	</div>

	<div class="subcontents">
		<form:form commandName="comCode" name="comCode" method="post" action="">
		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>코드ID<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<select name="clCode" class="selectText width250">
							<c:forEach var="clCode" items="${comClCodeList}">
								<option value="${clCode.codeId}">${clCode.codeIdNm}</option>
							</c:forEach>
						</select>
						<select name="codeId" class="selectText width150">
							<c:forEach var="code" items="${comCodeList}">
								<option value="${code.codeId}">${code.codeIdNm}</option>
							</c:forEach>
						</select>
					</td>
				</tr>
				<tr>
					<th>코드<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="code" title="코드" class="inputText width100p" maxlength="15"/>
						<br><form:errors path="code"/>
					</td>
				</tr>
				<tr>
					<th>코드명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="codeNm" title="코드명" class="inputText width100p" maxlength="60"/>
						<br><form:errors path="codeNm"/>
					</td>
				</tr>
				<tr>
					<th>코드설명</th>
					<td>
						<form:input path="codeDc" title="코드설명" class="inputText width100p" maxlength="200"/>
						<br><form:errors path="codeDc"/>
					</td>
				</tr>
				<tr>
					<th>사용여부</th>
					<td>
						<select name="useAt" class="selectText width150">
							<option value="Y">Yes</option>
							<option value="N">No</option>
						</select>
					</td>
				</tr>
			</tbody>
		</table>
		</form:form>
	</div>

	<div class="bottombtngroup">

	</div> 
</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="comCode" staticJavascript="false" xhtml="true" cdata="false"/>
<script>
(function() {
	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		location.href = '<c:url value="/admin/comcode/ComCodeDetailList.do" />';
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		if (confirm('저장하시겠습니까?')) {
			var $comCode = $('#comCode');
			if (!validateComCode(document.comCode)) {
				return;
			} else {
				$comCode.attr('action', '<c:url value="/admin/comcode/insertComCodeDetail.do" />');
				$comCode.submit();
			}
		}
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />