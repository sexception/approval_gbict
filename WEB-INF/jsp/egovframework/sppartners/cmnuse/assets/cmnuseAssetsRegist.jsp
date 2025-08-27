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
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>공용자산등록</h3>

		<form:form commandName="cmnuseAssets" name="cmnuseAssets" method="post" action="">
		<table class="table_view">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>자산명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="assetsNm" title="자산명" class="inputText width300" maxlength="20"/>
						<br><form:errors path="assetsNm"/>
					</td>
				</tr>
				<tr>
					<th>자산코드<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="assetsCode" title="자산코드" class="inputText width300" maxlength="20"/>
						<br/><form:errors path="assetsCode"/>
					</td>
				</tr>
				<tr>
					<th>소유부서</th>
					<td>
						<select class="selectText width200" name="manageDept"></select>
						<form:errors path="manageDept"/>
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
function fncInsertCmnuseAssets() {
}

(function() {
	/* 조직 정보 가져오기 */
	$.post("<c:url value='/sppartners/adb/selectOrgnztInfo.do'/>", '', function(data) {
		var orgntList = data.orgntList
		var html = '';
		$.each(orgntList, function(n, orgnt) {
			html += '<option value="' + orgnt.orgnztId + '">';
			html += orgnt.orgnztNm;
			html += '</option>'
		});
		$('[name=manageDept]').html(html);
	});

	/* 등록 버튼 클릭 */
	$('.save').click(function() {
		if (!validateCmnuseAssets(document.cmnuseAssets)) {
			return;
		} else {
			document.cmnuseAssets.action = "<c:url value='/sppartners/cmnuse/assets/insertCmnuseAssets.do'/>";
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

