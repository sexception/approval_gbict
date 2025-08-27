<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>">
<script type="text/javascript">
	/* ********************************************************
	 * 등록 처리 함수
	 ******************************************************** */
	function fncRegist(){
		document.frmList.action = "<c:url value='/efd/receive/CertificateRegistView.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 페이징 처리 함수
	 ******************************************************** */
	function fncLinkPage(pageNo){
		document.frmList.pageIndex.value = pageNo;
		document.frmList.action = "<c:url value='/efd/receive/CertificateList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 조회 처리 
	 ******************************************************** */
	function fncSearch(){
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/receive/CertificateList.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 상세화면 처리 
	 ******************************************************** */
	function fncDetail(id){
		document.frmList.cfcId.value = id;
		document.frmList.action = "<c:url value='/efd/receive/CertificateView.do'/>";
	   	document.frmList.submit();
	}
	/* ********************************************************
	 * 개시물 건수 처리 
	 ******************************************************** */
	function fncPageUnit(unit){
		document.frmList.pageUnit.value = unit;
		document.frmList.pageIndex.value = 1;
		document.frmList.action = "<c:url value='/efd/receive/CertificateList.do'/>";
	   	document.frmList.submit();
	}
	
	/* ********************************************************
	 * 발급 처리 
	 ******************************************************** */
	function fncReceive(id, gubun) {
		var formTyNm = "";
		if( gubun == 'A' ) {
			formTyNm = "재직증명서양식";
		} else if( gubun == 'B' ) {
			formTyNm = "경력증명서양식";
		} else {
			formTyNm = "위임장";
		}
		document.frmList.cfcId.value = id;
		document.frmList.formTyNm.value = formTyNm;
		
		document.frmList.action = "<c:url value='/efd/draft/DraftingTargetRegistView.do'/>";
		document.frmList.method = 'post';
		document.frmList.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<form name="frmList" action="<c:url value='/efd/receive/CertificateList.do'/>" method="get">
	<input type="hidden" name="pageUnit" value="${certificateVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${certificateVO.pageIndex }" />
	<input type="hidden" name="cfcId" />
	<input type="hidden" name="formTyNm" />
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>증명서발급신청</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="searchCondition">
				<option value="0" <c:if test="${certificateVO.searchCondition eq 0 }"> selected</c:if>>전체</option>
				<option value="1" <c:if test="${certificateVO.searchCondition eq 1 }"> selected</c:if>>신청자</option>
			</select> 
			<input type="text" name="searchKeyword" class="inputText fl width200" placeholder="검색어 입력" value="${certificateVO.searchKeyword }" onkeydown="fncSearchKey();"></input>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSearch();">검색</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncRegist();">등록</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
			</div>
			<div class="page" id="cnsulUnit">
				목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${certificateVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
				| <a href="#" onclick="fncPageUnit(40);" <c:if test="${certificateVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
				| <a href="#" onclick="fncPageUnit(60);" <c:if test="${certificateVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
				| <a href="#" onclick="fncPageUnit(80);" <c:if test="${certificateVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
				| <a href="#" onclick="fncPageUnit(100);" <c:if test="${certificateVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
			</div>
		</div>
		<table class="table_list table_list_n">
			<colgroup>
				<col class="width70">
				<col class="width100">
				<col class="width100">
				<col class="width200">
				<col class="widthauto">
				<col class="width120">
					<c:if test="${user.author.indexOf('A') > -1 || user.author.indexOf('K') > -1 }">
						<col class="widthauto">
					</c:if>
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>발급상태</th>
					<th>증명서구분</th>
					<th>근무부서</th>
					<th>신청자</th>
					<th>신청일</th>
					<c:if test="${user.author.indexOf('A') > -1 || user.author.indexOf('K') > -1 }">
						<th></th>
					</c:if>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${resultList }" varStatus="status">
					<tr class="slidelist">
						<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
						<td>
							<c:choose>
								<c:when test="${empty item.cnsulSttus }"><div class="btn_s_c width90 bgcolor07">발급대기</div></c:when>
								<c:when test="${item.printAt eq 'Y' }"><div class="btn_s_c width90 bgcolor12">출력완료</div></c:when>
								<c:when test="${item.cnsulSttus eq 01 }"><div class="btn_s_c width90 bgcolor11">회수</div></c:when>
								<c:when test="${item.cnsulSttus eq 02 }"><div class="btn_s_c width90 bgcolor06">진행</div></c:when>
								<c:when test="${item.cnsulSttus eq 03 }"><div class="btn_s_c width90 bgcolor09">반려</div></c:when>
								<c:when test="${item.cnsulSttus eq 04 }"><div class="btn_s_c width90 bgcolor10">발급완료</div></c:when>
							</c:choose>
						</td>
						<td>
							<c:if test="${item.gubun eq 'A' }">재직증명서</c:if>
							<c:if test="${item.gubun eq 'B' }">경력증명서</c:if>
							<c:if test="${item.gubun eq 'C' }">위임장</c:if>
						</td>
						<td>${item.orgnztNm }</td>
						<td><a href="#" onclick="fncDetail('${item.cfcId}')">${item.cfcName }</a></td>
						<td>
							<fmt:parseDate var="dateString" value="${item.regDate }" pattern="yyyy-MM-dd"/>
							<fmt:formatDate value="${dateString }" pattern="yy.MM.dd"/>
						</td>
						<c:if test="${user.author.indexOf('A') > -1 || user.author.indexOf('K') > -1 }">
							<td class="alignC">
								<c:if test="${empty item.cnsulSttus }">
									<button type="button" class="btn_search width50 bgcolor13" onClick="fncReceive('${item.cfcId}', '${item.gubun }');">발급</button>
								</c:if>
							</td>
						</c:if>
					</tr>
					<c:if test="${not empty item.historyList }">
					<tr class="slidehidden">
			            <td colspan="7">
			            <c:forEach var="history" items="${item.historyList }">
			            	<c:if test="${history.SANCTN_TY_NM eq '기안자'}">
					            <div class="approvalbox">
									<p><span>문서 :</span><c:if test="${item.gubun eq 'A' }">재직증명서</c:if><c:if test="${item.gubun eq 'B' }">경력증명서</c:if></p>
					                <p style="width: 130px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;"><span>신청자 :</span>${item.cfcName }</p>
					                <p><span>접수자 :</span>${history.USER_NM }</p>
								</div>
			            	</c:if>
			            	<c:if test="${history.SANCTN_TY_NM ne '기안자' and history.SANCTN_TY_NM ne '참조자' }">
								<div class="arrow"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i></div>
								<div class="approvalbox">
									<p>[${history.SANCTN_TY_NM }]${history.USER_NM }&nbsp;</p>
									<p>
										${history.CONFM_TY_NM } ${history.AGENT_USER_NM }&nbsp;
									</p>
									<p>
										<c:if test="${not empty history.CONFM_TY_NM }">
											<fmt:parseDate var="dateString" value="${history.SANCTN_DT }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
											<fmt:formatDate value="${dateString }" pattern="yyyy.MM.dd HH:mm"/>
										</c:if>&nbsp;
									</p>
								</div>
			            	</c:if>
			            </c:forEach>
						</td>
					</tr>
					</c:if>
				</c:forEach>
				<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
				<c:if test="${empty resultList}">
					<tr> 
						<c:choose>
							<c:when test="${user.author.indexOf('A') > -1 || user.author.indexOf('K') > -1 }">
								<td colspan="7">
									<spring:message code="common.nodata.msg" />
								</td>
							</c:when>
							<c:otherwise>
								<td colspan="6">
									<spring:message code="common.nodata.msg" />
								</td>
							</c:otherwise>
						</c:choose>
					</tr>   	          				 			   
				</c:if>
			</tbody>
		</table>
	</div>
	
	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />