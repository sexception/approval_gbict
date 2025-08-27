<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com"%>

<c:if test="${anonymous == 'true'}">
	<c:set var="prefix" value="/anonymous" />
</c:if>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript">
	function fn_egov_validateForm(obj) {
		return true;
	}

	function fn_egov_regist() {

		if(document.board.nttSj.value == "")
		{
			alert("제목을 입력해 주세요.");
			document.board.nttSj.focus();
			return;
		}
		if(document.board.nttCn.value == "")
		{
			alert("URL 주소를 입력해 주세요.");
			document.board.nttCn.focus();
			return;
		}
		
		document.board.action = "<c:url value='/eplatform/gscc/BoardControllInsert.do'/>";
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
<spring:message code="bbs119" var="bbs119" />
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
						<input name="nttSj" id="nttSj" type="text" class="width566" value="" maxlength="60" title="제목입력">
					</td>
				</tr>
				<c:if test="${bdMstr.bbsId eq bbs119}">
					<tr>
						<th>비밀번호</th>
						<td>
							<input name="password" type="password" size="83" title="제목입력">
						</td>
					</tr>
				</c:if>
				<tr>
					<th>URL 주소</th>
					<td>
						<input name="nttCn" id="nttCn" type="text" class="width566" value="http://" title="url등록">
					</td>
				</tr>
				<c:if test="${bdMstr.fileAtchPosblAt eq 'Y'}">
					<tr>
						<th>이미지 등록</th>
						<td>
							<input name="file_1" id="egovComFileUploader" type="file" title="이미지 등록" />
						</td>
					</tr>
				</c:if>
			</tbody>
		</table>
		<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
		<input type="hidden" name="bbsId" value="<c:out value='${bdMstr.bbsId}'/>" />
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
		<c:if test="${anonymous != 'true' }">
			<input type="hidden" name="ntcrNm" value="익명">
			<!--validator 처리를 위해 지정 -->
			<c:if test="${bdMstr.bbsId ne bbs119}">
				<input type="hidden" name="password" value="dummy">
				<!-- validator 처리를 위해 지정 -->
			</c:if>
		</c:if>
	</form:form>
   
	<div class="btngroup fright">
		<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/BoardControll.do?bbsId=${bdMstr.bbsId}&bbsAttrbCode=BBSA03'/>'">취소</button>
		<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_regist();">저장</button>
	</div>
</div>
