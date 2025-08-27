<%
 /**
  * @Class Name  : EgovComDamPersonalList.jsp
  * @Description : EgovComDamPersonalList 화면
  * @Modification Information
  * @
  * @  수정일             수정자                   수정내용
  * @ -------    --------    ---------------------------
  * @ 2010.08.12  박종선                  최초 생성
  *
  *  @author 공통서비스팀 
  *  @since 2010.05.01
  *  @version 1.0
  *  @see
  *  
  *  Copyright (C) 2009 by MOPAS  All right reserved.
  */
%>

<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu03" />
		
		<meta http-equiv="content-type" content="text/html; charset=utf-8">
		<script type="text/javascript">
		
			/* ********************************************************
			 * 초기화
			 ******************************************************** */
			function fnInit(){
			}
			/* ********************************************************
			 * 페이징 처리 함수
			 ******************************************************** */
			function fncLinkPage(pageNo){
				document.listForm.pageIndex.value = pageNo;
				document.listForm.action = "<c:url value='/dam/per/EgovComDamPersonalList.do'/>";
			   	document.listForm.submit();
			}
			/* ********************************************************
			 * 조회 처리 
			 ******************************************************** */
			function fnSearch(){
				document.listForm.pageIndex.value = 1;
			   	document.listForm.submit();
			}
			/* ********************************************************
			 * event 조회 처리 
			 ******************************************************** */
			function fncSearchEnter(){
				if(event.keyCode != 13) {
					return false;
				}
				document.listForm.pageUnit.value = 20;
				document.listForm.pageIndex.value = 1;
				document.listForm.action = "<c:url value='/dam/per/EgovComDamPersonalList.do'/>";
			   	document.listForm.submit();
			}
			/* ********************************************************
			 * 개시물 건수 처리 
			 ******************************************************** */
			function fncPageUnit(unit){
				document.listForm.pageUnit.value = unit;
				document.listForm.pageIndex.value = 1;
				document.listForm.action = "<c:url value='/dam/per/EgovComDamPersonalList.do'/>";
				document.listForm.submit();
			}
		</script>
<!-- 컨텐츠영역 -->
<form name="listForm" action="<c:url value='/dam/per/EgovComDamPersonalList.do'/>" method="post">
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit }" />
	<input type="hidden" name="knoListKind" value="${searchVO.knoListKind }"/>	
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
	
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>
				<c:if test="${searchVO.knoListKind eq 1}">지식정보관리</c:if>
				<c:if test="${searchVO.knoListKind eq 2}">즐겨찾기</c:if>
				<c:if test="${searchVO.knoListKind eq 3}">등록한지식</c:if>
				<c:if test="${searchVO.knoListKind eq 4}">임시저장</c:if>
			</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<select name="knoTypeCd" class="selectText fl width150">
					<option value=''>지식유형선택</option>
					<c:forEach var="codeResultList" items="${codeResultList}" varStatus="status">
						<option value="${codeResultList.knoTypeCd}" <c:if test="${searchVO.knoTypeCd eq codeResultList.knoTypeCd}">selected="selected"</c:if> <c:if test="${searchVO.knoTypeCd ne codeResultList.knoTypeCd}"> </c:if>  >${codeResultList.knoTypeNm}</option>
					</c:forEach>
				</select>
				<select name="searchCondition" class="selectText fl width150">
					<option value=''>검색범위선택</option>
					<option value='1' <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>지식명</option>
					<option value='2' <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>작성자</option>
					<option value='3' <c:if test="${searchVO.searchCondition == '3'}">selected="selected"</c:if>>태그</option>
				</select>
				<input type="text" name="searchKeyword" class="inputText fl width200" value="${searchVO.searchKeyword}"  onkeydown="javascript:fncSearchEnter();" placeholder="검색어 입력" />
				<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnSearch();">검색</button>
			</div>
			<div class="fr">
				<c:if test="${searchVO.knoListKind eq 1}"><button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamPersonalRegistView.do"/>'">등록</button></c:if>
			</div>
		</div>
		<div class="subcontents">
			<div class="boardinfo">
				<div class="fl">
					총 : <strong>${paginationInfo.totalRecordCount }</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo }</strong> / ${paginationInfo.totalPageCount }
				</div>
				<div class="page" id="cnsulUnit">
					목록 <a href="#" onclick="fncPageUnit(20);" <c:if test="${searchVO.pageUnit eq 20 }">class="actived"</c:if>>20</a>
					| <a href="#" onclick="fncPageUnit(40);" <c:if test="${searchVO.pageUnit eq 40 }">class="actived"</c:if>>40</a>
					| <a href="#" onclick="fncPageUnit(60);" <c:if test="${searchVO.pageUnit eq 60 }">class="actived"</c:if>>60</a>
					| <a href="#" onclick="fncPageUnit(80);" <c:if test="${searchVO.pageUnit eq 80 }">class="actived"</c:if>>80</a>
					| <a href="#" onclick="fncPageUnit(100);" <c:if test="${searchVO.pageUnit eq 100 }">class="actived"</c:if>>100</a>
				</div>
			</div>
			<table class="table_list">
				<colgroup>
					<col class="width50">
					<col class="width120">
					<col class="widthauto">
					<col class="width70">
					<col class="width120">
					<col class="width70">
				</colgroup>
				<thead>
					<tr>
						<th>번호</th>
						<th>지식유형</th>
						<th>지식명</th>
						<th>작성자</th>
						<th>수집일자</th>
						<th>추천수</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach items="${resultList}" var="resultInfo" varStatus="status">
						<tr>
							<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }"/></td>
							<td>
								<c:set var="knoTypeCd" value="${fn:split(resultInfo.knoTypeCd,',')}"/>
								<c:forEach var="typeCd" items="${knoTypeCd}" varStatus="status">
									<c:forEach var="codeResultList" items="${codeResultList}" varStatus="status">
										<c:if test="${codeResultList.knoTypeCd eq typeCd}">
											${codeResultList.knoTypeNm}
										</c:if>
									</c:forEach>
								</c:forEach>
							</td>
							<td class="alignL">
								<span style="width:450px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left; display: block;">
								<c:if test="${searchVO.knoListKind ne 4}"><a href="<c:url value='/dam/per/EgovComDamPersonal.do'/>?pageIndex=${searchVO.pageIndex}&amp;knoId=${resultInfo.knoId}&amp;knoListKind=${searchVO.knoListKind}"><c:out value="${resultInfo.knoNm}"/></a></c:if>
								<c:if test="${searchVO.knoListKind eq 4}"><a href="<c:url value='/dam/per/EgovComDamPersonalRegistView.do'/>?pageIndex=${searchVO.pageIndex}&amp;knoId=${resultInfo.knoId}&amp;knoListKind=${searchVO.knoListKind}"><c:out value="${resultInfo.knoNm}"/></a></c:if>
								</span>
							</td>
							<td>${resultInfo.userNm}</td>
							<td>
								<fmt:parseDate var="dateString" value="${resultInfo.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
								<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
							</td>
							<td>${resultInfo.knoRecomendCo}</td>
						</tr>
					</c:forEach>
					<!-- 데이터가 없을때 화면에 메세지를 출력해준다 -->	
					<c:if test="${fn:length(resultList) == 0}">
						<tr> 
							<td class="lt_text3" colspan="7">
								<spring:message code="common.nodata.msg" />
							</td>
						</tr>
					</c:if> 
				</tbody>
			</table>
		</div>
		<!-- //페이징 시작-->
		<div class="bottombtngroup">
			<div class="page_num">
				<ul class="pagination pagination-sm">
					<ui:pagination paginationInfo = "${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
				</ul>
			</div>
		</div>
		<!-- //페이징 끝-->
	</div>
</form>	
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
