<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	function fn_egov_go_insert() {
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do'/>";
		document.frm.submit();
	}

	function fn_egov_go_detail(taskReqstSeq) {
		document.frm.taskReqstSeq.value = taskReqstSeq;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.frm.submit();
	}
	
	function fn_egov_select_noticeList(pageIndex, pageUnit) {
		document.frm.pageIndex.value = pageIndex;
		if(pageUnit) document.frm.pageUnit.value = pageUnit;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>";
		document.frm.submit();
	}
	function fn_egov_budget(taskReqstSeq) {
		document.frm.taskReqstSeq.value = taskReqstSeq;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do'/>";
		document.frm.submit();
	}

	function fn_egov_partcptn(taskReqstSeq) {
		document.frm.taskReqstSeq.value = taskReqstSeq;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>"
		document.frm.submit();
	}

	function fn_egov_recs(taskReqstSeq) {
		document.frm.taskReqstSeq.value = taskReqstSeq;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.frm.submit();
	}

	function fn_egov_result(taskReqstSeq) {
		document.frm.taskReqstSeq.value = taskReqstSeq;
		document.frm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.frm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<c:choose>
			<c:when test='${searchVO.pageTp eq ""}'>
				<h2>과제 신청 관리</h2>
			</c:when>
			<c:when test='${searchVO.pageTp eq "01"}'>
				<h2>진행 과제 관리</h2>
			</c:when>
			<c:when test='${searchVO.pageTp eq "02"}'>
				<h2>완료 과제 관리</h2>
			</c:when>
			<c:when test='${searchVO.pageTp eq "03"}'>
				<h2>미신청과제관리</h2>
			</c:when>
		</c:choose>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<c:if test='${searchVO.pageTp eq ""}'>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
			</c:if>
		</div>
		<div class="fl">
			<form name="frm" method="post">
				<input type="hidden" name="taskReqstSeq">
				<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
				<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
				<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
				<c:choose>
					<c:when test='${searchVO.pageTp eq ""}'>
						<select name="searchCondition2" class="selectText width120">
							<option value="">선택</option>
							<option value="PS001" <c:if test="${searchVO.searchCondition2 == 'PS001'}">selected="selected"</c:if>>작성중</option>
							<option value="PS002" <c:if test="${searchVO.searchCondition2 == 'PS002'}">selected="selected"</c:if>>신청중</option>
						</select>
						<select name="searchCondition" class="selectText width120">
							<option value="">선택</option>
							<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>사업연도</option>
							<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>지원기관</option>
							<option value="3" <c:if test="${searchVO.searchCondition == '3'}">selected="selected"</c:if>>과제명</option>
							<option value="4" <c:if test="${searchVO.searchCondition == '4'}">selected="selected"</c:if>>총괄책임자명</option>
						</select>
					</c:when>
					<c:otherwise>
						<select name="searchCondition" class="selectText width120">
							<option value="">선택</option>
							<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>사업연도</option>
							<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>과제명</option>
							<option value="3" <c:if test="${searchVO.searchCondition == '3'}">selected="selected"</c:if>>총괄책임자명</option>
						</select>
					</c:otherwise>
				</c:choose>
				<input type="text" name="searchKeyword" class="inputText width200" value="${searchVO.searchKeyword}" placeholder="검색어 입력">
				<button type="button" class="btn" onclick="fn_egov_select_noticeList(1, ${searchVO.pageUnit});">검색</button>
			</form>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount}
			</div>
			<div class="page">
				목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)"<c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a>
				| <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
				| <a href="#" onclick="fn_egov_select_noticeList(1, 100)"<c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="tablelist">
			<colgroup>
				<col class="width70">
				<c:if test='${searchVO.pageTp != "01"}'>
					<col class="width80">
				</c:if>
				<col class="width80">
				<c:if test='${searchVO.pageTp != "01"}'>
					<col class="width120">
				</c:if>
				<col class="widthauto">
				<col class="width160">
				<col class="width100">
				<c:if test='${searchVO.pageTp != "01"}'>
					<col class="width100">
				</c:if>
				<c:if test='${searchVO.pageTp eq "01"}'>
					<col class="width250">
				</c:if>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<c:if test='${searchVO.pageTp != "01"}'>
						<th>상태</th>
					</c:if>
					<th>사업연도</th>
					<c:if test='${searchVO.pageTp != "01"}'>
						<th>지원기관</th>
					</c:if>
					<th>과제명</th>
					<th>당해연도 사업기간</th>
					<th>총괄책임자명</th>
					<c:if test='${searchVO.pageTp != "01"}'>
						<th>등록일</th>
					</c:if>
					<c:if test='${searchVO.pageTp eq "01"}'>
						<th>관리</th>
					</c:if>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="result" items="${resultList}" varStatus="status">
					<tr>
						<td>
							<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
						</td>
						<c:if test='${searchVO.pageTp != "01"}'>
							<td>
								<c:choose>
									<c:when test="${result.progrsSttus == 'PS001'}">
										<div class="btn_s bgcolor08">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS002'}">
										<div class="btn_s bgcolor04">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS003'}">
										<div class="btn_s bgcolor07">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS004'}">
										<div class="btn_s bgcolor03">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS005'}">
										<div class="btn_s bgcolor04">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS006'}">
										<div class="btn_s bgcolor05">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS007'}">
										<div class="btn_s bgcolor06">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS008'}">
										<div class="btn_s bgcolor07">
									</c:when>
									<c:when test="${result.progrsSttus == 'PS009'}">
										<div class="btn_s bgcolor04">
									</c:when>
									<c:otherwise>
									상태
								</c:otherwise>
								</c:choose>
								${result.progrsSttusNm}
								</div>
							</td>
						</c:if>
						<td>${result.bsnsNum}년</td>
						<c:if test='${searchVO.pageTp != "01"}'>
							<td>${result.spnt}</td>
						</c:if>
						<td class="alignL">
							<c:choose>
								<c:when test='${searchVO.pageTp eq "01" }'>
									<a href="#" onclick="fn_egov_budget('${result.taskReqstSeq}')">${result.taskNameKo}</a>
								</c:when>
								<c:otherwise>
									<a href="#" onclick="fn_egov_go_detail('${result.taskReqstSeq}')">${result.taskNameKo}</a>
								</c:otherwise>
							</c:choose>

						</td>
						<td>
							<fmt:parseDate var="bsnsSdate" value="${result.bsnsSdate}" pattern="yyyyMMdd" />
							<fmt:parseDate var="bsnsEdate" value="${result.bsnsEdate}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${bsnsSdate}" pattern="yy.MM.dd" />
							~
							<fmt:formatDate value="${bsnsEdate}" pattern="yy.MM.dd" />
						</td>
						<td>${result.insttRspnberNm}</td>
						<c:if test='${searchVO.pageTp != "01"}'>
							<td>
								<fmt:formatDate value="${result.cdate}" pattern="yyyy.MM.dd" />
							</td>
						</c:if>
						<c:if test='${searchVO.pageTp eq "01"}'>
							<td>
								<button type="button" class="btn" onClick="javascript:fn_egov_budget('${result.taskReqstSeq}');">예산정보</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_partcptn('${result.taskReqstSeq}');">참여율</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_recs('${result.taskReqstSeq}');">자료</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_result('${result.taskReqstSeq}');">성과</button>
							</td>
						</c:if>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
			</ul>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
