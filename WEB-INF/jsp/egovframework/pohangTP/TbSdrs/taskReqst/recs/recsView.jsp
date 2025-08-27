<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_modify() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsModify.do'/>"
		document.subForm.submit();
	}

	function fn_egov_delete() {
		if(confirm("삭제 하시겠습니까?")){		
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsdelete.do'/>"
			document.subForm.submit();
		}
	}
	function fn_egov_go_taskReqstView() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstViewBsns() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns.do'/>"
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

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<form name="subForm" method="post">
		<input type="hidden" name="recsseq" value="<c:out value='${tbSdrsRecsVO.recsseq}' />"/>
		<input type="hidden" name="taskReqstSeq" value="${tbSdrsRecsVO.taskReqstSeq}">
		<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
		
		<input type="hidden" name="pageUnitC" value="${pSearchVO.pageUnitC}">
		<input type="hidden" name="pageIndexC" value="${pSearchVO.pageIndexC}" />
		<input type="hidden" name="searchConditionC" value="${pSearchVO.searchConditionC}" />
		<input type="hidden" name="searchKeywordC" value="${pSearchVO.searchKeywordC}" />
		
		<input type="hidden" name="pageUnit" value="${searchVO1.pageUnit}">
		<input type="hidden" name="pageIndex" value="${searchVO1.pageIndex}" />
		<input type="hidden" name="searchCondition2" value="${searchVO1.searchCondition2}" />
		<input type="hidden" name="searchCondition" value="${searchVO1.searchCondition}" />
		<input type="hidden" name="searchKeyword" value="${searchVO1.searchKeyword}" />
	</form>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_delete();">삭제</button>
		</div>
		<div class="fr">
			<a href="#" onclick="fn_egov_go_recsList()"><button type="button" class="btn">목록</button></a>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO1.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO1.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li class="actived"><a href="#">자료실</a></li>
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
					<td>
						<c:out value="${tbSdrsComListVO.bsnsNum}" />
						년도
					</td>
					<th>지원기관</th>
					<td>
						<c:out value="${tbSdrsComListVO.spnt}" />
					</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.bsnsName}" />
					</td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.taskNameKo}" />
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col class="width200">
				<col class="width150">
				<col class="width200">
				<col class="width150">
				<col class="width200">
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td colspan="5">
						<c:out value="${tbSdrsRecsVO.sj }" />
					</td>
				</tr>
				<tr>
					<th>작성자</th>
					<td>
						<c:out value="${tbSdrsRecsVO.cname }" />
					</td>
					<th>작성일</th>
					<td>
						<fmt:formatDate value="${tbSdrsRecsVO.cdate}" pattern="yy.MM.dd HH:mm" />
					</td>
					<th>조회수</th>
					<td>
						<c:out value="${tbSdrsRecsVO.rdcnt }" />
					</td>
				</tr>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${tbSdrsRecsVO.atchFileId}" />
					<c:param name="param_colspan" value="5" />
				</c:import>
				<tr>
					<td colspan="6">
						<c:out value="${tbSdrsRecsVO.cn }" escapeXml="false"/>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_modify();">수정</button>
			<button type="button" class="btn" onClick="javascript:fn_egov_delete();">삭제</button>
		</div>
		<div class="fr">
			<a href="#" onclick="fn_egov_go_recsList()"><button type="button" class="btn">목록</button></a>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
