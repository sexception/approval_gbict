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

		if (document.board.nttSj.value == "") {
			alert("제목을 입력해 주세요.");
			document.board.nttSj.focus();
			return;
		}
		if (CKEDITOR.instances.ckeditor.getData() == "") {
			alert("내용을 입력해 주세요.");
			CKEDITOR.instances.ckeditor.focus()
			return;
		}
		reNameAtchFile();
		document.board.action = "<c:url value='/pohangTp/community/BoardControllInsert.do'/>";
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
	// 	$(document).ready(function(){
	// 		var i = 0;
	// 		$("input[type=file]").change(function(){
	// 			var files = this.files;
	// 			var fileStr = "";
	// 			$.each(files, function(){
	// 				fileStr += this.name;
	// 				fileStr += "<br/>";
	// 			})
	// 			$("#fileList").html(fileStr);
	// 		})
	// 	});
	function fnGoList() {
		document.board.action = "<c:url value='/pohangTp/community/BoardControll.do'/>";
		document.board.submit();
	}
</script>
<spring:message code="bbs119" var="bbs119" />
<spring:message code="bbs125" var="bbs125" />
<spring:message code="bbs120" var="bbs120" />
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2 id="portalBbsTitle"></h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnGoList()">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_regist();">저장</button>
		</div>
	</div>
	<div class="subcontents" style="padding:10px;">
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<form:form commandName="board" name="board" method="post" enctype="multipart/form-data">
			<table class="table_write" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
				<c:set var="isboard" value="${bdMstr.bbsId eq bbs120 || bdMstr.bbsId eq bbs125 || bdMstr.bbsId eq 'BBSMSTR_000000000121' || bdMstr.bbsId eq 'BBSMSTR_000000000122' || bdMstr.bbsId eq 'BBSMSTR_000000000123' || bdMstr.bbsId eq 'BBSMSTR_000000000124'}"/>
					<c:if test="${ isboard && author.indexOf('A') > -1}">
						<tr>
							<th>공지설정</th>
							<td>
								<label><input type="checkbox" name="notice" id="notice" value="1">&nbsp;상단고정</label>
							</td>
						</tr>
					</c:if>
					<tr>
						<th>
							제목<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<input type="text" name="nttSj" class="inputText width100p">
						</td>
					</tr>
					<tr>
						<th>
							내용<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<textarea class="textArea width100p height300" id="ckeditor" name="nttCn"></textarea>
						</td>
					</tr>
					<tr>
						<th>첨부파일</th>
						<td>
							<input type="file" name="" class="inputFile width300 atchFile">
							<button type="button" class="btn_search width50 bgcolor14 fileplus" onclick="addAtchFileScollMove()">추가</button>
						</td>
					</tr>
				</tbody>
			</table>
			<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
			<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
			<input type="hidden" name="searchCnd" value="<c:out value='${searchVO.searchCnd}'/>" />
			<input type="hidden" name="searchWrd" value="<c:out value='${searchVO.searchWrd}'/>" />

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
	</div>
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fnGoList()">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_regist();">저장</button>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->
<script>
	$(function() {

		CKEDITOR.replace('ckeditor', {//해당 이름으로 된 textarea에 에디터를 적용
			width : '100%',
			height : '400px',
			filebrowserImageUploadUrl : '${pageContext.request.contextPath}/ckeditor/ckeditorImageUpload.do' //여기 경로로 파일을 전달하여 업로드 시킨다.
		});

		CKEDITOR.on('dialogDefinition', function(ev) {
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
