
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />
<script>
function fn_egov_select_noticeList(pageNo) {
	document.mileageForm.pageIndex.value = pageNo;
	document.mileageForm.action = "<c:url value='/pohangTp/community/userMileageList.do'/>";
	document.mileageForm.submit();
}

function fn_egov_select_noticeList(pageIndex, pageUnit) {
	document.mileageForm.pageIndex.value = pageIndex;
	if(pageUnit) document.mileageForm.pageUnit.value = pageUnit;
	document.mileageForm.action = "<c:url value='/pohangTp/community/userMileageList.do'/>";
	document.mileageForm.submit();
}
function fnGoList(){
	document.mileageForm.action = "<c:url value='/pohangTp/community/Mileage.do'/>";
	document.mileageForm.submit();
}
</script>
<div class="contents_wrap">
	 <div class="subtitle">
      <div class="lbtn"></div>
      <h2 id="portalBbsTitle">마일리지</h2>
      <div class="rbtn"></div>
    </div>
        <div class="topbtngroup">
      <div class="fl">
      	 <form name="mileageForm" method="post" >
			<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	        <select name=searchCondition class="selectText width120">
	          	<option value="0" <c:if test="${searchVO.searchCondition == '0'}">selected="selected"</c:if>>전체</option>
				<option value="1" <c:if test="${searchVO.searchCondition == '1'}">selected="selected"</c:if>>부서명</option>
				<option value="2" <c:if test="${searchVO.searchCondition == '2'}">selected="selected"</c:if>>이름</option>
	        </select>
	        <input type="text" name="searchKeyword" class="inputText width200" value="${searchVO.searchKeyword}" placeholder="검색어 입력">
	        <button type="button" class="btn" onclick="fn_egov_select_noticeList('1'); return false;">검색</button>
        <button type="button" class="btn" onClick="fnGoList()">마일리지보기</button>
        </form>
      </div>
      <div class="fr">
      </div>
    </div>
    <div class="subcontents top110 calc160">
    
      <div class="boardinfo">
 
	        <div class="fl"> 총 :  <strong>${paginationInfo.totalRecordCount}</strong>건, 쪽번호 : <strong>${paginationInfo.currentPageNo}</strong> / ${paginationInfo.totalPageCount} </div> 
	        <div class="page">
	        	 목록 <a href="#" onclick="fn_egov_select_noticeList(1, 20)" <c:if test='${searchVO.pageUnit eq 20 }'>class="actived"</c:if>>20</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 40)" <c:if test='${searchVO.pageUnit eq 40 }'>class="actived"</c:if>>40</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 60)" <c:if test='${searchVO.pageUnit eq 60 }'>class="actived"</c:if>>60</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 80)" <c:if test='${searchVO.pageUnit eq 80 }'>class="actived"</c:if>>80</a> 
				 | <a href="#" onclick="fn_egov_select_noticeList(1, 100)" <c:if test='${searchVO.pageUnit eq 100 }'>class="actived"</c:if>>100</a> 
	        </div>	             		
	      </div>
      <input type="hidden" name="emptyGbn"/>
      	<input type="hidden"  name="flag"/>
		<table class="tablewrite" id="atchFile">
			<tbody>			
			<tr>
				<th>No</th>
				<th>이름</th>
				<th>아이디</th>
				<th>부서</th>
				<th>마일리지</th>				
			</tr>
			<c:if test="${not empty resultList}">			
				<c:forEach var="result" items="${resultList }" varStatus="status" >
					<tr>
						<td align="center">
							 <c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" /> 
						</td>
						<td align="center">
							<c:out value='${result.userNm }'/>
						</td>
						<td align="center">
							<c:out value='${result.emplyrId }'/>
						</td>
						<td align="center">
							<c:forEach var="org" items="${orgnzt }">
								<c:if test="${org.orgnztId eq result.orgnztId}">
									<c:out value='${org.orgnztNm }'/>
								</c:if>								
							</c:forEach>							
						</td>
						<td align="center">
							<c:out value='${result.mileage }'/>
						</td>
					</tr>
				</c:forEach>
			</c:if>
			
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
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />