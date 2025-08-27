<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>" method="post">
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 승인 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
			<input type="hidden" name="pageUnit" value="${vcatnCreatVO.pageUnit}" />
			<input type="hidden" name="pageIndex" value="${vcatnCreatVO.pageIndex}">
		<div class="fl">
			<select class="selectText fl width150" name="searchYear">
				<option value="0" >년도</option>
				<option value="${nowYear-3}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-3 }">selected</c:if>>${nowYear-3}년</option>
				<option value="${nowYear-2}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-2 }">selected</c:if>>${nowYear-2}년</option>
				<option value="${nowYear-1}"  <c:if test="${vcatnCreatVO.searchYear eq nowYear-1 }">selected</c:if>>${nowYear-1}년</option>
				<option value="${nowYear}" <c:if test="${vcatnCreatVO.searchYear eq nowYear }">selected</c:if>>${nowYear}년</option>
				<option value="${nowYear+1}" <c:if test="${vcatnCreatVO.searchYear eq nowYear+1 }">selected</c:if>>${nowYear+1}년</option>
			</select>
			<select class="selectText fl width150" name="searchMonth">
				<option value="0">월</option>
				<option value="01" <c:if test="${vcatnCreatVO.searchMonth eq '01' }">selected</c:if>>1월</option>
				<option value="02" <c:if test="${vcatnCreatVO.searchMonth eq '02' }">selected</c:if>>2월</option>
				<option value="03" <c:if test="${vcatnCreatVO.searchMonth eq '03' }">selected</c:if>>3월</option>
				<option value="04" <c:if test="${vcatnCreatVO.searchMonth eq '04' }">selected</c:if>>4월</option>
				<option value="05" <c:if test="${vcatnCreatVO.searchMonth eq '05' }">selected</c:if>>5월</option>
				<option value="06" <c:if test="${vcatnCreatVO.searchMonth eq '06' }">selected</c:if>>6월</option>
				<option value="07" <c:if test="${vcatnCreatVO.searchMonth eq '07' }">selected</c:if>>7월</option>
				<option value="08" <c:if test="${vcatnCreatVO.searchMonth eq '08' }">selected</c:if>>8월</option>
				<option value="09" <c:if test="${vcatnCreatVO.searchMonth eq '09' }">selected</c:if>>9월</option>
				<option value="10" <c:if test="${vcatnCreatVO.searchMonth eq '10' }">selected</c:if>>10월</option>
				<option value="11" <c:if test="${vcatnCreatVO.searchMonth eq '11' }">selected</c:if>>11월</option>
				<option value="12" <c:if test="${vcatnCreatVO.searchMonth eq '12' }">selected</c:if>>12월</option>
			</select>
			<button type="button" class="btn_search width50 bgcolor13 search">검색</button>
		</div>
	</div>

	<div class="subcontents">
		<div class="boardinfo">
		<div class="fl"> 총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div>
		<div class="page"> 목록 
			<a href="#" onclick="fncPageUnit(20);" <c:if test="${vcatnCreatVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
			| <a href="#" onclick="fncPageUnit(40);" <c:if test="${vcatnCreatVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
			| <a href="#" onclick="fncPageUnit(60);" <c:if test="${vcatnCreatVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
			| <a href="#" onclick="fncPageUnit(80);" <c:if test="${vcatnCreatVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
			| <a href="#" onclick="fncPageUnit(100);" <c:if test="${vcatnCreatVO.pageUnit eq 100 }">class="actived"</c:if>>100</a> </div>
		</div>
		<table class="table_list">
			<colgroup>
				<col class="width50"/>
				<col class="width100"/>
				<col class="width130"/>
				<col class="width130"/>
				<col class="widthauto"/>
				<col class="width50"/>
				<col class="width70"/>
				<col class="width130"/>
				<col class="width300"/>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>구분</th>
					<th>시작일</th>
					<th>종료일</th>
					<th>휴가 구분</th>
					<th>일수</th>
					<th>사용자</th>
					<th>신청일</th>
					<th>결재</th>
				</tr>
				<c:forEach var="vcatnUseInfo" items="${vcatnUseList }" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/>
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U'}">
									<div class="btn_s_c width90 bgcolor06">휴가신청</div>
								</c:when>
								<c:otherwise>
									<div class="btn_s_c width90 bgcolor09">취소신청</div>
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.vcatnBgnde}" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd" var="bgnde"/>
							${bgnde }
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.vcatnEndde}" pattern="yyyyMMdd"/>
							<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<c:forEach var="vcatnSeCodeInfo" items="${vcatnSeCode }"  varStatus="status">
								<c:if test="${vcatnSeCodeInfo.code eq vcatnUseInfo.vcatnSe}">
									<%-- <input type="hidden" name="codeNm" value="${vcatnSeCodeInfo.codeNm }"> --%>
									<c:set var="codeNm" value="${vcatnSeCodeInfo.codeNm }"></c:set>
									${vcatnSeCodeInfo.codeNm }
								</c:if>
							</c:forEach>
						</td>
						<td>
							${vcatnUseInfo.vcatnUseDaycnt}
						</td>
						<td>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U'}">
									<a href="#" onclick="fnView(this);" >${vcatnUseInfo.userNm}</a>
								</c:when>
								<c:otherwise>
									<a href="#" onclick="fnView(this);" >${vcatnUseInfo.userNm}</a>
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<fmt:parseDate var="dateString" value="${vcatnUseInfo.firstRegistPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
							<fmt:formatDate value="${dateString}" pattern="yyyy.MM.dd"/>
						</td>
						<td>
							<input type="hidden" name="cancelGb" value="${vcatnUseInfo.cancelGb }" />
							<input type="hidden" name="vcatnUseId" value="${vcatnUseInfo.vcatnUseId}" />
							<input type="hidden" name="vcatnBgnde" value="${vcatnUseInfo.vcatnBgnde}"/>
							<input type="hidden" name="vcatnEndde" value="${vcatnUseInfo.vcatnEndde}"/>
							<input type="hidden" name="esntlId" value="${vcatnUseInfo.esntlId}"/>
							<input type="hidden" name="userNm" value="${vcatnUseInfo.userNm}"/>
							<input type="hidden" name="codeNm" value="${codeNm}"/>
							<textarea name="vcatnDc" style="display:none">${vcatnUseInfo.vcatnDc}</textarea>
							<c:choose>
								<c:when test="${vcatnUseInfo.cancelGb eq 'U'}">
									<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnConfm(this)">승인</button>
									<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnReturn(this)">반려</button>
								</c:when>
								<c:otherwise>
								<jsp:useBean id="today" class="java.util.Date" />
								<fmt:formatDate value="${today}" pattern="yyyy.MM.dd" var="start"/>
									<c:choose>
										<c:when test="${bgnde > start }">
											<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnConfm(this)">승인</button>
											<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnReturn(this)">반려</button>
										</c:when>
										<c:otherwise>
											-
										</c:otherwise>
									</c:choose>
								</c:otherwise>
							</c:choose>
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty vcatnUseList}">
					<tr>
						<td colspan="9">데이터가 없습니다.</td>
					</tr>
				</c:if>
			</thead>
		</table>
	</div>

	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>

</div>
</form>
<!-- //컨텐츠영역 -->

<form name="frmConfirm" method="post">
	<input type="hidden" name="vcatnUseId" />
	<input type="hidden" name="vcatnBgnde" />
	<input type="hidden" name="vcatnEndde" />
	<input type="hidden" name="esntlId" />
	<input type="hidden" name="userNm" />
	<input type="hidden" name="codeNm" />
	<textarea name="vcatnDc" style="display:none"></textarea>
</form>

<script type="text/javascript">
(function() {
	/* 검색 버튼 클릭 */
	$('.search').click(function() {
		location.href('<c:url value="/sppartners/vcatnCreat/selectVcatnConfmManageList.do?"/>' +  $('[name=listForm]').serialize());
	});

	/* 
	$('.tablelist').on('click', 'a', function() {
		var vcatnUseId = $(this).attr('vcatnUseId');
		var esntlId = $(this).attr('esntlId');
		$('[name=vcatnUseId]').val(vcatnUseId);
		$('[name=esntlId]').val(esntlId);
		$('[name=listForm]').attr('action', '<c:url value="/sppartners/vcatnCreat/selectVcatnConfm.do"/>');
		$('[name=listForm]').submit();
		
	}); */
})();

/* 상세조회 */
function fnView(obj) {
	var form = $('form[name="frmConfirm"]');
	form.find('input[name="vcatnUseId"]').val($(obj).closest('tr').find('input[name="vcatnUseId"]').val());
	form.find('input[name="esntlId"]').val($(obj).closest('tr').find('input[name="esntlId"]').val());
	
	var gb = $(obj).closest('tr').find('input[name="cancelGb"]').val();
	
	if( gb == 'U' ) {
		form.attr('action', '<c:url value="/sppartners/vcatnCreat/selectVcatnConfm.do"/>');
	} else {
		form.attr('action', '<c:url value="/sppartners/vcatnCreat/CancelVcatnConfmView.do"/>');
	}
	form.submit();
}

//휴가 승인
function fnConfm(obj){
	var form = $('form[name="frmConfirm"]');
	form.find('input[name="vcatnUseId"]').val($(obj).closest('td').find('input[name="vcatnUseId"]').val());
	form.find('input[name="vcatnBgnde"]').val($(obj).closest('td').find('input[name="vcatnBgnde"]').val());
	form.find('input[name="vcatnEndde"]').val($(obj).closest('td').find('input[name="vcatnEndde"]').val());
	form.find('input[name="esntlId"]').val($(obj).closest('td').find('input[name="esntlId"]').val());
	form.find('input[name="userNm"]').val($(obj).closest('td').find('input[name="userNm"]').val());
	form.find('input[name="codeNm"]').val($(obj).closest('td').find('input[name="codeNm"]').val());
	
	form.find('textarea[name="vcatnDc"]').text($(obj).closest('td').find('textarea[name="vcatnDc"]').text());
	
	var gb = $(obj).closest('tr').find('input[name="cancelGb"]').val();
	
	///sppartners/vcatnCreat/updateVcatnCancelConfm.do
	if(confirm("승인하시겠습니까?")){
		if( gb == 'U' ) {
			form.attr('action', "<c:url value='/sppartners/vcatnCreat/updateVcatnConfm.do'/>");
		} else {
			form.attr('action', "<c:url value='/sppartners/vcatnCreat/updateVcatnCancelConfm.do'/>");
		}
		form.submit();
	}
}	
//휴가 반려
function fnReturn(obj){
	var form = $('form[name="frmConfirm"]');
	form.find('input[name="vcatnUseId"]').val($(obj).closest('td').find('input[name="vcatnUseId"]').val());
	
	var gb = $(obj).closest('tr').find('input[name="cancelGb"]').val();
	
	if(confirm("반려하시겠습니까?")){
		if( gb == 'U' ) {
			form.attr('action', "<c:url value='/sppartners/vcatnCreat/updateVcatnReturn.do'/>");
		} else {
			form.attr('action', "<c:url value='/sppartners/vcatnCreat/updateVcatnCancelReject.do'/>");
		}
		form.submit();
	}
}

//게시물 건수 처리
function fncPageUnit(unit){
	document.listForm.pageUnit.value = unit;
	document.listForm.pageIndex.value = 1;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>";
	document.listForm.submit();
}

//페이징
function fncLinkPage(pageNo){
	document.listForm.pageIndex.value = pageNo;
	document.listForm.action = "<c:url value='/sppartners/vcatnCreat/selectVcatnConfmManageList.do'/>";
	document.listForm.submit();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
