<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu07" />
<script>
function fn_egov_select_noticeList(pageNo) {
	document.pageForm.pageIndex.value = pageNo;
	document.pageForm.action = "<c:url value='/pohangTp/common/fund/fundApproval.do'/>";
	document.pageForm.submit();
}
function fn_GoDetail(key,state){	
	document.subForm.approKey.value = key;
	document.subForm.approState.value = state;
	document.subForm.action = "<c:url value='/pohangTp/common/fund/fundApprovalDetail.do'/>";
	document.subForm.submit(); 
}
function fnSearch(){
	document.searchForm.action="<c:url value='/pohangTp/common/fund/fundApproval.do'/>"
	document.searchForm.submit();
}
/* ********************************************************
 * 전표관리 기안연계
 ******************************************************** */
function fn_goApproval() {
	var approKeys = $('[name=approKey]').val().split(",");

	if (approKeys.length <= 10) {
		var dom = '<input type="hidden" name="formTyNm" value="전표관리양식" />';
		jQuery('form[name="subForm"]').append(dom);
		
		document.subForm.action = "<c:url value='/efd/draft/DraftingTargetRegistView.do' />";
		document.subForm.submit();
	} else {
		alert("전표관리는 10개 이상 선택 할 수 없습니다.");
		return false;
	}
	
}
/* ********************************************************
 * 체크박스 클릭 처리 
 ******************************************************** */
function fncCheckBox(checkbox) {
	var approKey = jQuery('input[name="approKey"]');
	
	var _chkValue = checkbox.value;

	if (checkbox.checked == true) {
		approKey.val(approKey.val() + "," + _chkValue);
	} else {
		approKey.val(approKey.val().replace(_chkValue, ''));
	}
	fncSubStrComma(approKey);
}
/* ********************************************************
 * 콤마 처리 
 ******************************************************** */
function fncSubStrComma(obj) {
	var _arr = obj.val().split(',');
	var _txt = "";
	for (var i = 0; i < _arr.length; i++) {
		if (_arr[i] != "") {
			_txt += _arr[i];
			_txt += ",";
		}
	}
	obj.val(_txt.substr(0, _txt.length - 1));
	
	/* for (var i = 0; i < _arr.length; i++) {
		if (_arr[i] != "") {
			if (i == 1) {
				_txt += _arr[i];
			} else {
				_txt += _arr[i];
				_txt += "','";
			}
		}
	}
	obj.val(_txt.substr(0, _txt.length)); */
}
</script>

<form name="pageForm" method="post">
   	 <input type="hidden" name="pageUnit"  value="<c:out value='${tbLocalfundDefaultVO.pageUnit}'/>">
	<input type="hidden" name="pageIndex"  value="<c:out value='${tbLocalfundDefaultVO.pageIndex}'/>">
	<input type="hidden" name="searchCondition"  value="<c:out value='${tbLocalfundDefaultVO.searchCondition}'/>">
	<input type="hidden" name="searchKeyword"  value="<c:out value='${tbLocalfundDefaultVO.searchKeyword}'/>">
</form>
<form name="subForm" method="post">
	<input type="hidden" name="approKey" value="${result.approKey}">
	<input type="hidden" name="approState" value="${result.approState}">
  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>전표결재</h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
   	 	<div class="fl">
   	 		   <button type="button" class="btn" onClick="javascript:fn_goApproval()">묶음 상신</button>
   	 	</div>
   	 	<form name="searchForm" method="post">
	    	<div class="fr">
	    		<select class="selectText width100" name="searchCondition">
	    			<option value="0" <c:if test="${tbLocalfundDefaultVO.searchCondition eq '0' }"> selected="selected"</c:if>>선택</option>
	    			<option value="1" <c:if test="${tbLocalfundDefaultVO.searchCondition eq '1' }">selected="selected"</c:if>>상태</option>
	    			<option value="2" <c:if test="${tbLocalfundDefaultVO.searchCondition eq '2' }">selected="selected"</c:if>>제목</option>
	    		</select>		
	    		<input type="text" class="inputText width200" name="searchKeyword" value="<c:out value='${tbLocalfundDefaultVO.searchKeyword}'/>" placeholder="검색어 입력"/>
		      <button type="button" class="btn" onclick="javascript:fnSearch();">검색</button>
	    	</div>
    	</form>
    </div>
    <div class="subcontents top110 calc160">
      <table class="tablelist">
     <colgroup>
       <col class="widthauto">
       <col class="widthauto">
       <col class="widthauto">
       <col class="widthauto">
       <col class="widthauto">
       <col class="widthauto">
     </colgroup>
     <thead>
       <tr>
       	 <th>No</th>
         <th>선택</th>
         <th>상태</th>
         <th>제목</th>
         <th>결제상신일</th>
       </tr> 
     </thead>
     <tbody>
     	<c:forEach var="result" items="${resultList}" varStatus="status">
     	<tr>
     		<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" /></td>
     		<td>
     			<c:choose>
     				<c:when test="${result.approState eq 02}">
     					<input type="checkbox" name="checkbox" value="${result.approKey}" onclick="fncCheckBox(this);"/>
     				</c:when>
     				<c:otherwise>
     					<input type="checkbox" disabled="disabled"/>
     				</c:otherwise>
     			</c:choose>
     			
     		</td>
     		<td>
     			<c:forEach var="codes" items="${codes }" varStatus="status">
     				<c:if test="${result.approState eq codes.code }">
     					<c:out value="${codes.codeNm }"/>
     				</c:if>
     			</c:forEach>   
     		</td>
     		<td><a href="javascript:fn_GoDetail('<c:out value='${result.approKey}'/>','<c:out value='${result.approState}'/>')"><c:out value="${result.subject}"/></a></td>
     		<td><c:out value="${result.upDate}"/></td>  		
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
</form>
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
  