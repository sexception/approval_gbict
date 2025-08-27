<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiList.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Modify() {
		document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiWrite.do'/>"
		document.subForm.submit();
	}

	//접수현황
	function fn_egov_go_task_List() {
		document.subForm.action = "<c:url value='/pohangTP/TbDti/task/tbDtiTaskList.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Delete() {
		if (confirm("해당 수요조사를 삭제 하시겠습니까?") == true) {
			document.subForm.action = "<c:url value='/pohangTP/TbDti/tbDtiDelete.do'/>"
			document.subForm.submit();
		} else {
			return;
		}
	}

	//결재상신
	function fn_goApproval() {
		var dom = '<input type="hidden" name="formTyNm" value="수요조사양식" />';
		jQuery('form[name="subForm"]').append(dom);
		document.subForm.action = "<c:url value='/efd/draft/DraftingTargetRegistView.do' />";
		document.subForm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<form name="subForm" id="subForm" method="post">
	<input type="hidden" name="dtiSeq" id="dtiSeq" value="${searchVO.dtiSeq}" />
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>수요조사 상세정보</h2>
			<div class="rbtn"></div>
		</div>

		<div class="topbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">수정</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Delete();">삭제</button>
			</div>
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">목록</button>
				<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<ul class="tabmenu">
				<li class="actived"><a href="#">수요조사정보</a></li>
				<li><a href="javascript:fn_egov_go_task_List();">접수현황</a></li>
			</ul>
			<div class="tabmenuline"></div>
			<div class="space20"></div>
			<table class="tableview">
				<colgroup>
					<col class="width150">
					<col>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>사업상태</th>
						<td colspan="3">
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<c:if test='${searchVO.dtiStatusCd == comCodeList.code}'>
									<c:out value='${comCodeList.codeNm}' />
								</c:if>
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th>수요조사명</th>
						<td colspan="3">
							<c:out value="${searchVO.dtiName}" />
						</td>
					</tr>
					<tr>
						<th>전산입력기간</th>
						<td colspan="3">
							<fmt:formatDate value="${searchVO.cmptInputSdate}" pattern="yyyy.MM.dd HH:mm" />
							&nbsp;~&nbsp;
							<fmt:formatDate value="${searchVO.cmptInputEdate}" pattern="yyyy.MM.dd HH:mm" />
						</td>
					</tr>
					<tr>
						<th>사업기간</th>
						<td>
							<fmt:parseDate var="bsns_start_date" value="${searchVO.bsnsSdate}" pattern="yyyyMMdd" />
							<fmt:parseDate var="bsns_end_date" value="${searchVO.bsnsEdate}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${bsns_start_date}" pattern="yyyy.MM.dd" />
							&nbsp;~&nbsp;
							<fmt:formatDate value="${bsns_end_date}" pattern="yyyy.MM.dd" />
						</td>
						<th>신청 마감</th>
						<td>
							<fmt:formatDate value="${searchVO.closingDate}" pattern="yyyy.MM.dd HH:mm" />
						</td>
					</tr>
					<tr>
						<th>지원기업</th>
						<td>
							<c:out value="${searchVO.supTrget}" />
						</td>
						<th>접수처</th>
						<td>
							<c:out value="${searchVO.infofc}" />
						</td>
					</tr>
					<tr>
						<td colspan="4">
							<c:out value="${searchVO.dtiCn}" escapeXml="false" />
						</td>
					</tr>
				</tbody>
			</table>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${searchVO.atchFileId}" />
					</c:import>
				</tbody>
			</table>
		</div>
		<%-- <div class="bottombtngroup">
				<div class="fl">
					<button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">수정</button>
					<button type="button" class="btn" onClick="javascript:fn_egov_go_Delete();">삭제</button>
				</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">목록</button>
				<c:if test="${searchVO.sanctnCode == '01'}">
					<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
				</c:if>
			</div>
		</div> --%>
	</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
