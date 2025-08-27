<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<base target="_self"/>
<title>사용자 선택</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link href="<c:url value='/js/jstree/themes/default/style.css'/>" rel="stylesheet" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
</head>
<body>
	<div class="popupwrap">
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>사용자 선택
		</h3>
		<div class="space20"></div>
		<table class="tableview" id="cptn">
			<colgroup>
				<col class="width200">
				<col>
			</colgroup>
			<thead>
				<tr>
					<th>조직도</th>
					<th>사업 참여율 등록 현황</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td>
						<div class="jstreePopup">
							<div id=render style="height: 350px;"></div>
						</div>
					</td>
					<td>
						<table class="tablewriteline">
							<colgroup>
								<col class="width50">
								<col class="width80">
								<col>
								<col class="width150">
								<col class="width70">
							</colgroup>
							<thead>
								<tr>
									<th>번호</th>
									<th>성명</th>
									<th>사업명</th>
									<th>참여기간</th>
									<th>참여율</th>
								</tr>
							</thead>
							<tbody id="tbody">

								<c:if test="${empty partcptnList}">
									<tr>
										<td colspan="5">참여율에대한 정보가 없습니다.</td>
									</tr>
								</c:if>
								<c:forEach var="result" items="${partcptnList}" varStatus="status">
									<tr>
										<td>
											<c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage + status.index) }" />
										</td>
										<td>
											<c:out value="${result.usernm}" />
										</td>
										<td>
											<c:out value="${result.task_name}" />
										</td>
										<td>
											<fmt:parseDate var="sdate" value="${result.partcptnsdate}" pattern="yyyyMMdd" />
											<fmt:parseDate var="edate" value="${result.partcptnedate}" pattern="yyyyMMdd" />
											<fmt:formatDate value="${sdate}" pattern="yy.MM.dd" />
											~
											<fmt:formatDate value="${edate}" pattern="yy.MM.dd" />
										</td>
										<td>
											<c:out value="${result.partcptnpt}" />
											%
										</td>
									</tr>
								</c:forEach>
						</table>
						<div class="pageNum">
							<div id="paging">
								<c:if test="${not empty partcptnList}">
									<ul class="pagination pagination-sm">
										<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fn_egov_select_noticeList" />
									</ul>
								</c:if>
							</div>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn save">선택</button>
			</div>
		</div>
	</div>
	<%@ include file="/html/egovframework/com/sppartners/adb/template_jstree.html"%>
	<script>
		function nodeClick() {
			document.ajaxForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/selectPopupTbPartcptn.do'/>";
			document.ajaxForm.submit();
		}

		(function() {
			var url = '<c:url value="/sppartners/adb/selectAdbTreeListString.do" />';
			var param = 'treeId=INTERNAL';
			$.post(url, param, function(data) {
				$('#render').html($.templates("#jstree").render({
					'jstree' : data
				}));
				$('#jstree').jstree({
					core : {
						check_callback : true
					},
					types : {
						'default' : {
							icon : 'jstree-default-small jstree-folder'
						},
						'user_' : {
							icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"
						},
						'dept' : {
							icon : 'jstree-default-small jstree-folder'
						},
						'user' : {
							icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"
						}
					},
					plugins : [ 'types' ]
				}).bind("select_node.jstree", function(e, data) {
					console.log(data);
					var $tree = $('#jstree').jstree(true);
					var selectedIds = $tree.get_selected();
					$("#esntlid").val(selectedIds);
					$("#usernm").val($tree.get_text(selectedIds));
					nodeClick();
				});
				jQuery('#jstree').jstree(true).open_all();
			});

			/* 저장 버튼 클릭 */
			$('.save').click(function() {
				var $tree = $('#jstree').jstree(true);
				var selectedIds = $tree.get_selected();
				var retVal = "${searchVO.esntlid}" + "|" + "${searchVO.usernm}";
				setReturnValue(retVal);
				window.returnValue = retVal;
		  		window.close();
			});
		})();

	</script>

	<form name="ajaxForm" method="post">
	<input type="hidden" id="usernm" name="usernm" value="${searchVO.usernm}" />
		<input type="hidden" id="esntlid" name="esntlid" value="${searchVO.esntlid}" />
		<input type="hidden" id="taskReqstSeq" name="taskReqstSeq" value="${searchVO.taskReqstSeq}" />
	</form>
</body>
</html>