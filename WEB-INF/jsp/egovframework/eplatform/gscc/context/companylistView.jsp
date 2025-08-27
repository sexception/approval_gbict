<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />
<script>

	function fn_egov_searchList(pageNo) {
		document.frm.pageIndex.value = pageNo;
		document.frm.action = "<c:url value='/eplatform/gscc/context/companylist.do'/>";
		document.frm.submit();
	}
	
	function fn_startModify() {
		document.frm.pageIndex.value = 1;
		document.frm.action = "<c:url value='/eplatform/gscc/context/startModify.do'/>";
		document.frm.submit();
	}
	
	function fn_goDelete() {
		document.frm.pageIndex.value = 1;
		document.frm.action = "<c:url value='/eplatform/gscc/context/deleteCompany.do'/>";
		document.frm.submit();
	}
</script>
<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>기업편람</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
			<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">기업편람</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
	          <table class="tableview">
	            <colgroup>
	            <col class="width120">
	            <col class="width200">
	            <col class="width120">
	            <col class="width200">
	            </colgroup>
	            <tbody>
	              <tr>
	                <th>기업명</th>
	                <td colspan="3"><c:out value='${tbCompanyinfoVO.companynm}'/></td>
	              </tr>
	              <tr>
	                <th>대표자명</th>
	                <td><c:out value='${tbCompanyinfoVO.ceo}'/></td>
	                <th>설립일자</th>
	                <td>
	                	<fmt:parseDate var="sdate" value="${tbCompanyinfoVO.startdate}" pattern="yyyyMMdd" />
						<fmt:formatDate value="${sdate}" pattern="yyyy-MM-dd" />
	                </td>
	              </tr>
	              <tr>
	                <th>대표번호</th>
	                <td><c:out value='${tbCompanyinfoVO.firstTel}'/></td>
	                <th>대표팩스</th>
	                <td><c:out value='${tbCompanyinfoVO.fax}'/></td>
	              </tr>
	              <tr>
	                <th>주소</th>
	                <td colspan="3"><c:out value='${tbCompanyinfoVO.addr}'/></td>
	              </tr>
	              <tr>
	                <th>홈페이지</th>
	                <td colspan="3"><a href="<c:out value='${tbCompanyinfoVO.homepage}'/>" target="_blank"><c:out value='${tbCompanyinfoVO.homepage}'/></a></td>
	              </tr>
	              <tr>
	                <th>사업분야</th>
	                <td colspan="3"><c:out value='${tbCompanyinfoVO.business}'/></td>
	              </tr>
	            </tbody>
	          </table>
	          
	          
	          <form name="frm" method="post">
	          <input type="hidden" name="pageIndex">
	          <input type="hidden" name="companynm" value="<c:out value='${tbCompanyinfoVO.companynm}'/>">
	          <input type="hidden" name="ceo" value="<c:out value='${tbCompanyinfoVO.ceo}'/>">
	          <input type="hidden" name="startdate" value="<c:out value='${tbCompanyinfoVO.startdate}'/>">
	          <input type="hidden" name="cid" value="<c:out value='${tbCompanyinfoVO.cid}'/>">
	          </form>
	          <c:if test="${isAuth == true}">
	          <!-- 관리자일 경우 수정, 삭제 버튼 노출 -->
	          <div class="btngroup fleft">
	            <button type="button" class="btn01 bgcolor01" onClick="javascript:fn_goDelete();">삭제</button>
	            <button type="button" class="btn01 bgcolor01" onClick="javascript:fn_startModify();">수정</button>
	          </div>
	          <!-- 관리자일 경우 수정, 삭제 버튼 노출 -->
	          </c:if> 
	          <div class="btngroup fright">
	            <button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_searchList(1)">목록</button>
	          </div>
	          
	        </div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
