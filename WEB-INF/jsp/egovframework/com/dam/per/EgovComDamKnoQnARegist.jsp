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

<meta http-equiv="content-type" content="text/html; charset=utf-8">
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
	 * 저장 처리
	 ******************************************************** */
	function fn_egov_regist_KnoQnA(form){
		if(confirm("<spring:message code="common.save.msg" />")){
			if(!validateKnoPersonal(form)){
				return;
			}else{
				form.action = "<c:url value='/dam/per/EgovComDamKnoQnARegist.do'/>";
				reNameAtchFile();
				form.submit();
			}
		}
	}
</script>
<!-- 컨텐츠영역 -->
<form:form commandName="knoQnA" name="knoQnA" method="post" enctype="multipart/form-data">
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지식Q&A</h2>
			<div class="rbtn "></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn_search width50 bgcolor13" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoQnAList.do?knoListKind=7"/>'">목록</button>
			</div>
			<div class="fr">
				<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_regist_KnoQnA(document.knoQnA)">저장</button>
			</div>
		</div>
		<div class="subcontents">
<!-- 			<div class="writepagetxt fr"> -->
<!-- 				<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목 -->
<!-- 			</div> -->
			<!-- 작성문서정보 -->
			<div class="space310"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>지식등록
			</h3>
			<table class="table_write">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
				</colgroup>
				<tbody>
					<tr>
						<th>지식유형<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<c:forEach var="codeResultInfo" items="${mapMaterialList}" varStatus="status">
								<input type="checkbox" name="knoTypeCd" value="${codeResultInfo.knoTypeCd}" />&nbsp;${codeResultInfo.knoTypeNm}&nbsp;&nbsp;
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
						<td><input type="text"  name="knoNm" class="inputText width100p" /></td>
					</tr>
					<tr>
						<th>내용<i class="fa fa-check" aria-hidden="true"></i></th>
						<td><textarea name="knoCn" class="textArea width100p height300"></textarea></td>
					</tr>
					<!-- 첨부파일 테이블 레이아웃 설정 Start -->
					<tr>
						<th>태그</th>
						<td>
							<div  align="left">
								<div id="knoKwrdList" width="20"><c:set var="knoKwrds" value="${fn:split(result.knoKwrd,',')}"/><c:forEach var="knoKwrd" items="${knoKwrds}" varStatus="status"><input name="knoKwrd" type="text" class="inputText width100" value="${knoKwrd}" onkeydown="javascript:fncKnoKwrdAdd(this);"/></c:forEach></div>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space20"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="table_write" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>첨부파일</th>
						<td>
							<div class="inline" style="margin-bottom: 10px;">
								<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">
							</div>
							<div id="egovComFileList">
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
		<%-- <div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="location.href='<c:url value="/dam/per/EgovComDamKnoQnAList.do?knoListKind=7"/>'">목록</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_regist_KnoQnA(document.knoQnA)">저장</button>
			</div>
		</div> --%>
		<!-- 하단메뉴 -->
	</div>
	<input name="cmd" type="hidden" value="<c:out value='Regist'/>">
	<input type="hidden" name="knoListKind" value="5"/>
</form:form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
