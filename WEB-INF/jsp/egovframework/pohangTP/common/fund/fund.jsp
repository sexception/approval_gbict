<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu07" />

<script type="text/javascript">
function fn_egov_select_noticeList(pageNo) {
	document.pageForm.pageIndex.value = pageNo;
	document.pageForm.action = "<c:url value='/pohangTp/common/fund/fund.do'/>";
	document.pageForm.submit();
}
function fn_GoDetail(key,state){	
	document.subForm.approKey.value = key;
	document.subForm.approState.value = state;
	document.subForm.action = "<c:url value='/pohangTp/common/fund/fundDetail.do'/>";
	document.subForm.submit(); 
}
function fncFormAddUser(key) {
	var pUrl = "<c:url value='/pohangTp/common/fund/userPopup.do?approKey="+key+"'/>";
	window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
}
function fncFormAddUserCallback(returnValue) {
	var result = jQuery.parseJSON(returnValue);
	/* alert(result[0].userId +"-"+result[0].userNm+"-"+result[0].deptNm+"-"+result[0].approKey); */
	if(!confirm("선택된 담당자를 지정하시겠습니까?")){
		return;
	}
	document.approForm.approKey.value = result.approKey;
	document.approForm.esntlId.value = result.esntlId;
	document.approForm.action = "<c:url value='/pohangTp/common/fund/fundMngSave.do'/>";
	document.approForm.submit();
	
	/* for( var i = 0; i < result.length; i++ ) {
		var url = '<c:url value="/sppartners/adb/selectAdbTree.do"/>';
		var param = 'treeId=INTERNAL&nodeType=user&nodeId='
				+ result[i].userId;
		jQuery.post(url, param,	function(data) {
			var dom = jQuery('#domAddUser').clone().removeAttr('id');
			
			dom.find('input[type="text"]').eq(0).val(data.orgnztNm);
			dom.find('input[type="text"]').eq(1).val(data.rspofcNm);
			dom.find('input[type="text"]').eq(2).val(data.userNm);
			dom.find('input[type="hidden"]').eq(0).val(data.esntlId);
			
			jQuery('#eAddUser').before(dom.removeAttr('style'));
		});
	} */
}
function fnSearch(){
	document.searchForm.action="<c:url value='/pohangTp/common/fund/fund.do'/>"
	document.searchForm.submit();
}
</script>
<form name="pageForm" method="post">
   	 <input type="hidden" name="pageUnit"  value="<c:out value='${searchVO.pageUnit}'/>">
	<input type="hidden" name="pageIndex"  value="<c:out value='${searchVO.pageIndex}'/>">
	<input type="hidden" name="searchCondition"  value="<c:out value='${searchVO.searchCondition}'/>">
	<input type="hidden" name="searchKeyword"  value="<c:out value='${searchVO.searchKeyword}'/>">
	<input type="hidden" name="approState"  value="<c:out value='${searchVO.approState}'/>">
</form>
<form name="subForm" method="post">
<input type="hidden" name="approKey">
<input type="hidden" name="approState">
</form>
<form name="approForm" method="post">
<input type="hidden" name="approKey">
<input type="hidden" name="esntlId">
<input type="hidden" name="pageGbn" value="1">
</form>

  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>전표목록</h2>
      <div class="rbtn"></div>
    </div>
	    <div class="topbtngroup">
	    	<form name="searchForm" method="post">
	    		<input type="hidden" name="pageUnit"  value="<c:out value='${searchVO.pageUnit}'/>">
				<input type="hidden" name="pageIndex"  value="<c:out value='${searchVO.pageIndex}'/>">
              <!-- 여러건 처리위한 버튼
				<div class="fr">
   	 		  		 <button type="button" class="btn" onClick=""></button>
   	 			</div> 
   	 			 여러건 처리위한 버튼-->
		    	<div class="fl">
		    		<select class="selectText width100" name="approState">
		    			<option value="0" <c:if test="${searchVO.approState eq '0' }">selected="selected"</c:if>>미상신</option>
		    			<!-- <option value="">상신</option> -->
		    			<option value="1" <c:if test="${searchVO.approState eq '1' }">selected="selected"</c:if>>결제완료</option>
		    		</select>
		    		<select class="selectText width100" name="searchCondition">
		    			<option value="0" <c:if test="${searchVO.searchCondition eq '0' }">selected="selected"</c:if>>선택</option>
		    			<option value="1" <c:if test="${searchVO.searchCondition eq '1' }">selected="selected"</c:if>>제목</option>
		    			<option value="2" <c:if test="${searchVO.searchCondition eq '2' }">selected="selected"</c:if>>전표작성사원명</option>
		    			<option value="3" <c:if test="${searchVO.searchCondition eq '3' }">selected="selected"</c:if>>담당자명</option>
		    		</select>
		    		<input type="text" class="inputText width200" name="searchKeyword" value="${searchVO.searchKeyword}" placeholder="검색어 입력"/>
			      <button type="button" class="btn" onclick="javascript:fnSearch();">검색</button>
		    	</div>
	    	 </form>	
	    </div> 
    <div class="subcontents top110 calc160">
      <table class="tablelist">
     <colgroup>
       <col class="width60">
      <%--  <col class="width70"> --%>
       <col class="width80">
       <col class="width170">
       <col class="width70">
       <col class="width70">
       <col class="width70">
     </colgroup>
     <thead>
       <tr>
       	 <th>No</th>
 <!--       	 <th>선택</th> -->
         <th>상태</th>
         <th>제목</th>
         <th>전표작성사원명</th>
         <th>상신요청일</th>
         <th>담당자명</th>
       </tr> 
     </thead>
     <tbody>
     <c:forEach var="result" items="${resultList}" varStatus="status">
     	<tr>     		
     		<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" /></td>
     		<!-- <td><input type="checkBox"></td> -->
     		<td>
     			<c:forEach var="codes" items="${codes }" varStatus="status">
     				<c:if test="${result.approState eq codes.code }">
     					<c:out value="${codes.codeNm }"/>
     				</c:if>
     			</c:forEach>   			
     		</td>
     		<td><a href="javascript:fn_GoDetail('<c:out value='${result.approKey}'/>','<c:out value='${result.approState}'/>')"><c:out value="${result.subject}"/></a></td>
     		<td><c:out value="${result.userNm}"/></td>
     		<td><fmt:formatDate  value="${result.upDate}" pattern="yyyy-MM-dd"/></td>
     		<td>
     			<c:choose>
     				<c:when test="${not empty result.mngNm  }">
     					<c:out value="${result.mngNm }"/>
     				</c:when>
     				<c:otherwise>
     					<button type="button" class="btn" onclick="javascript:fncFormAddUser('<c:out value='${result.approKey}'/>');">선택</button>
     				</c:otherwise>
     			</c:choose>
     		</td>
     		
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
  