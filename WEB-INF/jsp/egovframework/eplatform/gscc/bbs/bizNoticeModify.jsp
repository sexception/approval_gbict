<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com"%>
<c:if test="${anonymous == 'true'}">
	<c:set var="prefix" value="/anonymous" />
</c:if>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<style>
<!--
#calImg {
	font-size: 20px;
	margin-left: 1px;
	vertical-align: middle;
}
-->
</style>
<script type="text/javascript">
	function fn_egov_validateForm(obj) {
		return true;
	}

	function fn_egov_update() {
		if(document.board.nttSj.value == "")
		{
			alert("제목을 입력해 주세요.");
			document.board.nttSj.focus();
			return;
		}
		if(document.board.businessNm.value == "")
		{
			alert("사업명을 입력해 주세요.");
			document.board.businessNm.focus();
			return;
		}
		if(document.board.noticeNm.value == "")
		{
			alert("공고명을 입력해 주세요.");
			document.board.noticeNm.focus();
			return;
		}
		if(CKEDITOR.instances.ckeditor.getData() == "")
		{
			alert("내용을 입력해 주세요.");
			CKEDITOR.instances.ckeditor.focus();
			return;
		}
		document.board.action = "<c:url value='/eplatform/gscc/bizNoticeUpdate.do'/>";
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
	$(document).ready(function(){
		document.board.areaNo.value = "${result.areaNo}";
	});
</script>
<div class="subcontents">
	<form:form commandName="board" name="board" method="post" enctype="multipart/form-data">
		<table class="tablewrite">
			<colgroup>
				<col class="width120">
				<col class="width230">
				<col class="width120">
				<col class="width230">
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td colspan="3">
						<input type="text" name="nttSj" value="<c:out value="${result.nttSj}"/>" class="width566">
					</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">
						<input type="text" name="businessNm" value="<c:out value="${result.businessNm}"/>" class="width566">
					</td>
				</tr>
				<tr>
					<th>공고명</th>
					<td colspan="3">
						<input type="text" name="noticeNm" value="<c:out value="${result.noticeNm}"/>" class="width566">
					</td>
				</tr>
				<tr>
					<th>소속</th>
					<td>
						<input type="text" value="<c:out value="${result.orgnztNm}"/>" class="width200" readonly>
						<input type="hidden" name="orgnztId" value="<c:out value="${result.orgnztId}"/>">
					</td>
					<th>연락처</th>
					<td>
						<select name="areaNo" title="전화번호 첫번째 자리 선택" id="P_PHONE1">
							<option title="02" value="02">02</option>
							<option title="031" value="031">031</option>
							<option title="032" value="032">032</option>
							<option title="033" value="033">033</option>
							<option title="041" value="041">041</option>
							<option title="042" value="042">042</option>
							<option title="043" value="043">043</option>
							<option title="044" value="044">044</option>
							<option title="051" value="051">051</option>
							<option title="052" value="052">052</option>
							<option title="053" value="053">053</option>
							<option title="054" value="054">054</option>
							<option title="055" value="055">055</option>
							<option title="061" value="061">061</option>
							<option title="062" value="062">062</option>
							<option title="063" value="063">063</option>
							<option title="064" value="064">064</option>
						</select>
						&nbsp;
						<input name="middleTelNo" value="${result.middleTelNo}" title="전화번호 두번째 입력 칸" class="width50" id="P_PHONE2" type="text" maxlength="4">
						&nbsp;
						<input name="endTelNo" value="${result.endTelNo}" title="전화번호 세번째 입력 칸" class="width50" id="P_PHONE3" type="text" maxlength="4">
					</td>
				</tr>
				<tr>
					<fmt:parseDate var="acceptStartDt" value="${result.acceptStartDt}" pattern="yyyyMMdd" />
					<fmt:parseDate var="acceptEndDt" value="${result.acceptEndDt}" pattern="yyyyMMdd" />
					<fmt:parseDate var="businessStartDt" value="${result.businessStartDt}" pattern="yyyyMMdd" />
					<fmt:parseDate var="businessEndDt" value="${result.businessEndDt}" pattern="yyyyMMdd" />

					<th>접수기간</th>
					<td colspan="3">
						<input type="text" name="acceptStartDt" class="width200" value="<fmt:formatDate value="${acceptStartDt}" pattern="yyyy-MM-dd" />" placeholder="예)2016-01-01">
						<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].acceptStartDt);"> <i id="calImg" class="fa fa-calendar-check-o"></i>
						</a> ~
						<input type="text" name="acceptEndDt" class="width200" value="<fmt:formatDate value="${acceptEndDt}" pattern="yyyy-MM-dd" />" placeholder="예)2016-01-01">
						<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].acceptEndDt);"> <i id="calImg" class="fa fa-calendar-check-o"></i>
						</a>
					</td>
				</tr>
				<tr>
					<th>사업기간</th>
					<td colspan="3">
						<input type="text" name="businessStartDt" class="width200" value="<fmt:formatDate value="${businessStartDt}" pattern="yyyy-MM-dd" />" placeholder="예)2016-01-01">
						<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].businessStartDt);"> <i id="calImg" class="fa fa-calendar-check-o"></i>
						</a> ~
						<input type="text" name="businessEndDt" class="width200" value="<fmt:formatDate value="${businessEndDt}" pattern="yyyy-MM-dd" />" placeholder="예)2016-01-01">
						<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.forms[0], document.forms[0].businessEndDt);"> <i id="calImg" class="fa fa-calendar-check-o"></i>
						</a>
					</td>

				</tr>
				<tr>
					<th>상태</th>
					<td colspan="3">
						<select name="stateTp" class="width200">
							<option value="1" <c:if test="${result.stateTp eq '1'}">selected</c:if>>접수중</option>
							<option value="2" <c:if test="${result.stateTp eq '2'}">selected</c:if>>완료</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>내용</th>
					<td colspan="3">
						<textarea id="ckeditor" name="nttCn" class="width100p height250"><c:out value="${result.nttCn}" /></textarea>
					</td>
				</tr>
				<c:import url="/eplatform/gscc/selectBizNoticeFileInfsForUpdate.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${result.atchFileId}" />
				</c:import>
			</tbody>
		</table>

		<input type="hidden" name="returnUrl" value="<c:url value='/eplatform/gscc/BoardControllModify.do'/>" />
		<!-- 첨부파일 삭제 후 리턴 URL -->
		<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
		<input type="hidden" name="bbsId" value="<c:out value='${result.bbsId}'/>" />
		<input type="hidden" name="nttId" value="<c:out value="${result.nttId}"/>" />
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
		<c:if test="${anonymous != 'true'}">
			<input type="hidden" name="ntcrNm" value="dummy">
			<!--validator 처리를 위해 지정 -->
			<input type="hidden" name="password" value="dummy">
			<!-- validator 처리를 위해 지정 -->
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
		<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/BoardControll.do?bbsId=${bdMstr.bbsId}&bbsAttrbCode=BBSA03'/>'">취소</button>
		<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_egov_update();">저장</button>
	</div>
</div>
