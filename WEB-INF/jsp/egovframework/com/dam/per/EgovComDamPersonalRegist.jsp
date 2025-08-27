<%
 /**
  * @Class Name  : EgovComDamPersonalRegist.jsp
  * @Description : EgovComDamPersonalRegist 화면
  * @Modification Information
  * @
  * @  수정일       수정자                   수정내용
  * @ -------      --------    ---------------------------
  * @ 2010.08.12  	박종선                  최초 생성
  * @ 2011.08.12    정진오		"지식유형명" 항목 필수 항목 표시 image가 보이도록 수정함
  * @ 2011.10.07	이기하		조직명 선택 후 화면 재로딩되는 오류 주석처리
  *
  *  @author 공통서비스팀
  *  @since 2010.05.01
  *  @version 1.0
  *  @see
  *
  *  Copyright (C) 2009 by MOPAS  All right reserved.
  */
%>

<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu03" />

		<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>
		<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>" ></script>
		<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
		<validator:javascript formName="knoPersonal" staticJavascript="false" xhtml="true" cdata="false"/>
		
		<script type="text/javaScript" language="javascript">
		
		jQuery(function() {
			// 첨부파일
			var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
			multi_selector.addElement(document.getElementById('egovComFileUploader'));
		});
		
		/* ********************************************************
		 * 태그 추가 제거
		 ******************************************************** */
		function fncKnoKwrdAdd(obj){
			if(event.keyCode != 13) {
				return false;
			}
			var inputValue = jQuery(obj).val();
			jQuery('#knoKwrdList').append('<input name="knoKwrd" type="text" class="inputText width100" onkeydown="javascript:fncKnoKwrdAdd(this);" value="'+ inputValue +'" /><button type="button" class="btn" onclick="javascript:fncKnoKwrdRemove(this)">삭제</button>');
			jQuery(obj).val('');
		}
		function fncKnoKwrdRemove(obj){
			var btn = jQuery(obj);
			btn.prev().remove();
			btn.remove();
		}
		
		/* ********************************************************
		 * 목록 으로 가기
		 ******************************************************** */
		function fn_egov_list_KnoPersonal(){
			location.href = "<c:url value='/dam/per/EgovComDamPersonalList.do'/>";
		}
		/* ********************************************************
		 * 저장처리화면
		 ******************************************************** */
		function fn_egov_regist_KnoPersonal(form, obj){
			var pUrl = "";
			if(obj == 2){
				var tmprRegistAt = "Y";
			}
			else{
				var tmprRegistAt = "N";
			}
			if( "${param.knoId}" == "" ) {
				form.cmd.value = "Regist";
				pUrl = "<c:url value='/dam/per/EgovComDamPersonalRegist.do?tmprRegistAt='/>"+tmprRegistAt;
			} else {
				form.cmd.value = "Modify";
				pUrl = "<c:url value='/dam/per/EgovComDamPersonalModify.do?tmprRegistAt='/>"+tmprRegistAt;
			}
			if(confirm("<spring:message code="common.save.msg" />")){
				if(!validateKnoPersonal(form)){
					return;
				}else{
					form.action = pUrl;
					reNameAtchFile();
					if( form.knoListKind.value == '' ) {
						form.knoListKind.value = 1;
					}
					
					form.submit();
				}
			}
		}
</script>
<!-- 컨텐츠영역 -->
<form:form commandName="knoPersonal" name="knoPersonal" method="post" enctype="multipart/form-data">
	<div class="contents_wrap">			
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>
				<c:if test="${result.knoListKind eq 1}">지식정보 등록</c:if>
				<c:if test="${result.knoListKind eq 4}">임시저장</c:if>
			</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_list_KnoPersonal()">목록</button>
			</div>
			<div class="fr">
				<button type="button" class="btn_search width80 bgcolor13" onClick="javascript:fn_egov_regist_KnoPersonal(document.knoPersonal, 2)">임시저장</button>
				<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_regist_KnoPersonal(document.knoPersonal, 1)">저장</button>
			</div>
		</div>
		<div class="subcontents restart_contents_wrap">
			<!-- 작성문서정보 -->
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>지식등록
			</h3>
			<table class="table_write line_border">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody>
					<tr>
						<th>지식유형<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<c:forEach var="codeResultInfo" items="${mapMaterialList}" varStatus="status">
								<c:set var="knoTypeCds" value="${fn:split(result.knoTypeCd,',')}"/>
								<c:forEach var="knoTypeCd" items="${knoTypeCds}" varStatus="status">
									<c:if test="${codeResultInfo.knoTypeCd eq knoTypeCd}">
										<c:set var="codeCheck" value="checked"/>
									</c:if>
									<c:if test="${codeResultInfo.knoTypeCd ne knoTypeCd}">
										<c:set var="codeCheck" value=""/>
									</c:if>
								</c:forEach>
								<input type="checkbox" name="knoTypeCd" value="${codeResultInfo.knoTypeCd}" ${codeCheck} />&nbsp;${codeResultInfo.knoTypeNm}&nbsp;&nbsp;
							</c:forEach>		
						</td>
					</tr>
					<tr>
						<th>부서명<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<select name="orgnztId" class="selectText width200">
								<c:forEach var="dept" items="${deptList}" varStatus="status">
									<option <c:if test="${dept.orgnztId == result.orgnztId}">selected</c:if> value="${dept.orgnztId}">${dept.orgnztNm}</option>
								</c:forEach>
							</select>
						</td>
					</tr>
						<input type="hidden" name="othbcAt" value="Y"/>
<!-- 					<tr> -->
<!-- 						<th>공개범위</th> -->
<!-- 						<td> -->
<%-- 							<input type="radio" name="othbcAt" class="radio2" value="Y" <c:if test="${result.othbcAt eq 'Y'}">checked</c:if> /> <spring:message code="cop.public" />&nbsp;&nbsp; --%>
<%-- 							<input type="radio" name="othbcAt" class="radio2" value="N" <c:if test="${result.othbcAt eq 'N'}">checked</c:if> /> <spring:message code="cop.private" /> --%>
<%-- 							<br/><form:errors path="othbcAt" /> --%>
<!-- 						</td> -->
<!-- 					</tr> -->
					<tr>
						<th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
						<td><input name="knoNm" type="text" class="inputText width100p" value="${result.knoNm}" /></td>
					</tr>
					<tr>
						<th>내용<i class="fa fa-check" aria-hidden="true"></i></th>
						<td><textarea name="knoCn" class="textArea width100p height300">${result.knoCn}</textarea></td>
					</tr>
					<tr>
						<th>출처</th>
						<td><input name="knoOrigin" value="${result.knoOrigin}" type="text" class="inputText width100p" /></td>
					</tr>
					<tr>
						<th>태그</th>
						<td>
							<div  align="left">
								<div id="knoKwrdList" width="20"><c:set var="knoKwrds" value="${fn:split(result.knoKwrd,',')}"/><c:forEach var="knoKwrd" items="${knoKwrds}" varStatus="status"><input name="knoKwrd" type="text" class="inputText width200" value="${knoKwrd}" onkeydown="javascript:fncKnoKwrdAdd(this);"/><!-- <button type="button" onclick="fncKnoKwrdRemove(this)">-</button> --></c:forEach></div>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
			
			<div class="space20"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="table_write line_border" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
<%-- 					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8"> --%>
<%-- 						<c:param name="param_atchFileId" value="${result.atchFileId}" /> --%>
<%-- 					</c:import> --%>
					<tr>
						<th>첨부파일</th>
						<td>
<!-- 							<div class="inline"> -->
<!-- 								<input name="" class="inputFile width300 atchFile" type="file"> -->
<!-- 								<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button> -->
<!-- 							</div> -->
							<div class="inline egovComFileList_file_title">
								<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">
							</div>
							<div id="egovComFileList" class="egovComFileList_file_area">
							  	<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
									<c:param name="param_atchFileId" value="${result.atchFileId}" />
									<c:param name="param_sp" value="Y" />
								</c:import>
						  	</div>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		<!-- 하단메뉴 -->
		<!-- <div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_list_KnoPersonal()">목록</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_regist_KnoPersonal(document.knoPersonal, 2)">임시저장</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_regist_KnoPersonal(document.knoPersonal, 1)">저장</button>
			</div>
		</div> -->
		<!-- 하단메뉴 -->
	</div>
	<input name="cmd" type="hidden" value="">
	<input name="knoId" type="hidden" value="${param.knoId }"/>
	<input name="knoListKind" type="hidden" value="${param.knoListKind }"/>
	<input type="hidden" name="returnUrl" value="<c:url value='/dam/per/EgovComDamPersonalRegistView.do'/>" >
	
	<c:if test="${empty result.atchFileId}">
		<input name="atchFileAt" type="hidden" value="N">
	</c:if>
	<c:if test="${not empty result.atchFileId}">
		<input name="atchFileAt" type="hidden" value="Y">
	</c:if>
</form:form>
<!-- //컨텐츠영역 -->
			
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
