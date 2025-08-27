<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!-- link href="<c:url value='/css/egovframework/com/com.css' />" rel="stylesheet" type="text/css"-->

<script type="text/javascript">
	function fn_egov_downFile(atchFileId, fileSn) {
		window.open("<c:url value='/cmm/fms/PortalFileDown.do?atchFileId="
				+ atchFileId + "&fileSn=" + fileSn + "'/>");
	}

	function fn_egov_deleteFile(atchFileId, fileSn) {
		forms = document.getElementsByTagName("form");

		for (var i = 0; i < forms.length; i++) {
			if (typeof (forms[i].atchFileId) != "undefined"
					&& typeof (forms[i].fileSn) != "undefined"
					&& typeof (forms[i].fileListCnt) != "undefined") {
				form = forms[i];
			}
		}

		//form = document.forms[0];
		form.atchFileId.value = atchFileId;
		form.fileSn.value = fileSn;
		if (confirm("정말로 파일을 삭제 하시겠습니까?") == true) {
			form.action = "<c:url value='/cmm/fms/deletePortalFileInfs.do'/>";
			form.submit();
		} else {
			return;
		}
	}

	function fn_egov_check_file(flag) {
		if (flag == "Y") {
			document.getElementById('file_upload_posbl').style.display = "block";
			document.getElementById('file_upload_imposbl').style.display = "none";
		} else {
			document.getElementById('file_upload_posbl').style.display = "none";
			document.getElementById('file_upload_imposbl').style.display = "block";
		}
	}
</script>

<!-- <form name="fileForm" action="" method="post" >  -->
<input type="hidden" name="atchFileId" value="${atchFileId}">
<input type="hidden" name="fileSn">
<input type="hidden" name="fileListCnt" id="fileListCnt"
	value="${fileListCnt}">

<!-- </form>  -->

<!--<title>파일목록</title> -->

<c:forEach var="fileVO" items="${fileList}" varStatus="status">
	<c:choose>
		<c:when test="${updateFlag=='Y'}">
		<div>
			<a
				href="javascript:fn_egov_downFile('<c:out value="${fileVO.atchFileId}"/>','<c:out value="${fileVO.fileSn}"/>')">
				<p style="line-height: 30px; margin-right: 10px; display: inline-block;">
				<c:out value="${fileVO.orignlFileNm}" />&nbsp;[<c:out
					value="${fileVO.fileMg}" />&nbsp;byte]
				</p>
			</a>
			<button type="button" class="btn fileplus"
				onclick="fn_egov_deleteFile('<c:out value="${fileVO.atchFileId}"/>','<c:out value="${fileVO.fileSn}"/>');">삭제</button>
		</div>
		</c:when>
		<c:otherwise>
		<div>
			<a
				href="javascript:fn_egov_downFile('<c:out value="${fileVO.atchFileId}"/>','<c:out value="${fileVO.fileSn}"/>')">
				<p style="line-height: 30px; margin-right: 10px; display: inline-block;">
				<c:out value="${fileVO.orignlFileNm}" />&nbsp;[<c:out
					value="${fileVO.fileMg}" />&nbsp;byte]
				</p>
			</a>
		</div>
		</c:otherwise>
	</c:choose>
</c:forEach>

