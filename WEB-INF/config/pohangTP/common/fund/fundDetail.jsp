<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu07" />
<script>
function fn_goList(){
	document.approForm.action="<c:url value='/pohangTp/common/fund/fund.do'/>"
	document.approForm.submit();
}

function fncFormAddUser(key) {
	 var pUrl = "<c:url value='/pohangTp/common/fund/userPopup.do?approKey="+key+"'/>";
	window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no'); 
}
function fncFormAddUserCallback(returnValue) {
	var result = jQuery.parseJSON(returnValue);
	if(!confirm("선택된 담당자를 지정하시겠습니까?")){
		return;
	}
	/* alert(result[0].userId +"-"+result[0].userNm+"-"+result[0].deptNm+"-"+result[0].approKey); */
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
</script>
<form name="approForm" method="post">
<input type="hidden" name="approKey">
<input type="hidden" name="esntlId">
<input type="hidden" name="pageGbn" value="2">
</form>
  <!-- 컨텐츠영역 -->
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2>전표목록</h2>
      <div class="rbtn"></div>
    </div>
    
    <div class="subcontents top110 calc160">
     <table class="tableview">
      <colgroup>
      <col class="width200">
      <col class="widthauto">
      <col class="width200">
      <col class="widthauto">
      </colgroup>
      <tbody>   
        <tr>
          <th>담당자</th>
          <c:choose>
          	<c:when test="${not empty mngNm }">
          		<td><c:out value="${mngNm }"/></td>
          	</c:when>
          	<c:otherwise>
          		<td>미지정<button onclick="fncFormAddUser('<c:out value='${fundVO.approKey}'/>');">선택</button></td>
          	</c:otherwise>
          </c:choose>     
          <th>상태</th>
          <td>
          	<c:forEach var="codes" items="${codes }" varStatus="status">
     				<c:if test="${fundVO.approState eq codes.code }">
     					<c:out value="${codes.codeNm }"/>
     				</c:if>
     			</c:forEach>  </td>
        </tr>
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
	          <td rowspan="2"><c:out value="${result.acctCd }"/><br> <c:out value="${result.acctNm }"/></td>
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
    
     </div>
     
     <div class="bottombtngroup">
     	<button type="button" class="btn" onclick="javascript:fn_goList();">목록</button>
    </div>
  </div>
  <!-- //컨텐츠영역 -->
  
  <c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
  