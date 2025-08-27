<%
 /**
  * @Class Name  : EgovComDamPersonalDetail.jsp
  * @Description : EgovComDamPersonalDetail 화면
  * @Modification Information
  * @
  * @  수정일             수정자                   수정내용
  * @ -------    --------    ---------------------------
  * @ 2010.08.17  박종선                  최초 생성
  *
  *  @author 공통서비스팀 
  *  @since 2010.05.01
  *  @version 1.0
  *  @see
  *  
  *  Copyright (C) 2009 by MOPAS  All right reserved.
  */
%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<% pageContext.setAttribute("crlf", "\r\n"); %>

<%
LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

pageContext.setAttribute("author", user.getAuthor());
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu03" />

<meta http-equiv="content-type" content="text/html; charset=utf-8">
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javaScript" language="javascript">
	/* ********************************************************
	 * 수정화면으로  바로가기
	 ******************************************************** */
	function fnModify(){
		var varForm			= document.all["Form"];
		varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalModifyView.do?knoListKind='/>"+${param.knoListKind};
		varForm.knoId.value = "${result.knoId}";
		varForm.submit();
	}
	/* ********************************************************
	 * 삭제 처리 함수 
	 ******************************************************** */
	function fnDelete(){
		if (confirm("<spring:message code="common.delete.msg" />")) {
			var varForm			= document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalRemove.do'/>";
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	//관리자 (지식공유 복구)
	function fnRecovry(){
		if (confirm("복구하시겠습니까?")) {
			var varForm			= document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalListRemove.do'/>";
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	//관리자 (지식공유 폐기)
	function fnKnoDsuse(){
		if (confirm("폐기하시겠습니까?")) {
			var varForm			= document.all["Form"];
			varForm.action      = "<c:url value='/dam/per/EgovComDamPersonalListDsuse.do'/>";
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	/* ********************************************************
	 * 지식 리플 처리 함수
	 ******************************************************** */
	//등록버튼클릭
	function fnKnoRepleInsert(){
		var varForm = document.all["Form"];
		varForm.action = '<c:url value="/dam/per/EgovComDamPersonalRepleRegist.do"/>';
		varForm.knoId.value = "${result.knoId}";
		varForm.submit();
	}
	//삭제버튼클릭
	function knoRepleRemove(knoRepleId , frstRegisterId){
		if(confirm("삭제하시겠습니까?")){
			var varForm = document.all["Form"];
			varForm.action = '<c:url value="/dam/per/EgovComDamPersonalRepleDelete.do?knoRepleId="/>'+knoRepleId+"&frstRegisterId="+frstRegisterId;
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	//수정버튼클릭
	function knoRepleUpdate(knoRepleId, frstRegisterNm, lastUpdusrPnttm,frstRegisterId, obj){
		var tr = jQuery(obj).closest('tr');
		var cn = tr.find('textarea').text();
		tr.empty().addClass('replywrite');
		var dom = 
				'<th>답변</th>'
				+ '<td colspan="2" ><textarea name="knoRepleCn1" class="textArea height100" style="width: calc(100% - 100px)">'+cn+'</textarea>'
				+ '<button onclick="javascript:updateSave(\''+ knoRepleId +'\', \''+ frstRegisterNm + '\', \'' + lastUpdusrPnttm +'\',\'' +frstRegisterId+ '\', this)" type="button" class="btn">저장</button>'
				+ '<button onclick="javascript:updateCancel(\''+ knoRepleId +'\', \''+ frstRegisterNm + '\', \'' + lastUpdusrPnttm +'\',\'' +frstRegisterId+ '\', this)" type="button" class="btn">취소</button></td>';
		tr.append(dom);
	}
	//수정 버튼 > 저장 버튼클릭
	function updateSave(knoRepleId, frstRegisterNm, lastUpdusrPnttm, frstRegisterId,obj) {
		var tr = jQuery(obj).closest('tr');
		var cn = tr.find('textarea').val();
		var url = "<c:url value='/dam/per/EgovComDamPersonalRepleUpdate.do'/>";
		var frm = jQuery('form[name="commentForm"]');
		frm.find('input[name="knoRepleId"]').val(knoRepleId);
		frm.find('textarea[name="knoRepleCn"]').val(cn);
		var param = frm.serialize();
		jQuery.post(url, param, function(data) {
			tr.empty().removeClass('replywrite');
			var dom = 
					'<th>답변</th>'
				+	'<td>'	
				+		data.knoRepleCn.replace(/\n/g, '<br/>') + '<br>' + data.frstRegisterNm + " " + data.lastUpdusrPnttm.replace(/-/g, '.').substring(2,16)
				+	'</td>'
				+	'<td>'
				+		'<textarea class="textArea height100" style="display: none;">' + data.knoRepleCn + '</textarea>'
				+		'<button type="button" class="btn update fr" onclick="javascript:knoRepleRemove(\''+ knoRepleId +'\',\'' +frstRegisterId +'\')">삭제</button>'
				+		'<button type="button" class="btn update fr" onclick="javascript:knoRepleUpdate(\''+ knoRepleId +'\', \''+ data.frstRegisterNm + '\', \'' + data.lastUpdusrPnttm +'\',\'' +frstRegisterId+ '\', this)">수정</button>'
				+	'</td>';
			tr.append(dom);
		});
		
	}
	//수정 버튼 > 취소 버튼클릭
	function updateCancel(knoRepleId, frstRegisterNm, lastUpdusrPnttm,frstRegisterId ,obj){
		var tr = jQuery(obj).closest('tr');
		var cn = tr.find('textarea').text();
		//console.log(cn);
		tr.empty().removeClass('replywrite');
		var dom = 
				'<th>답변</th>'
			+	'<td>'
			+		cn.replace(/\n/g, '<br/>') + '<br>' + frstRegisterNm + " " +lastUpdusrPnttm.replace(/-/g, '.').substring(2,16)
			+	'</td>'
			+	'<td>'
			+		"<textarea class='textArea height100' style='display: none;'>" + cn + '</textarea>'
			+		'<button type="button" class="btn update fr" onclick="javascript:knoRepleRemove(\''+ knoRepleId +'\',\'' +frstRegisterId +'\')">삭제</button>'
			+		'<button type="button" class="btn update fr" onclick="javascript:knoRepleUpdate(\''+ knoRepleId +'\', \''+ frstRegisterNm + '\', \'' + lastUpdusrPnttm + '\',\'' +frstRegisterId+ '\', this)">수정</button>'
			+	'</td>';
		tr.append(dom);
	}
	
	/* ********************************************************
	 * 지식 신고 화면 팝업
	 ******************************************************** */
	function fnKnoSttemntRegist(knoId){
		var retVal;
		var url = "<c:url value='/dam/per/EgovComDamSttemntRegistView.do?knoId=' />"+knoId;
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 350px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
		//IE에서만 작동
		if(retVal)
		{	
			fnCallback(retVal);
		}
// 		window.open('<c:url value="/dam/per/EgovComDamSttemntRegistView.do?knoId="/>'+knoId,'',' scrollbars=yes,menubar=no,left=200,top=200,width=450,height=350 resizable=no,toolbar=no,location=no,status=no');
	}
	//신고사유 화면팝업
	function fnSttemntPrvonsh(knoId){
		var retVal;
		var url = "<c:url value='/dam/per/EgovComDamSttemntPrvonsh.do?knoId=' />"+knoId;
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 350px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
// 		window.open('<c:url value="/dam/per/EgovComDamSttemntPrvonsh.do?knoId="/>'+knoId,'',' scrollbars=yes,menubar=no,left=200,top=200,width=450,height=350 resizable=no,toolbar=no,location=no,status=no');
	}
	//크롬에서만 작동
	function showModalDialogCallback(retVal) {
		fnCallback(retVal);
	}
	function fnCallback(result){
		if(result != null){
			window.location.reload(true);
		}
	}
	/* ********************************************************
	 * 지식  북마크 추가 / 지식 추천
	 ******************************************************** */
	function fncAddbmBkmk() {
		if( confirm("지식정보를 즐겨찾기 하시겠습니까?") ) {
			alert("즐겨찾기 되었습니다.");
			var varForm = document.all["Form"];
			varForm.action = '<c:url value="/dam/per/EgovComDamAddbmBkmk.do"/>';
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	function fncRemoveBkmk() {
		if( confirm("즐겨찾기 해제 하시겠습니까?") ) {
			alert("즐겨찾기 해제 되었습니다.");
			var varForm = document.all["Form"];
			varForm.action = '<c:url value="/dam/per/EgovComDamRemoveBkmk.do"/>';
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}
	function fncRecommendBkmk() {
		if( confirm("지식정보를 추천 하시겠습니까?") ) {
			alert("추천 되었습니다.");
			var varForm = document.all["Form"];
			varForm.action = '<c:url value="/dam/per/EgovComDamRecommendBkmk.do"/>';
			varForm.knoId.value = "${result.knoId}";
			varForm.submit();
		}
	}

</script>
<!-- 컨텐츠영역 -->
<form name="commentForm" method="post">
	<input type="hidden" name="knoRepleId" />
	<textarea name="knoRepleCn" style="display: none;"></textarea>
</form>
<form name="Form" action="<c:url value='/dam/per/EgovComDamPersonalModify.do'/>" method="post">
	<input name="knoId" type="hidden" value=""/>
	<input name="writerId" type="hidden" value="<c:out value='${result.frstRegisterId }'/>"/>
	<input name="knoListKind" type="hidden" value="${param.knoListKind}"/>
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>
				<c:if test="${param.knoListKind eq 1}">지식정보관리</c:if>
				<c:if test="${param.knoListKind eq 2}">즐겨찾기</c:if>
				<c:if test="${param.knoListKind eq 3}">등록한지식</c:if>
				<c:if test="${param.knoListKind eq 4}">임시저장</c:if>
				<c:if test="${param.knoListKind eq 11 || param.knoListKind eq 12 || param.knoListKind eq 13}">지식마스터(관리자모드)</c:if>
			</h2>
			<div class="rbtn "></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<c:choose>
					<c:when test="${param.knoListKind eq 11 || param.knoListKind eq 12 || param.knoListKind eq 13}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
					<c:otherwise>
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamPersonalList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:otherwise>
				</c:choose>
			</div>
			<div class="fr">
				<c:choose>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onclick="fnDelete(); return false;">삭제</button>
					</c:when>
					<c:when test="${param.knoListKind eq 12}">
						<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnKnoDsuse(); return false;">폐기</button>
						<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnRecovry(); return false;">복구</button>
					</c:when>
					<c:when test="${param.knoListKind eq 13}">
						<button type="button" class="btn_search width80 bgcolor13" onclick="javascript:fnSttemntPrvonsh('${result.knoId}'); return false;">신고사유</button>
						<button type="button" class="btn_search width50 bgcolor13" onclick="fnDelete(); return false;">삭제</button>
					</c:when>
					<c:otherwise>
						<c:if test="${result.frstRegisterId eq userLoginId || author.indexOf('A') > -1}">
							<button type="button" class="btn_search width50 bgcolor13" onclick="fnModify(); return false;">수정</button>
							<button type="button" class="btn_search width50 bgcolor13" onclick="fnDelete(); return false;">삭제</button>
						</c:if>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
		<div class="subcontents gbictlayout_1" style="padding:10px;">
			<!-- 작성문서정보 -->
			<table class="table_view line_border">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
					<col class="width150">
					<col class="widthauto">
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody>
					<tr>
						<th>지식명</th>
						<td colspan="3">${result.knoNm}</td>
					</tr>
					<tr>
						<th>지식유형</th>
						<td>
							<c:set var="knoTypeCd" value="${fn:split(result.knoTypeCd,',')}"/>
							<c:forEach var="TypeCd" items="${knoTypeCd}" varStatus="status">
								<c:forEach var="codeResult" items="${codeResultList}" varStatus="status">
									<c:if test="${codeResult.knoTypeCd eq TypeCd}">
										${codeResult.knoTypeNm}
									</c:if> 
								</c:forEach>
							</c:forEach>
						</td>
<!-- 						<th>공개범위</th> -->
<!-- 						<td> -->
<%-- 							<c:if test="${result.othbcAt eq 'Y'}">공개</c:if> --%>
<%-- 							<c:if test="${result.othbcAt eq 'N'}">비공개</c:if>		 --%>
<!-- 						</td> -->
					</tr>
					<tr>
						<th>부서명</th>
						<td colspan="3">${result.orgnztNm}</td>
					</tr>
					<tr>
						<th>작성자</th>
						<td colspan="3">${result.userNm}</td>
					</tr>
					<tr>
						<th>지식내용</th>
						<td colspan="3">
							${fn:replace(result.knoCn, crlf, '<br>')}
						</td>
					</tr>
					<tr>
						<th>출처</th>
						<td colspan="3">${result.knoOrigin}</td>
					</tr>
					<tr>
						<th>태그</th>
						<td colspan="3">
							<c:set var="knoKwrd" value="${fn:split(result.knoKwrd,',')}"/>
							<c:forEach var="kwrd" items="${knoKwrd}" varStatus="status">
								${kwrd} &nbsp;&nbsp;
							</c:forEach>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space20"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="table_view line_border">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<tr>
						<td>
							<div id="egovComFileList">
								<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
									<c:param name="param_atchFileId" value="${result.atchFileId}" />
									<c:param name="param_sp" value="Y" />
								</c:import>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space20"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>답변
			</h3>
			<table class="table_view line_border">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody id="selectKnoRepleList">
					<c:forEach var="repleInfo" items="${repleResult}" varStatus="status">
						<tr>
							<th>답변</th>
							<td>
								${fn:replace(repleInfo.knoRepleCn, crlf, '<br>')} <br> ${repleInfo.frstRegisterNm} 
								<fmt:parseDate var="dateString" value="${repleInfo.lastUpdusrPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
								<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
							</td>
							<td>
								<c:if test="${repleInfo.frstRegisterId eq userLoginId || author.indexOf('A') > -1}">
									<textarea class="textArea height100" style="display: none;">${repleInfo.knoRepleCn}</textarea>
									<button type="button" class="btn delete fr" onclick="javascript:knoRepleRemove('${repleInfo.knoRepleId}','${repleInfo.frstRegisterId }')">삭제</button>
									<button type="button" class="btn update fr" onclick="javascript:knoRepleUpdate('${repleInfo.knoRepleId}', '${repleInfo.frstRegisterNm}', '${repleInfo.lastUpdusrPnttm}',${repleInfo.frstRegisterId },this )">수정</button>
								</c:if> 
							</td>
						</tr>
					</c:forEach>
					<tr class="replywrite">
						<th>답변</th>
						<td colspan="2" ><textarea name="knoRepleCn" class="textArea height50" style="width: calc(100% - 100px)"></textarea>
						<button onclick="javascript:fnKnoRepleInsert()" type="button" class="btn_search width50 bgcolor14">등록</button></td>
					</tr>
				</tbody>
			</table>
			<!-- 문서작성 -->
		</div>
		<!-- 하단메뉴 -->
		<div class="bottombtngroup">
			<div class="fl">
				<c:choose>
					<c:when test="${param.knoListKind eq 11 || param.knoListKind eq 12 || param.knoListKind eq 13}">
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:when>
					<c:otherwise>
						<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamPersonalList.do?knoListKind="/>${param.knoListKind}'">목록</button>
					</c:otherwise>
				</c:choose>
			</div>
			<div class="fr">
				<c:choose>
					<c:when test="${param.knoListKind eq 11}">
						<button type="button" class="btn_search width50 bgcolor13" onclick="fnDelete(); return false;">삭제</button>
					</c:when>
					<c:when test="${param.knoListKind eq 12}">
						<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnKnoDsuse(); return false;">폐기</button>
						<button type="button" class="btn_search width50 bgcolor13" onclick="javascript:fnRecovry(); return false;">복구</button>
					</c:when>
					<c:when test="${param.knoListKind eq 13}">
						<button type="button" class="btn_search width80 bgcolor13" onclick="javascript:fnSttemntPrvonsh('${result.knoId}'); return false;">신고사유</button>
						<button type="button" class="btn_search width50 bgcolor13" onclick="fnDelete(); return false;">삭제</button>
					</c:when>
					<c:otherwise>
						<button type="button" class="btn_search width50 bgcolor13" onClick="fncRecommendBkmk();">추천</button>
							<c:if test="${empty knoPersonalBkmk }">
								<button type="button" class="btn_search width80 bgcolor13" onClick="fncAddbmBkmk();">즐겨찾기</button>
							</c:if>
							<c:if test="${!empty knoPersonalBkmk }">
								<button type="button" class="btn_search width120 bgcolor13" onClick="fncRemoveBkmk();">즐겨찾기 해제</button>
							</c:if>
						<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fnKnoSttemntRegist('${result.knoId}')">신고</button>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
