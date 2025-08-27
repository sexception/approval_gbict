<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	function fn_egov_go_modify() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do'/>";
		document.subForm.submit();
	}

	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>";
		document.subForm.submit();
	}

	function fn_egov_go_delete() {
		if(confirm("삭제 하시겠습니까?")){
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstDelete.do'/>";
			document.subForm.submit();
		}
	}
	
	function fn_egov_go_taskReqstView() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstBudget() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstPartcptn() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_recsList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_resultList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.subForm.submit();
	}
	
</script>
<form name="subForm" method="post">
	<input type="hidden" name="taskReqstSeq" value="${tbSdrsComListInfo.taskReqstSeq}">
	<input type="hidden" name="task_reqst_seq" value="${tbSdrsComListInfo.taskReqstSeq}">
	<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
	
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}" />
	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
</form>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_go_delete();">삭제</button>
		</div>
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
			<li class="actived"><a href="#">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li><a href="#" onclick="fn_egov_go_resultList()">성과</a></li>
				
			</c:if>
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
					<th>연도</th>
					<td>${tbSdrsComListInfo.bsnsNum }년도</td>
					<th>지원기관</th>
					<td>${tbSdrsComListInfo.spnt }</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">${tbSdrsComListInfo.bsnsName }</td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3">${tbSdrsComListInfo.taskNameKo }</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>사업목표
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<td>
						<textarea class="textArea width100p height100" readonly="readonly">${tbSdrsBsnsActPln.bsnsGoal }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>비전과 전략
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<td>
						<textarea class="textArea width100p height100" readonly="readonly">${tbSdrsBsnsActPln.visnStrtgy }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>추진 전략
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<td>
						<textarea class="textArea width100p height100" readonly="readonly">${tbSdrsBsnsActPln.prtnStrtgy }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>추진 체계
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<td>
						<textarea class="textArea width100p height100" readonly="readonly">${tbSdrsBsnsActPln.prtnSystm }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>기대효과
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col>
			</colgroup>
			<tbody>
				<tr>
					<td>
						<textarea class="textArea width100p height100" readonly="readonly">${tbSdrsBsnsActPln.expcEffect }</textarea>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>사업계획서 관리
		</h3>
		<table class="tablewriteline">
			<colgroup>
				<col class="width80">
				<col class="widthauto">
				<col class="widthauto">
				<col class="width200">
				<col class="width100">
			</colgroup>
			<thead>
				<tr>
					<th>버전</th>
					<th>문서제목</th>
					<th>파일첨부</th>
					<th>비고</th>
					<th>등록일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${tbSdrsBsnsActPlnFileList}" varStatus="status">
				<tr>
					<td>
						${result.version}
					</td>
					<td>
						${result.docSj}
					</td>
					<td>
						<c:import url="/cmm/fms/selectPortalFileInfs.do" charEncoding="utf-8">
							<c:param name="param_atchFileId" value="${result.atchFileId}" />
						</c:import>
					</td>
					<td>
						${result.rm}
					</td>
					<td>
						<fmt:formatDate value="${result.cdate}" pattern="yyyy.MM.dd" />
					</td>
				</tr>
			</c:forEach>
			</tbody>
		</table>
	</div>
<!-- 	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_go_delete();">삭제</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_list();">목록</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
