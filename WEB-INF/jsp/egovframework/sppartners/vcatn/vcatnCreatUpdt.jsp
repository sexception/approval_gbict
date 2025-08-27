<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="vcatnCreat" staticJavascript="false" xhtml="true" cdata="false"/>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>휴가 생성 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 save">저장</button>
		</div>
	</div>

	<div class="subcontents">
		<div class="tabWrap">
			<ul class="tabmenu">
				<li class="actived" rel="tab1"><a href="#">조직도</a></li>
			</ul>
			<div class="tabmenuline"></div>
		</div>

		<div class="jstreeWrap">
			<div id="jstree"></div>
		</div>

		<div class="fr addbookWrap">
			<div class="space60"></div>
			<h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>휴가 생성 등록</h3>
			<form:form commandName="vcatnCreat" name="vcatnCreat" method="post">
			<input type="hidden" name="vcatnCreatId" value="${result.vcatnCreatId}">
			<table class="tableview">
				<colgroup>
					<col class="width150"/>
					<col class="widthauto"/>
				</colgroup>
				<tbody>
					<tr>
						<th>생성 휴가 일수<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" class="inputText width100 onlyNumber" name="vcatnCreatDaycnt" maxlength="2" value="${result.vcatnCreatDaycnt}"/>
						</td>
					</tr>
					<tr>
						<th>업무 사용자<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" class="inputText width100" name="userNm" value="${result.userNm}" readonly="readonly"/>
							<input type="hidden" name="esntlId" value="${result.esntlId}"/>
						</td>
					</tr>
					<tr>
						<th>생성년도<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" class="inputText width100 onlyNumber" name="creatYear" maxlength="4" value="${result.creatYear}"/>
						</td>
					</tr>
					<tr>
						<th>생성 휴가 구분<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<select class="selectText width150" name="vcatnCreatSe">
								<option value="REGULAR" <c:if test="${result.vcatnCreatSe eq 'REGULAR'}">selected</c:if>>정기생성휴가</option>
								<option value="SPECIAL" <c:if test="${result.vcatnCreatSe eq 'SPECIAL'}">selected</c:if>>대체생성휴가</option>
								<option value="YEARBEFORE" <c:if test="${result.vcatnCreatSe eq 'YEARBEFORE'}">selected</c:if>>이월생성휴가</option>
								<option value="ETC" <c:if test="${result.vcatnCreatSe eq 'ETC'}">selected</c:if>>기타휴가</option>
							</select>
						</td>
					</tr>
				</tbody>
			</table>
			</form:form>
		</div>
	</div>

</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {

	/* 트리 생성 */
	var url = '<c:url value="/sppartners/org/popup.do"/>';
	$.post(url, '', function(data) {
		var treeList = data.treeList;
		$.each(treeList, function(i, value) {
			if (value.id == 'root') {
				value.parent = '#';
			} else if (value.parent == '') {
				value.parent = '#';
			}
		});

		$('#jstree').jstree({
			core : {
				'check_callback' : true,
				'data' : treeList
			},
			types : {
				'default' : {icon : 'jstree-default-small jstree-folder'},
				'user_' : {icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"},
				'dept' : {icon : 'jstree-default-small jstree-folder'},
				'user' : {icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"}
			},
			plugins : ['types']
		});

		var $jstree = $('#jstree');

		$('#jstree').on('loaded.jstree', function() {
			$('#jstree').jstree(true).open_all();
		});

		/* 트리를 선택할 때마다 */
		$jstree.on('select_node.jstree', function(e, data) {
			var node = data.node;
			if (node.type == 'user') {
				$('[name=userNm]').val(node.text);
				$('[name=esntlId]').val(node.id);
			}
		});
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		var form = document.vcatnCreat;
		if(!validateVcatnCreat(form)){
			return;
		}else{
			$('#vcatnCreat').attr("action", "<c:url value='/sppartners/vcatnCreat/updateVcatnCreat.do'/>");
			$('#vcatnCreat').submit();
		}
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		location.href = "<c:url value='/sppartners/vcatnCreat/selectVcatnCreatList.do'/>";
	});

	/* 입력값 체크 */
	$('.onlyNumber').keyup(function() {
		var pattern = /^[0-9]+$/;
		var val = $(this).val();
		var result = '';
		for (var i = 0, n = val.length; i < n; i++) {
			var ch = val.charAt(i);
			if (pattern.test(ch)) {
				result += ch;
			} 
		}
		$(this).val(result);
	});
})();
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />