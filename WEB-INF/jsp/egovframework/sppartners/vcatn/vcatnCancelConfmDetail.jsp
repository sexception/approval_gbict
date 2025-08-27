<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="vcatnUse" staticJavascript="false" xhtml="true" cdata="false"/>

<!-- 컨텐츠영역 -->
<form name="vcatnCancel" method="post" action="">
	<input type="hidden" name="vcatnUseId" id="vcatnUseId" value="${result.vcatnUseId }" />
	<input type="hidden" name="cancelId" id="cancelId" value="${result.cancelId }" />
	<input type="hidden" name="cancelSttus" id="cancelSttus" value="04"/>
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 취소 관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 cancel">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 approval">승인</button>
			<button type="button" class="btn_search width50 bgcolor13 reject">반려</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>휴가취소
		</h3>
<!-- 		<div style="text-align: left; font-size: 13px; font-weight: bold;"> -->
<!-- 			<span>※휴가 잔여 일수는 회계연도 기준(매년 01.01)으로 작성된 것으로 실제 입사일 기준과는 다소 차이가 있을 수 있습니다.</span> -->
<!-- 		</div> -->
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>휴가 검색</th>
					<td>
						<input type="text" class="inputText width400" placeholder="취소가능한 휴가 검색" id="vcatnUse_sch" <c:if test='${not empty result }'>disabled</c:if>>
					</td>
					<th>비상연락처<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" name="vcatnCttpc" id="vcatnCttpc" class="inputText width150 onlyNumber"  value="${result.vcatnCreatVO.vcatnCttpc }" disabled/>
					</td>
				</tr>
				<tr>
					<th>시작일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" class="inputText width200 onlyNumber" name="vcatnBgnde" id="vcatnBgnde" value="${result.vcatnCreatVO.vcatnBgnde }" disabled/>
						<i class="fa fa-calendar-o" aria-hidden="true"></i>
					</td>
					<th>일수<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" id="vcatnUseDaycnt" name="vcatnUseDaycnt" class="inputText width200" value="${result.vcatnCreatVO.vcatnUseDaycnt }" disabled/>
					</td>
				</tr>
				<tr>
					<th>종료일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<input type="text" class="inputText width200 onlyNumber" name="vcatnEndde" id="vcatnEndde" value="${result.vcatnCreatVO.vcatnEndde }" disabled/>
						<i class="fa fa-calendar-o" aria-hidden="true"></i>
					</td>
					<th>종별</th>
					<td>
						<c:choose>
							<c:when test="${empty result }">
								<input type="text" class="inputText width200 onlyNumber" name="vcatnSe" id="vcatnSe" disabled/>
							</c:when>
							<c:otherwise>
								<c:forEach var="item" items="${vcatnSeCode}">
									<c:if test="${item.code eq result.vcatnCreatVO.vcatnSe }">
										<input type="text" class="inputText width200 onlyNumber" name="vcatnSe" id="vcatnSe" value="${item.codeNm}" disabled/>
									</c:if>
								</c:forEach>
							</c:otherwise>
						</c:choose>
					</td>
				</tr>
				<tr  height="150">
					<th>
						취소사유<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<textarea name="cancelDc" id="cancelDc" class="textArea width100p height300" disabled>${result.cancelDc }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
<!-- 		<div style="text-align: left; font-size: 13px;"> -->
<!-- 			<span>※휴가신청은 인사관리규정(제38조)에 의거하여 사전에 결재권자의 결재를 득한후 시행할수 있습니다.</span> -->
<!-- 		</div> -->
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
	/* 저장 버튼 클릭 */
	jQuery('.approval').click(function() {
		if( confirm("승인하시겠습니까?") ) {
			var frm = $('form[name="vcatnCancel"]');
			frm.attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnCancelConfm.do" />');
			frm.submit();
		}
	});
	
	/* 삭제 버튼 클릭 */
	jQuery('.reject').click(function() {
		if( confirm("반려하시겠습니까?") ) {
			var frm = $('form[name="vcatnCancel"]');
			frm.attr('action', '<c:url value="/sppartners/vcatnCreat/updateVcatnCancelReject.do" />');
			frm.submit();
		}
	});

	/* 작성취소 버튼 클릭 */
	jQuery('.cancel').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/selectVcatnUseManageList.do'/>";
	});
	
</script>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />