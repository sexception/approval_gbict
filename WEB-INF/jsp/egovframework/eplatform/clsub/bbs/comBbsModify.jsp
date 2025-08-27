<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:if test="${anonymous == 'true'}">
	<c:set var="prefix" value="/anonymous" />
</c:if>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript">
	function fn_egov_validateForm(obj) {
		return true;
	}

	function fn_egov_update() {
		document.board.action = "<c:url value='/eplatform/clsub/comBbsUpdate.do'/>";
		
			if(document.board.nttSj.value == "")
			{
				alert("제목을 입력해 주세요.");
				document.board.nttSj.focus();
				return;
			}
			if(CKEDITOR.instances.ckeditor.getData() == "")
			{
				alert("내용을 입력해 주세요.");
				CKEDITOR.instances.ckeditor.focus()
				return;
			}
		document.board.submit();
		
	}

	function makeFileAttachment() {
		<c:if test="${bdMstr.fileAtchPosblAt == 'Y'}">
		var maxFileNum = document.board.posblAtchFileNumber.value;
		if (maxFileNum == null || maxFileNum == "") {
			maxFileNum = 3;
		}
		var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), maxFileNum);
		multi_selector.addElement(document.getElementById('egovComFileUploader'));
		</c:if>
	}
</script>
<spring:message code="bbs071" var="bbs071" />
<div class="subcontents">
	<form:form commandName="board" name="board" method="post" enctype="multipart/form-data">
		<table class="tablewrite">
			<colgroup>
				<col class="width120">
				<col class="width580">
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td>
						<input name="nttSj" type="text" class="width566" value="<c:out value='${result.nttSj}' />" maxlength="60" title="제목입력">
					</td>
				</tr>
				<tr>
					<th>내용</th>
					<td>
						<textarea class="width100p height250" id="ckeditor" name="nttCn"><c:out value='${result.nttCn}' /></textarea>
					</td>
				</tr>
				<c:choose>
					<c:when test="${not empty result.atchFileId}">
						<tr>
							<th height="23">첨부파일</th>
							<td colspan="6">
								<c:import url="/cmm/fms/selectFileInfsForUpdate.do" charEncoding="utf-8">
									<c:param name="param_atchFileId" value="${result.atchFileId}" />
								</c:import>
							</td>
						</tr>
					</c:when>
					<c:otherwise>
						<%-- 				<c:if test="${bdMstr.fileAtchPosblAt == 'Y'}"> --%>
						<c:if test="${result.atchFileId == ''}">
							<input type="hidden" name="fileListCnt" value="0" />
						</c:if>
						<tr>
							<th height="23">첨부파일</th>
							<td colspan="3">
								<div id="file_upload_posbl">
									<!-- style="display:none;" -->
									<table width="100%" cellspacing="0" cellpadding="0" border="0" align="center">
										<tr>
											<td>
												<input name="file_1" id="egovComFileUploader" type="file" title="첨부파일명 입력" />
											</td>
										</tr>
										<tr>
											<td>
												<div id="egovComFileList"></div>
											</td>
										</tr>
									</table>
								</div>
								<div id="file_upload_imposbl" style="display: none;">
									<table width="100%" cellspacing="0" cellpadding="0" border="0" align="center">
										<tr>
											<td>
												<spring:message code="common.imposbl.fileupload" />
											</td>
										</tr>
									</table>
								</div>
						</tr>
					</c:otherwise>
				</c:choose>
			</tbody>
		</table>

		<input type="hidden" name="returnUrl" value="<c:url value='/eplatform/clsub/BoardControllModify.do'/>" />
		<!-- 첨부파일 삭제 후 리턴 URL -->
		<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
		<input type="hidden" name="bbsId" value="<c:out value='${result.bbsId}'/>" />
		<input type="hidden" name="nttId" value="<c:out value="${result.nttId}"/>" />
		<input type="hidden" name="password" value="<c:out value="${result.password}"/>" />
		<input type="hidden" name="bbsAttrbCode" value="<c:out value='${bdMstr.bbsAttrbCode}'/>" />
		<input type="hidden" name="bbsTyCode" value="<c:out value='${bdMstr.bbsTyCode}'/>" />
		<input type="hidden" name="replyPosblAt" value="<c:out value='${bdMstr.replyPosblAt}'/>" />
		<input type="hidden" name="fileAtchPosblAt" value="<c:out value='${bdMstr.fileAtchPosblAt}'/>" />
		<input type="hidden" name="posblAtchFileSize" value="<c:out value='${bdMstr.posblAtchFileSize}'/>" />
		<input type="hidden" name="tmplatId" value="<c:out value='${bdMstr.tmplatId}'/>" />
		<input type="hidden" name="posblAtchFileNumber" value="<c:out value='${bdMstr.posblAtchFileNumber}'/>" />

		<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
		<input type="hidden" name="authFlag" value="<c:out value='${bdMstr.authFlag}'/>" />
		<c:if test="${bdMstr.bbsAttrbCode != 'BBSA01'}">
			<input id="ntceBgnde" name="ntceBgnde" type="hidden" value="10000101">
			<input id="ntceEndde" name="ntceEndde" type="hidden" value="99991231">
		</c:if>
		<c:if test="${anonymous ne 'true' && bbsId ne bbs071}">
			<input type="hidden" name="ntcrNm" value="dummy">
			<!--validator 처리를 위해 지정 -->
			<c:if test="${empty result.password}">
				<input type="hidden" name="password" value="dummy" />
			</c:if>
		</c:if>
	</form:form>

	<script>
    $(function(){
         
        CKEDITOR.replace( 'ckeditor', {//해당 이름으로 된 textarea에 에디터를 적용
            width:'100%',
            height:'400px',
            filebrowserImageUploadUrl: '${pageContext.request.contextPath}/ckeditor/ckeditorImageUpload.do' //여기 경로로 파일을 전달하여 업로드 시킨다.
        });
         
         
        CKEDITOR.on('dialogDefinition', function( ev ){
            var dialogName = ev.data.name;
            var dialogDefinition = ev.data.definition;
          
            switch (dialogName) {
                case 'image': //Image Properties dialog
                    //dialogDefinition.removeContents('info');
                    dialogDefinition.removeContents('Link');
                    dialogDefinition.removeContents('advanced');
                    break;
            }
        });
         
    });
	</script>

	<div class="btngroup fright">
		<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/clsub/BoardControll.do?bbsId=${bdMstr.bbsId}&bbsAttrbCode=BBSA03'/>'">취소</button>
		<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_update();">저장</button>
	</div>
</div>
