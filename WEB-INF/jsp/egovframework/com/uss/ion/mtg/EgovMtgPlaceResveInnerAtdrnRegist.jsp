<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator"
	uri="http://www.springmodules.org/tags/commons-validator"%>
<%@ taglib prefix="jwork"
	uri="http://www.egovframe.go.kr/tags/ext/jfile/jsp"%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper
			.getAuthenticatedUser();
%>

<!DOCTYPE html>
<html lang="ko">
	<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
	<base target="_self"/>
	<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<title>회의실 관리 내부참석자</title>
	
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
	<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
	
	<link href="<c:url value='/js/jstree/themes/default/style.css'/>" rel="stylesheet" type="text/css">
	<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jstree/jstree.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
	<script type="text/javascript">
		$(function() {
			var url = '<c:url value="/sppartners/org/popup.do"/>';
			jQuery.post(url, '', function(data) {
				var treeList = data.treeList;
				$.each(treeList, function(i, value) {
					if (value.id == 'root') {
						value.parent = '#';
					} else if (value.parent == '') {
						value.parent = '#';
					}
				});
				
				jQuery('#jstree').jstree({
					core : {
						'check_callback' : true,
						'data' : treeList
					},
					types : {
						'user_' : {
							icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"
						},
						'user' : {
							icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"
						},
						'dept' : {
							icon : 'jstree-default-small jstree-folder'
						},
						'default' : {
							icon : 'jstree-default-small jstree-folder'
						}
					}
					, "checkbox" : {
				      "keep_selected_style" : false
				    },
					plugins : [ 'types',"checkbox"]
				});
				$('#jstree').on('loaded.jstree', function() {
					$('#jstree').jstree(true).open_all();
				});
				var InnerAtdrnFrm = document.getElementsByName("InnerAtdrnUserId");
				
				jQuery('input[name="InnerAtdrnUserId"]').each(function(){
					jQuery('#jstree').jstree('check_node', jQuery('#'+jQuery(this).val()));
				})
				//jQuery('#jstree').jstree(true).close_all();
			});
		});
	
		function fnCallback() {
			var $tree = jQuery('#jstree').jstree(true);
			var selectedId = $tree.get_selected();
			var arr = new Array();
			for (var i = 0; i < selectedId.length; i++) {
				if ($tree.get_type(selectedId[i]) == 'user') {
					arr.push(selectedId[i]);
				}
			}
/* 			window.opener.fnEgovInnerAtdrnInsertCallback(arr);
			window.close(); */
			var retVal = arr;
			setReturnValue(retVal);
			window.returnValue = retVal;
	  		window.close();
		};
	</script>
	<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/adb/adb.js'/>"></script>
	</head>
	<body>
	<div class="popupwrap">
		<h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>회의참석자 선택</h3>
	</div>
	<div class="space20"></div>
	<table class="tableview">
		<colgroup>
			<col class="width100p">
		</colgroup>
		<tbody>
			<tr>
				<th>조직도</th>
			</tr>
			<tr>
				<td>
					<div id="jstree" class="space20" style="width:300px; height: 300px; margin: 10px;">
						<ul data-jstree='{"opened":true,"selected":true}'></ul>
					</div>
					<c:if test="${!empty InnerAtdrnUserId}">
						<c:forEach var="InnerAtdrnIdInfo" items="${InnerAtdrnUserId}" varStatus="status">
							<input name="InnerAtdrnUserId" type="hidden" value="${InnerAtdrnIdInfo}">
						</c:forEach>
					</c:if>
				</td>
			</tr>
		</tbody>
		<tfoot>
			<tr>
				<td align="right">
					<button type="button" class="btn" onclick="fnCallback();">저장</button>
				</td>
			</tr>
		</tfoot>
	</table>
</body>
</html>