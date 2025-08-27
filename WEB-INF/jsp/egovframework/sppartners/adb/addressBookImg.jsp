<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ page session="false" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.egovframe.go.kr/tags/ext/jfile/jsp" prefix="jwork"%>

<html lang="ko">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>조직도</title>
<link href="<c:url value='/css/egovframework/com/com.css'/>" rel="stylesheet" type="text/css">
<link href="<c:url value='/css/egovframework/com/button.css'/>" rel="stylesheet" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>

<!-- JFILE -->
<link href="<c:url value="/resource/jfile/swfupload/css/custom.css" />" rel="stylesheet" type="text/css" />
<%-- <script type="text/javascript" src="<c:url value="/resource/jfile/jquery/1.3.2/jquery-1.3.2.min.js" />"></script> --%>
<script type="text/javascript" src="<c:url value="/resource/jfile/json.js" />"></script>
<script type="text/javascript" src="<c:url value="/resource/jfile/jwork/jwork.fileUpload.js" />"></script>
<script type="text/javascript" src="<c:url value="/resource/jfile/jwork/jwork.fileDownload.js" />"></script>
<script type="text/javascript" src="<c:url value="/resource/jfile/swfupload/swfupload/swfupload.js" />"></script>
<script type="text/javascript" src="<c:url value="/resource/jfile/swfupload/js/swfupload.queue.js" />"></script>

</head>
<body>

<jwork:fileuploader
	objectId="userImgUpload"
	uploadCompletedEvent="uploadCompleted"
	fileType="image"
	maxFileSize="100"
	maxFileCount="10"
	usePreview="false"
	useSecurity="false"
	uploadMode="db"/>
<br/>
<input type="button" onclick="imgUpload()" value="전송" style="width: 110px; height: 24px; font-size: 11px"/>
<input type="button" onclick="imgClose()" value="닫기" style="width: 110px; height: 24px; font-size: 11px"/>

<script type="text/javascript">
function imgUpload(){
	userImgUpload.startUpload();
}

function uploadCompleted(){
	userImgUpload.refresh();
	//opener.funSetUserImg(userImgUpload.fileId);

	var ctx = userImgUpload.ctx;
	var fileId = userImgUpload.fileId;
	var seq = 1;
	var beanId = userImgUpload.beanId;
	var uploadPathKey = userImgUpload.uploadPathKey;
	var useSecurity = userImgUpload.useSecurity;
	var uploadMode = userImgUpload.uploadMode;
	// /jfile/preview.do?fileId=15625d7715f58&fileSeq=1&beanId=null&uploadPathKey=&useSecurity=&uploadMode=db

	var agent = navigator.userAgent.toLowerCase();
	if (agent.indexOf("chrome") != -1) {
		$('#${param.prevId} > img', opener.document).attr("src", ctx + "/jfile/preview.do?fileId=" + fileId + "&fileSeq=" + seq+ "&beanId="+beanId+"&uploadPathKey="+uploadPathKey+"&useSecurity="+useSecurity+"&uploadMode="+uploadMode);
		$('[name=${param.name}]', opener.document).val(fileId);
	}
	else{
		$('#${param.prevId} > img', dialogArguments.document).attr("src", ctx + "/jfile/preview.do?fileId=" + fileId + "&fileSeq=" + seq+ "&beanId="+beanId+"&uploadPathKey="+uploadPathKey+"&useSecurity="+useSecurity+"&uploadMode="+uploadMode);
		$('[name=${param.name}]', dialogArguments.document).val(fileId);
	}
}

function imgClose() {
	window.close();
}
</script>

</body>
</html>
