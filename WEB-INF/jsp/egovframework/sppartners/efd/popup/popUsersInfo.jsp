<%-- 화면 상단 --%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<title>${resultCode.codeIdNm }</title>
<!--[if lt IE 9]>
<script src="//html5shiv.googlecode.com/svn/trunk/html5.js"></script>
<![endif]-->
<%-- <link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css' />">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css' />"> --%>
<link href="<c:url value='/js/jstree/themes/default/style.css'/>"
	rel="stylesheet" type="text/css">
<script type="text/javascript"
	src="<c:url value='/js/jquery-2.0.0.min.js' /> "></script>
<script type="text/javascript"
	src="<c:url value='/js/jstree/jstree.js'/>"></script>
<script>
	jQuery(function() {
		$('#jstree').jstree({
			"types" : {
				"default" : {
					"icon" : "jstree-default-small jstree-folder"
				},
				"file" : {
					"icon" : "jstree-default-small jstree-file"
				}
			}
			 ,
			"plugins" : [ "types" ]
			/*"core" : {
				"animation" : 50,
				"strings" : {
					loading : "Loading ...",
					new_node : "새그룹"
				}
			} */
		}).on("loaded.jstree", function(event, data) {
			//console.log("loaded.jstree");
			// load후 처리될 event를 적어줍니다.
		}).on("select_node.jstree", function(event, data) {
			//console.log("select_node.jstree");
			// node가 select될때 처리될 event를 적어줍니다.​
		}).on("open_node.jstree", function(event, data) {
			//console.log("open_node.jstree");
			// node가 open 될때 처리될 event를 적어줍니다.​
		}).on("dblclick.jstree", function(event) {
			//console.log("dblclick.jstree");
			// node가 더블클릭 될때 처리될 event를 적어줍니다.​​
		}).on("create.jstree", function(e, data) {
			//console.log("create.jstree");
			// node가 create 될때 처리될 event를 적어줍니다.​​
		}).on("remove.jstree", function(e, data) {
			//console.log("remove.jstree");
			// node가 remove 될때 처리될 event를 적어줍니다.​​
		}).on("rename.jstree", function(e, data) {
			//console.log("rename.jstree");
			// node가 rename 될때 처리될 event를 적어줍니다.​​
		});
		
	});
	
	function fncSelect() {
		var parent = window.dialogArguments;
		if (jQuery('input[name="cmmnCode"]').is(':checked') == false) {
			alert('항목을 선택 해 주세요.');
			return;
		} else {
			var array = new Array();
			var code = jQuery('input[name="cmmnCode"]:checked').val();
			var codeNm = jQuery('input[name="cmmnCode"]:checked').parent()
					.next().html();
			var item = new Object();
			item.dbValue = code; // 코드ID값 : DB저장용
			item.hwpValue = codeNm; // 코드명값 : 한글 표시용
			array.push(item);

			var json = JSON.stringify(array); // Object 객체 Json으로 변환
			parent.showModalDialogCallback(json);
			self.close();
		}
	}
</script>
</head>
<body>
	<div id="jstree">
		<ul>
			<li>Root node 1
				<ul>
					<li data-jstree='{"type":"file"}'>Child node 1</li>
					<li>Child node 2</li>
				</ul>
			</li>
			<li>Root node 2</li>
		</ul>
	</div>
	<button type="button" class="btn" onClick="fncSelect();">선택</button>
	<button type="button" class="btn" onClick="self.close();">취소</button>
</body>
</html>