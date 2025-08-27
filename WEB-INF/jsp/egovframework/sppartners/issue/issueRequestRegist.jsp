<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<%
 /**
  * @Class Name  : issueRequestRegist.jsp
  * @Description : issueRequestRegist 화면
  * @Modification Information
  * @
  * @  수정일       수정자                   수정내용
  * @ -------      --------    ---------------------------
  * @ 2016.10.27  	임종호                  최초 생성
  *
  *  @author 임종호
  *  @since 2016.10.27
  *  @version 1.0
  *  @see
  *
  */
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />
		
<script type="text/javaScript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	jQuery(function() {
		/* 입력값 체크 */
		$('.onlyNumber').keyup(function() {
			var pattern = /^[0-9]+$/; // 숫자만 입력 가능
			var val = $(this).val();
			var result = '';
			for (var i = 0, n = val.length; i < n; i++) {
				var ch = val.charAt(i);
				if (pattern.test(ch)) {
					result += ch;
				} 
			}
			$(this).val(result);
		});
	});
	
	/* ********************************************************
	* 저장처리화면
	******************************************************** */
	function fn_regist(form) {
		if(confirm("<spring:message code="common.save.msg" />")){
			if( form.reqCnt.value == "" ) {
				alert("신청 개수를 입력해 주세요.");
			} else {
				form.action = "<c:url value='/issue/IssueRequestRegist.do'/>";
				form.submit();
			}
		}
	}
	
	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fn_list(){
		document.issueRequestVO.action = "<c:url value='/issue/IssueRequestList.do'/>";
		document.issueRequestVO.submit();
// 		location.href= "<c:url value='/issue/IssueRequestList.do'/>";
	}
	
	/* ********************************************************
	* 삭제
	******************************************************** */
	function fncDelIssueRequest(reqId) {
		if( confirm("삭제하시겠습니까?") ) {
			var url = "<c:url value='/issue/DeleteIssueRequest.do'/>";
			var param = {
				reqId: reqId	
			};
			$.post(url, param, function(data) {
				alert('삭제되었습니다.');
				fn_list();
			});
		}
	}
	
</script>

<!-- 컨텐츠영역 -->
<form:form commandName="issueRequestVO" name="issueRequestVO" method="post">
	<form:hidden path="searchCondition"/>
	<form:hidden path="searchKeyword"/>
	<form:hidden path="pageIndex"/>
	<form:hidden path="reqId"/>
	<form:hidden path="codeGb"/>
	<input type="hidden" name="reqSttus" value="02"/>
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>
			<c:choose>
				<c:when test="${issueRequestVO.codeGb eq 'SER' }">
					신청(인감,등본)
				</c:when>
				<c:otherwise>
					신청(기념품)
				</c:otherwise>
			</c:choose>
		</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="fn_list();">목록</button>
      	</div>
      	<div class="fr">
      		<c:choose>
      			<c:when test="${empty issueRequestVO.reqId }">
      				<button type="button" class="btn" onClick="fn_regist(document.issueRequestVO);">신청</button>
      			</c:when>
      			<c:otherwise>
      				<c:if test="${(user.author.indexOf('A') > -1 or user.author.indexOf('N') > -1 or user.author.indexOf('P') > -1 or user.uniqId eq issueRequestVO.requester) and issueRequestVO.reqSttus eq 02 }">
      					<button type="button" class="btn" onClick="fn_regist(document.issueRequestVO);">수정신청</button>
      					<button type="button" class="btn" onClick="fncDelIssueRequest('${issueRequestVO.reqId}');">삭제</button>
      				</c:if>
      				<c:if test="${(user.author.indexOf('A') > -1 or user.author.indexOf('N') > -1 or user.author.indexOf('P') > -1 or user.uniqId eq issueRequestVO.requester) and issueRequestVO.reqSttus eq 03 }">
      					<button type="button" class="btn" onClick="fncDelIssueRequest('${issueRequestVO.reqId}');">삭제</button>
      				</c:if>
      			</c:otherwise>
      		</c:choose>
      	</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>신청 종류<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<select id="issueId" name="issueId" class="selectText" <c:if test="${issueRequestVO.reqSttus eq 04 or issueRequestVO.reqSttus eq 03}">disabled</c:if>>
							<c:forEach var="item" items="${issueList }">
								<option value="${item.issueId }" <c:if test="${issueRequestVO.issueId eq item.issueId }">selected</c:if>>${item.issueNm }</option>
							</c:forEach>
						</select>
					</td>
				</tr>
				<tr>
					<th>신청 개수<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<c:if test="${issueRequestVO.reqSttus eq 04 or issueRequestVO.reqSttus eq 03}">
							<input type="text" id="reqCnt" name="reqCnt" value="${issueRequestVO.reqCnt }" title="신청개수" size="300" maxlength="300" class="inputText width100 onlyNumber" disabled/>
							<div><form:errors path="reqCnt"/></div>
						</c:if>
						<c:if test="${empty issueRequestVO.reqSttus or issueRequestVO.reqSttus eq 02 }">
							<form:input id="reqCnt" path="reqCnt" title="신청개수" size="300" maxlength="300" class="inputText width100 onlyNumber" />
							<div><form:errors path="reqCnt"/></div>
						</c:if>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
</div>
</form:form>
<!-- 컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />