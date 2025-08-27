<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu07" />
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>
<script>
jQuery(function() {
	// 첨부파일
	var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
	multi_selector.addElement(document.getElementById('egovComFileUploader'));
});
function fn_goList(){
	document.returnForm.action="<c:url value='/pohangTp/common/fund/fundApproval.do'/>"
	document.returnForm.submit();
}
function fn_save(){
	if(!confirm("저장 하시겠습니까?")){
		return;
	}
	document.subForm.action="<c:url value='/pohangTp/common/fund/fundApprovalSave.do'/>"
	document.subForm.submit();
}
function fn_return(){
	if(!confirm("반환 하시겠습니까?")){
		return;
	}
	document.subForm.action="<c:url value='/pohangTp/common/fund/fundMngDelete.do'/>"
	document.subForm.submit();
}
function fn_submit(){
	if(!confirm("상신 하시겠습니까?")){
		return;
	}
	document.subForm.action="<c:url value='/pohangTp/common/fund/fundApprovalSubmit.do'/>"
	document.subForm.submit();
}

</script>
  <!-- 컨텐츠영역 -->
  <form name="returnForm" method="post">
  	
  </form>
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>전표결재</h2>
      <div class="rbtn"></div>
    </div>
    
    <div class="subcontents top110 calc160">
    <form:form commandName="subForm" name="subForm" method="post" enctype="multipart/form-data">
    <input type="hidden" name="approKey" value="<c:out value='${fundVO.approKey }'/>">
     <table class="tableview">
      <colgroup>
      <col class="width200">
      <col class="widthauto">
      <col class="width200">
      <col class="widthauto">
      </colgroup>
      <tbody>   
        <tr>
          <th>제목</th>
          <td colspan="3"><c:out value="${fundVO.subject }"/></td>
          
        </tr>
      </tbody>
    </table>
    <div class="space10"></div>
    <table class="tablewriteline">
      <colgroup>
      <col class="width200">
      <col class="widthauto">
      <col class="widthauto">
      <col class="widthauto">
      <col class="width200">
      <col class="width200">
      </colgroup>
      <thead>
        <tr>
          <th>코드</th>
          <th>거래처</th>
          <th>부서 프로젝트 관리번호</th>
          <th>처리구분</th>
          <th colspan="2">금액</th>
        </tr>
        <tr>
        	<th>계정과목</th>
        	<th colspan="3">적요</th>
        	<th>차변</th>
        	<th>대변</th>
        </tr>
      </thead>
      <tbody>
      	<c:forEach var="result" items="${resultDetail }" varStatus="status">
	        <tr>
	          <td rowspan="2"><c:out value="${result.acctCd }"/><br><c:out value="${result.acctNm }"/></td>
	          <td><c:out value="${result.trNm }"/></td>
	          <td>
	          	<c:if test="${result.deptcdTy eq 'C1' }"><c:out value="${result.deptNm }"/></c:if>
	          	<c:if test="${result.pjtcdTy eq 'D1' }"><c:out value="${result.pjtNm }"/></c:if>
	          	<c:if test="${result.ctnbTy eq 'EA' }"><c:out value="${result.ctNb }"/></c:if>
	          </td>
	          <td><c:if test="${result.dealTy eq 'K1' }"><c:out value="${result.dealNm }"/></c:if></td>
	          <td rowspan="2"><fmt:formatNumber value="${result.drAm }" type="number"/></td>
	          <td rowspan="2"><fmt:formatNumber value="${result.crAm }"  type="number"/></td>
	        </tr>
	        <tr>
	         <td colspan="3"><c:out value="${result.rmkDc }"/></td>
	        </tr>	       
        </c:forEach> 
      </tbody> 
      <tfoot>
      	<tr>
      		<td colspan="4">계</td>
      		<td><fmt:formatNumber value="${dr }" type="number"/></td>
      		<td><fmt:formatNumber value="${cr }" type="number"/></td>     		
      	</tr>
      </tfoot>
    </table>
    <div class="space30"></div>
     <h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>첨부파일</h3>
      <table class="tableview" id="atchFile">
      	<tr>
      		<th>첨부파일</th>
      		<td>
      			<input name="" id="egovComFileUploader" class="inputFile width300 atchFile" type="file">
      			 <div id="egovComFileList">
					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${tbLocalFund.atchFileId}" />
						<c:param name="param_sp" value="Y" />
					</c:import>
				</div>
      		</td>      		
      	</tr>
      </table>
		<input type="hidden" name="returnUrl" value="<c:url value='/pohangTp/common/fund/fundApprovalDetail.do?approKey=${tbLocalFund.approKey }'/>" >
	</form:form>    
     </div>
     
     <div class="bottombtngroup">
     	<div class="fl">
	    	<button type="button" class="btn" onclick="javascript:fn_goList();">목록</button>
	    </div>
	    <div class="fr">
	    	<button type="button" class="btn" onclick="javascript:fn_return();">반환</button>
	    	<button type="button" class="btn" onclick="javascript:fn_save();">저장</button>
	    	<button type="button" class="btn" onclick="javascript:fn_submit();">상신</button>
	    </div>
     <%--  <div class="pageNum">
      	<ul class="pagination pagination-sm">
			<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
		</ul>
      </div> --%>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
  
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
  