<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의실관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form:form commandName="mtgPlaceManage" name="mtgPlaceManage" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>">
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManage(); return false;">수정</button>
			<button type="button" class="btn" onclick="fncDeleteMtgPlace(); return false;">삭제</button>
		</div>
		<input type="hidden" name="cmd" >
		<!-- 검색조건 유지 -->
		<input type="hidden" name="searchCondition" value="<c:out value='${mtgPlaceManageVO.searchCondition}'/>" >
		<input type="hidden" name="searchKeyword"   value="<c:out value='${mtgPlaceManageVO.searchKeyword}'/>" >
		<input type="hidden" name="pageIndex"       value="<c:out value='${mtgPlaceManageVO.pageIndex}'/>" >
		<input type="hidden" name="mtgPlaceId"      value="<c:out value='${mtgPlaceManage.mtgPlaceId}'/>">
		</form:form>
	</div>

	<div class="subcontents top110 calc160">
		<div class="space30"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의실 관리</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>회의실</th>
					<td colspan="3"><c:out value='${mtgPlaceManage.mtgPlaceNm}'/></td>
				</tr>
				<tr>
					<th>수용가능인원</th>
					<td><c:out value='${mtgPlaceManage.aceptncPosblNmpr}'/>&nbsp;&nbsp;명</td>
					<th>사용가능시간</th>
					<td><c:out value='${mtgPlaceManage.opnBeginTm}'/> ~ <c:out value='${mtgPlaceManage.opnEndTm}'/></td>
				</tr>
				<tr>
					<th>위치</th>
					<td colspan="3"><c:out value='${mtgPlaceManage.mtgPlaceTemp3}'/> <c:out value='${mtgPlaceManage.lcDetail}'/></td>
				</tr>
				<tr>
					<th>비품정보</th>
					<td colspan="3"> <c:out value='${mtgPlaceManage.mtgrumEquiInfo}'/></td>
				</tr>
						<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<tr>
					<th>회의실이미지</th>
					<td colspan="3">
						<!--  첨부파일 테이블 레이아웃 설정 Start.. -->
						<c:if test="${!empty mtgPlaceManage.atchFileId}">
							<c:import charEncoding="utf-8" url="/uss/ion/mtg/selectMtgPlaceImage.do" >
								<c:param name="param_atchFileId" value="${mtgPlaceManage.atchFileId}" />
							</c:import>
						</c:if>	
						<!--  첨부파일 테이블 레이아웃 End. /cmm/fms/selectFileInfs.do -->
					</td>
				</tr>
			</tbody>
		</table>
		
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${mtgPlaceManage.atchFileId}" />
				</c:import>
			</tbody>
		</table>
	</div>
	
	<%-- <div class="bottombtngroup">
		<form:form commandName="mtgPlaceManage" name="mtgPlaceManage" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>">
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManage(); return false;">수정</button>
			<button type="button" class="btn" onclick="fncDeleteMtgPlace(); return false;">삭제</button>
		</div>
		<input type="hidden" name="cmd" >
		<!-- 검색조건 유지 -->
		<input type="hidden" name="searchCondition" value="<c:out value='${mtgPlaceManageVO.searchCondition}'/>" >
		<input type="hidden" name="searchKeyword"   value="<c:out value='${mtgPlaceManageVO.searchKeyword}'/>" >
		<input type="hidden" name="pageIndex"       value="<c:out value='${mtgPlaceManageVO.pageIndex}'/>" >
		<input type="hidden" name="mtgPlaceId"      value="<c:out value='${mtgPlaceManage.mtgPlaceId}'/>">
		</form:form>
	</div> --%>
	
</div>
<script>
/*설명 : 회의실 목록 조회 */
function fncSelectMtgPlaceManageList(){
	var varFrom = document.getElementById("mtgPlaceManage");
	varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
	varFrom.submit();
}

/*설명 : 회의실 수정조회 */
function fncSelectMtgPlaceManage() {
	var varFrom = document.getElementById("mtgPlaceManage");
	varFrom.cmd.value  = "update";
	varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManage.do'/>";
	varFrom.submit();   
}

/*설명 : 회의실 삭제 */
function fncDeleteMtgPlace() {
	var varFrom = document.getElementById("mtgPlaceManage");
	varFrom.action = "<c:url value='/uss/ion/mtg/deleteMtgPlaceManage.do'/>";
	if(confirm("삭제 하시겠습니까?")){
		varFrom.submit();
	}
}
</script>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
