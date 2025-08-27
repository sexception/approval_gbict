<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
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
  * @Class Name  : efdCertificateView.jsp
  * @Description : efdCertificateView 화면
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

<script type="text/javascript" src="<c:url value='/js/hwpApi.js'/>"></script>

<script type="text/javaScript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	jQuery(function() {
	});
	
	/* ********************************************************
	 * 수정화면으로  바로가기
	 ******************************************************** */
	function fnModify(id){
		document.certificateVO.action = "<c:url value='/efd/receive/CertificateRegistView.do'/>";
		document.certificateVO.cfcId.value = id;
		document.certificateVO.submit();
	}
	
	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fnList(){
		document.certificateVO.action = "<c:url value='/efd/receive/CertificateList.do'/>";
		document.certificateVO.submit();
	}
	/* ********************************************************
	* 증명서발급신청 삭제 처리
	******************************************************** */
	function fncDelCertificate(id) {
		if( confirm("삭제하시겠습니까?") ) {
			document.certificateVO.action = "<c:url value='/efd/receive/deleteCertificate.do'/>"
			document.certificateVO.cfcId.value = id;
			document.certificateVO.submit();
		}
	}
	
	/* ********************************************************
	* 한글 문서 로그
	******************************************************** */
	var isHwpLoad = false;
	function fncPrintHwp(cnsulId) {
// 		if (confirm("프린터에 인쇄하시겠습니까?")) {
		if( isHwpLoad == false ) {
			fncHwpFileOpenPrint(cnsulId);
			isHwpLoad = true;
		} else {
			callBackHwpFileOpen();
		}
// 		}
	}
	
	/* ********************************************************
	* 증명서 인쇄 처리
	******************************************************** */
	function callBackHwpFileOpen() {
// 		var dact = vHwpCtrl.CreateAction("Print");
// 		var dset = dact.CreateSet();
// 		dact.GetDefault(dset);
// 		dset.SetItem("Device", 0); // 0 : Printer
// 		dset.SetItem("NumCopy", 1);	// 인쇄매수
// 		if (dact.Execute(dset)) {
// 			alert("인쇄하였습니다.");
// 			/* var pUrl = "<c:url value='/efd/receive/CertificatePrintToJson.do'/>";
// 			var cfcId = document.certificateVO.cfcId.value;
// 			jQuery.post(pUrl, {cfcId : cfcId, printAt: 'Y'}, function(data) {
// 				location.reload();
// 			}); */
// 		} else {
// 			alert("인쇄 실패");
// 		}
		
		// 인쇄 다이얼로그로 인쇄
		var dact = vHwpCtrl.CreateAction("Print");
		var dset = dact.CreateSet();
		dact.GetDefault(dset);
		dset.SetItem("Device", 0); // 0 : Printer
		dset.SetItem("NumCopy", 1);	// 인쇄매수
		if( dact.PopupDialog(dset) == 1 ) {
			if( dact.Execute(dset) ) {
				if ( vHwpCtrl.IsPreviewMode ) {	// 미리보기
					alert("미리보기 기능은 지원하지 않습니다.");
					vHwpCtrl.PreviewCommand(10);
				} else {
					alert("인쇄하였습니다.");
					var pUrl = "<c:url value='/efd/receive/CertificatePrintToJson.do'/>";
					var cfcId = document.certificateVO.cfcId.value;
					jQuery.post(pUrl, {cfcId : cfcId, printAt: 'Y'}, function(data) {
						location.reload();
					});
				}
			} else {
				alert("인쇄 실패");
			};
		};
	}
	
	/* ********************************************************
	 * 첨부파일 다운로드
	 ******************************************************** */
	function fn_egov_downFile(atchFileId, fileSn){
		window.open("<c:url value='/cmm/fms/PortalFileDown.do?atchFileId="+atchFileId+"&fileSn="+fileSn+"'/>");
	}
</script>

<!-- 컨텐츠영역 -->
<form name="certificateVO" method="post">
	<input type="hidden" name="searchCondition" value="${certificateVO.searchCondition }"/>
	<input type="hidden" name="searchKeyword" value="${certificateVO.searchKeyword }"/>
	<input type="hidden" name="pageIndex" value="${certificateVO.pageIndex }"/>
	<input type="hidden" name="cfcId" value="${result.cfcId }"/>
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>증명서발급신청</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
      	<div class="fl">
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fnList();">목록</button>
      	</div>
		<div class="fr">
			<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('K') > -1 or result.regId eq user.uniqId }">
				<c:choose>
					<c:when test="${empty result.cnsulId }">
						<button type="button" class="btn_search width50 bgcolor13" onClick="fnModify('${result.cfcId}');">수정</button>
						<button type="button" class="btn_search width50 bgcolor13" onClick="fncDelCertificate('${result.cfcId}');">삭제</button>
					</c:when>
					<c:when test="${empty result.cnsulSttus or result.cnsulSttus eq '01' or result.cnsulSttus eq '03'  }">
						<button type="button" class="btn_search width50 bgcolor13" onClick="fncDelCertificate('${result.cfcId}');">삭제</button>
					</c:when>
				</c:choose>
				<c:if test="${result.cnsulSttus eq 04 and result.printAt eq 'N'}">
					<button type="button" class="btn_search width50 bgcolor13" onClick="fncPrintHwp('${result.cnsulId}');">출력</button>
				</c:if>
				<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('K') > -1 }">
					<c:forEach var="item" items="${result.historyList }" varStatus="index">
						<c:if test="${index.count eq result.historyList.size()}">
							<button type="button" class="btn_search width120 bgcolor13" onclick="fn_egov_downFile('${item.HWP_FILE_ID }','${item.HWP_FILE_SN }');">문서다운로드</button>
						</c:if>
					</c:forEach>
				</c:if>
			</c:if>
      	</div>
	</div>
	<div class="subcontents">
		<table class="table_view">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>증명서 종류</th>
					<td colspan="3">
						<c:if test="${result.gubun eq 'A' }">재직증명서</c:if>
						<c:if test="${result.gubun eq 'B' }">경력증명서</c:if>
						<c:if test="${result.gubun eq 'C' }">위임장</c:if>
					</td>
				</tr>
				<tr>
					<th>근무부서</th>
					<td>${result.orgnztNm }</td>
					<th>직책</th>
					<td>${result.rspofcNm }</td>
				</tr>
				<tr>
					<th>제출처</th>
					<td colspan="3">
						${result.submissionPlace}
					</td>
				</tr>
				<tr>
					<th>성명</th>
					<td>${result.cfcName }</td>
					<th>생년월일</th>
					<td>${result.birth }</td>
				</tr>
				<tr>
					<th>주소</th>
					<td colspan="3">${result.adres }</td>
				</tr>
				<tr>
					<th>입사일</th>
					<td>${result.inDate }</td>
					<th>퇴사일</th>
					<td>${result.outDate }</td>
				</tr>
				<tr>
					<th>근무기간</th>
					<td>${result.cfcRange }</td>
					<th>용도</th>
					<td>${result.cfcUse }</td>
				</tr>
				<tr>
					<th>기타</th>
					<td colspan="3">${fn:replace(result.etc, crlf, '<br>')}</td>
				</tr>
			</tbody>
		</table>
	</div>
<!-- 	<div class="bottombtngroup"> -->
<!--       	<div class="fl"> -->
<!--         	<button type="button" class="btn" onClick="fnList();">목록</button> -->
<!--       	</div> -->
<!-- 		<div class="fr"> -->
<%-- 			<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('K') > -1 or result.regId eq user.uniqId }"> --%>
<%-- 				<c:choose> --%>
<%-- 					<c:when test="${empty result.cnsulId }"> --%>
<%-- 						<button type="button" class="btn" onClick="fnModify('${result.cfcId}');">수정</button> --%>
<%-- 						<button type="button" class="btn" onClick="fncDelCertificate('${result.cfcId}');">삭제</button> --%>
<%-- 					</c:when> --%>
<%-- 					<c:when test="${empty result.cnsulSttus or result.cnsulSttus eq '01' or result.cnsulSttus eq '03'  }"> --%>
<%-- 						<button type="button" class="btn" onClick="fncDelCertificate('${result.cfcId}');">삭제</button> --%>
<%-- 					</c:when> --%>
<%-- 				</c:choose> --%>
<%-- 				<c:if test="${result.cnsulSttus eq 04 and result.printAt eq 'N'}"> --%>
<%-- 					<button type="button" class="btn" onClick="fncPrintHwp('${result.cnsulId}');">출력</button> --%>
<%-- 				</c:if> --%>
<%-- 				<c:if test="${user.author.indexOf('A') > -1 or user.author.indexOf('K') > -1 }"> --%>
<%-- 					<c:forEach var="item" items="${result.historyList }" varStatus="index"> --%>
<%-- 						<c:if test="${index.count eq result.historyList.size()}"> --%>
<%-- 							<button type="button" class="btn" onclick="fn_egov_downFile('${item.HWP_FILE_ID }','${item.HWP_FILE_SN }');">문서다운로드</button> --%>
<%-- 						</c:if> --%>
<%-- 					</c:forEach> --%>
<%-- 				</c:if> --%>
<%-- 			</c:if> --%>
<!--       	</div> -->
<!--     </div> -->
</div>
</form>
<form name="cnsulVO">
	<div id="write_Area" style="display:none;"></div>
</form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />