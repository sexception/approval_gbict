<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%@ page import="org.springframework.web.context.WebApplicationContext"%>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils"%>
<%@ page import="egovframework.com.sppartners.adb.service.AdbUserService"%>
<%@ page import="egovframework.com.sppartners.adb.vo.AdbCts"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<% pageContext.setAttribute("crlf", "\r\n"); %>

<%
 /**
  * @Class Name  : efdOdRequestView.jsp
  * @Description : efdOdRequestView 화면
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

  /**
  * 임시방편으로 JSP에서 겸직자 정보를 불러와서 한명만 보이도록 처리 (추후에 겸직자가2명이상일경우에는 고려해서 다시 소스를 반영해야함)
  */
  LoginVO loginVO = (LoginVO) session.getAttribute("loginVO");

  ServletContext servletContext = this.getServletContext();
  WebApplicationContext wac = WebApplicationContextUtils.getRequiredWebApplicationContext(servletContext);
  AdbUserService adbUserService = (AdbUserService) wac.getBean("adbUserService");

  AdbCts adbCts = new AdbCts();
  adbCts.setEsntlId(loginVO.getUniqId());
  List<AdbCts> list = adbUserService.selectAdbCtsList(adbCts);
  String ctsId = "";
  if (list.size() > 0) {
	  for(int i = 0; i < list.size(); i++) {
		  ctsId += (list.get(i).getCtsEsntlId() + ",");
	  }
  }
  pageContext.setAttribute("ctsId", ctsId);
%>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javaScript" language="javascript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	jQuery(function() {
	});

	/* ********************************************************
	 * 수정화면으로  바로가기
	 ******************************************************** */
	function fnModify(id){
		document.odRequestVO.action = "<c:url value='/efd/receive/OdRequestRegistView.do'/>";
		document.odRequestVO.odrId.value = id;
		document.odRequestVO.submit();
	}

	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fnList(){
		document.odRequestVO.action = "<c:url value='/efd/receive/OdRequestList.do'/>";
		document.odRequestVO.submit();
	}
	/* ********************************************************
	* 공문시행 처리
	******************************************************** */
	function fncEnforce() {
		document.cnsulVO.action = "<c:url value='/efd/receive/EnforceView.do'/>"
		document.cnsulVO.submit();
	}
	/* ********************************************************
	* 공문접수 삭제 처리
	******************************************************** */
	function fncDelOdRequest() {
		if( confirm("삭제하시겠습니까?") ) {
			document.cnsulVO.action = "<c:url value='/efd/receive/deleteOdRequest.do'/>"
			document.cnsulVO.submit();
		}
	}
</script>
<form name="cnsulVO" method="post">
	<input type="hidden" name="cnsulId" value="${result.odrCnsulId }" />
	<input type="hidden" name="odrId" value="${result.odrId }" />
</form>

<!-- 컨텐츠영역 -->
<form name="odRequestVO" method="post">
	<input type="hidden" name="searchCondition" value="${odRequestVO.searchCondition }"/>
	<input type="hidden" name="searchKeyword" value="${odRequestVO.searchKeyword }"/>
	<input type="hidden" name="pageIndex" value="${odRequestVO.pageIndex }"/>
	<input type="hidden" name="odrId" />

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공문접수신청</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
      	<div class="fl">
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fnList();">목록</button>
      	</div>
		<div class="fr">
			<%-- <c:out value="[1234]${ctsList.get(0).ctsEsntlId}"></c:out> --%>
			<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('I') > -1 or (result.chargerId eq user.uniqId or fn:indexOf(ctsId,result.chargerId) > 0 )}">
				<c:choose>
					<c:when test="${empty result.odrCnsulId }">
						<button type="button" class="btn_search width50 bgcolor13" onClick="fnModify('${result.odrId}');">수정</button>
						<button type="button" class="btn_search width50 bgcolor13" onClick="fncDelOdRequest();">삭제</button>
					</c:when>
					<c:when test="${empty result.odrCnsulSttus or result.odrCnsulSttus eq '01' or result.odrCnsulSttus eq '03' }">
						<button type="button" class="btn_search width50 bgcolor13" onClick="fncDelOdRequest();">삭제</button>
					</c:when>
				</c:choose>
				<c:if test="${result.odrCnsulSttus eq 04 && empty result.cnsulId }">
					<button type="button" class="btn_search width50 bgcolor13" onClick="fncEnforce();">시행</button>
				</c:if>
			</c:if>
      	</div>
	</div>
	<div class="subcontents restart_contents_wrap_2">
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td>${result.odSj }</td>
				</tr>
				<tr>
					<th>접수일자</th>
					<td>${result.rceptDate }</td>
				</tr>
				<tr>
					<th>보낸기관명</th>
					<td>${result.sendNm }</td>
				</tr>
				<tr>
					<th>문서번호</th>
					<td>${result.sendDocNo }</td>
				</tr>
				<tr>
					<th>발신일</th>
					<td>${result.sendDate }</td>
				</tr>
				<tr>
					<th>담당자</th>
					<td>${result.chargerNm }</td>
				</tr>
				<tr>
					<th>공문내용</th>
					<td>${fn:replace(result.odCn, crlf, '<br>')}</td>
				</tr>
				<tr>
					<th>특이사항</th>
					<td>${fn:replace(result.etc, crlf, '<br>')}</td>
				</tr>
				<tr>
					<th>붙임</th>
					<td>${fn:replace(result.attachNm, crlf, '<br>')}</td>
				</tr>
			</tbody>
		</table>
		<!-- 첨부화일 업로드를 위한 Start -->
		<div class="space20"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${result.atchFileId}" />
					<c:param name="param_noTitle" value="Y" />
				</c:import>
			</tbody>
		</table>
		<!-- 첨부화일 업로드를 위한 End -->
	</div>
<!-- 	<div class="bottombtngroup"> -->
<!--       	<div class="fl"> -->
<!--         	<button type="button" class="btn" onClick="fnList();">목록</button> -->
<!--       	</div> -->
<!-- 		<div class="fr"> -->
<%-- 			<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('I') > -1 or result.chargerId eq user.uniqId }"> --%>
<%-- 				<c:choose> --%>
<%-- 					<c:when test="${empty result.odrCnsulId }"> --%>
<%-- 						<button type="button" class="btn" onClick="fnModify('${result.odrId}');">수정</button> --%>
<!-- 						<button type="button" class="btn" onClick="fncDelOdRequest();">삭제</button> -->
<%-- 					</c:when> --%>
<%-- 					<c:when test="${empty result.odrCnsulSttus or result.odrCnsulSttus eq '01' or result.odrCnsulSttus eq '03' }"> --%>
<!-- 						<button type="button" class="btn" onClick="fncDelOdRequest();">삭제</button> -->
<%-- 					</c:when> --%>
<%-- 				</c:choose> --%>
<%-- 				<c:if test="${result.odrCnsulSttus eq 04 && empty result.cnsulId }"> --%>
<!-- 					<button type="button" class="btn" onClick="fncEnforce();">시행</button> -->
<%-- 				</c:if> --%>
<%-- 			</c:if> --%>
<!--       	</div> -->
<!--     </div> -->
</div>
</form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />