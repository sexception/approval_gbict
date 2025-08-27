<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<!DOCTYPE html>
<html lang="ko">
	<head>
	<meta charset="UTF-8">
	<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
	<title>답변등록</title>
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
	<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
	<validator:javascript formName="knoQnA" staticJavascript="false" xhtml="true" cdata="false"/>
	<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/multiFile.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/fms/EgovMultiFile_custom.js'/>"></script>
	<script type="text/javascript" language="javascript">
		jQuery(function() {
			// 첨부파일
			var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
			multi_selector.addElement(document.getElementById('egovComFileUploader'));
		});
		/* ********************************************************
		 * 지식 답변 수정
		 ******************************************************** */
		function knoAnswerModify(varForm){
			
			var form = document.knoQnA;
			if(confirm("저장하시겠습니까?")){
				if(!validateKnoQnA(form)){
					return;
				}else{
					form.target = 'selfWin';
					window.name = 'selfWin';
					varForm.action="<c:url value='/dam/per/EgovComDamKnoQnAModify.do'/>";
					reNameAtchFile();
					varForm.submit();
					var agent = navigator.userAgent.toLowerCase();
					if (agent.indexOf("chrome") != -1) {
						opener.showModalDialogCallback();
						window.close();
					}
					else{
						dialogArguments.showModalDialogCallback();
						window.close();
					}
				}
			}
		}
// 		jQuery(function() {
// 			var close = "${param.closeYn}";
// 			if( close != "" ) {
// 				opener.location.reload();
// 	 			window.close();
// 			}
// 		});
	</script>
	</head>
	<body>
		<form:form commandName="knoQnA" name="knoQnA" method="post" enctype="multipart/form-data">
			<input type="hidden" name="knoId" value="${result.knoId}"/>
			<input type="hidden" name="knoListKind" value="6"/>
			<input name="cmd" type="hidden" value="Modify">
			<input name="knoAnswerOrdr" type="hidden" value="1">
			<input type="hidden" name="returnUrl" value="<c:url value='/dam/per/EgovComDamKnoAnswerModifyView.do'/>" >
			<c:if test="${empty result.atchFileId}">
				<input name="atchFileAt" type="hidden" value="N">
			</c:if>
			<c:if test="${not empty result.atchFileId}">
				<input name="atchFileAt" type="hidden" value="Y">
			</c:if>
			<div class="popupwrap">
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>답변등록
				</h3>
				<div class="space10"></div>
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>답변내용</th>
							<td><textarea name="knoCn" class="textArea width100p height300">${result.knoCn}</textarea></td>
						</tr>
						<tr>
							<th>출처</th>
							<td><input type="text" name="knoOrigin" class="inputText width100p" value="${result.knoOrigin}" /></td>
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
				<div class="popupbtngroup">
					<div class="fr">
						<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:knoAnswerModify(document.knoQnA)">저장</button>
					</div>
				</div>
			</div>
		</form:form>
	</body>
</html>
