<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<% pageContext.setAttribute("crlf", "\r\n"); %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>

<!-- 컨텐츠영역 -->
<form id ="vcatnUse" name="vcatnUse" method="post" action="<c:url value='/sppartners/vcatnCreat/updateVcatnUse.do'/>">
<input type="hidden" name="cal_url" id="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<input type="hidden" name="vcatnUseId" value="${vcatnUse.vcatnUseId}"/>
<input type="hidden" name="vcatnBgnde" value="${vcatnUse.vcatnBgnde}"/>
<input type="hidden" name="vcatnEndde" value="${vcatnUse.vcatnEndde}"/>
<input type="hidden" name="vcatnDc" value="${fn:replace(vcatnUse.vcatnDc, crlf, '<br>')}"/>
<input type="hidden" name="esntlId" value="${vcatnUse.esntlId }"/>
<input type="hidden" name="userNm" value="${vcatnUse.userNm}"/>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 등록 관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 cancel">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 confm">승인</button>
			<button type="button" class="btn_search width50 bgcolor13 return">반려</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>휴가등록
		</h3>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>남은휴가일수</th>
					<td>
						<input type="text" value="${useableVcatnDayCnt}" name="useableVcatnDayCnt" readonly="true" class="inputText width200 onlyNumber" />
					</td>
					<th>비상연락처</th>
					<td>
						${vcatnUse.vcatnCttpc}
					</td>
				</tr>
				<tr>
					<th>시작일</th>
					<td>
						<c:set var="bgnde" value="${vcatnUse.vcatnBgnde}"/>
						${fn:substring(bgnde,0,4)}-${fn:substring(bgnde,4,6)}-${fn:substring(bgnde,6,8)}
					</td>
					<th>일수</th>
					<td>
						${vcatnUse.vcatnUseDaycnt}
					</td>
				</tr>
				<tr>
					<th>종료일</th>
					<td>
						<c:set var="endde" value="${vcatnUse.vcatnEndde}"/>
						${fn:substring(endde,0,4)}-${fn:substring(endde,4,6)}-${fn:substring(endde,6,8)}
					</td>
					<th>종별</th>
					<td>
						<c:forEach var="vcatnSeCodeInfo" items="${vcatnSeCode}" varStatus="status">
							<c:if test="${vcatnUse.vcatnSe eq vcatnSeCodeInfo.code}">
								<input type="hidden" name="codeNm" value="${vcatnSeCodeInfo.codeNm}"/>
								${vcatnSeCodeInfo.codeNm}
							</c:if>
						</c:forEach>
					</td>
				</tr>
				<tr  height="150">
					<th>
						사유
					</th>
					<td colspan="3">
						${fn:replace(vcatnUse.vcatnDc, crlf, '<br>')}
					</td>
				</tr>
			</tbody>
		</table>
	</div>
<!-- 	<div class="bottombtngroup"> -->
<!-- 		<div class="fl"> -->
<!-- 			<button type="button" class="btn cancel">목록</button> -->
<!-- 		</div> -->
<!-- 		<div class="fr"> -->
<!-- 			<button type="button" class="btn confm">승인</button> -->
<!-- 			<button type="button" class="btn return">반려</button> -->
<!-- 		</div> -->
<!-- 	</div> -->
</div>
</form>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
	/* 목록 버튼 클릭 */
	jQuery('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>";
	});
	/* 승인 버튼 클릭 */
	jQuery('.confm').click(function() {
		$('[name=vcatnUse]').attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnConfm.do"/>');
		$('[name=vcatnUse]').submit();
	});
	/* 반려 버튼 클릭 */
	jQuery('.return').click(function() {
		$('[name=vcatnUse]').attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnReturn.do"/>');
		$('[name=vcatnUse]').submit();
	});
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />