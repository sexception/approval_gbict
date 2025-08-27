<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %> 
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<script type="text/javascript">
	function fncInsEmply() {
		var flag = "Y";
		
		jQuery("input[name='getPayEmplyVoList.name']:not(':first')").each(function (i) {
			if (jQuery(this).val() == "") {
				alert("이름을 입력해주세요");
				flag = "N";
				return false;
			}
		});
		
		jQuery("input[name='getPayEmplyVoList.emplyId']:not(':first')").each(function (i) {
			if (jQuery(this).val() == "") {
				alert("사원번호를 입력해주세요");
				flag = "N";
				return false;
			}
		});
		
		jQuery("input[name='getPayEmplyVoList.account']:not(':first')").each(function (i) {
			if (jQuery(this).val() == "") {
				alert("급여계좌번호를 입력해주세요");
				flag = "N";
				return false;
			}
		});
		
		jQuery("input[name='getPayEmplyVoList.email']:not(':first')").each(function (i) {
			if (jQuery(this).val() == "") {
				alert("이메일을 입력해주세요");
				flag = "N";
				return false;
			}
		});
		
		if (flag = "Y") {
			jQuery("input[name='getPayEmplyVoList.name']:not(':first')").each(function (i) {
				var names = $(this).attr('name').split('.');
				var rname = names[0] + '[' + i + '].' + names[1];
				$(this).attr('name', rname);
			});
			
			jQuery("input[name='getPayEmplyVoList.emplyId']:not(':first')").each(function (i) {
				var names = $(this).attr('name').split('.');
				var rname = names[0] + '[' + i + '].' + names[1];
				$(this).attr('name', rname);
			});
			
			jQuery("input[name='getPayEmplyVoList.account']:not(':first')").each(function (i) {
				var names = $(this).attr('name').split('.');
				var rname = names[0] + '[' + i + '].' + names[1];
				$(this).attr('name', rname);
			});
			
			jQuery("input[name='getPayEmplyVoList.email']:not(':first')").each(function (i) {
				var names = $(this).attr('name').split('.');
				var rname = names[0] + '[' + i + '].' + names[1];
				$(this).attr('name', rname);
			});
			
			jQuery("form[name='fm']").attr("action", "/sppartners/paySend/InsertEmply.do");
			jQuery("form[name='fm']").submit();
		}
	}
	
	//행 추가
	function fncAddTr(obj) {
		var tb = jQuery(obj).closest("tbody");
		var tr = jQuery("#cloneTr").clone();
		tr.removeAttr("style");
		tb.append(tr);
	}
	
	//추가 행 삭제
	function fncDelTr(obj) {
		jQuery(obj).closest('tr').remove();
	}
	
	//직원 삭제
	function fncDelEmply(obj) {
		param = {
			emplyId : $.trim(jQuery(obj).closest('tr').find('input[name="getPayEmplyVoList.emplyId"]').val())
		};
		
		jQuery.post("/sppartners/paySend/DelEmply.do", param, function(data) {
			
		})
		.success(function() { 
			alert("삭제되었습니다.");
			jQuery(obj).closest('tr').remove();
		}) 
		.error(function() { 
		}) 
		.complete(function() { 
		});
	}
	
	function fncModEmply(obj) {
		param = {
				emplyId : $.trim(jQuery(obj).closest('tr').find('input[name="getPayEmplyVoList.emplyId"]').val())
				, name : $.trim(jQuery(obj).closest('tr').find('input[name="getPayEmplyVoList.name"]').val())
				, account : $.trim(jQuery(obj).closest('tr').find('input[name="getPayEmplyVoList.account"]').val())
				, email : $.trim(jQuery(obj).closest('tr').find('input[name="getPayEmplyVoList.email"]').val())
		};
		
		jQuery.post("/sppartners/paySend/ModEmply.do", param, function(data) {
			
		})
		.success(function() { 
			alert("수정되었습니다.");
		}) 
		.error(function() { 
		}) 
		.complete(function() { 
		});
	}
</script>

<base target="_self">
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>급여목록 전송관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 save" onclick="fncInsEmply();">저장</button>
		</div>
	</div>
	<div class="subcontents">
	<div class="space10"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>직원 이메일관리
		</h3>
		<form name="fm" action="/sppartners/paySend/InsertEmply.do" method="post">		
			<table class="table_write" style="overflow: scroll;">
				<colgroup>
					<col>
					<col>
					<col width="30%">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>이름</th>
						<th>사원번호</th>
						<th>급여계좌번호</th>
						<th>이메일</th>
						<th>
							<span class="button" style="text-align: left;">
								<button type="button" class="btn_search width50 bgcolor13 create" onclick="fncAddTr(this);">추가</button>
							</span>
						</th>
					</tr>
					<tr id="cloneTr" style="display: none;">
						<td style="text-align: center;">
							<input type="text" class="inputText" name="getPayEmplyVoList.name">
						</td>
						<td style="text-align: center;">
							<input type="text" class="inputText" name="getPayEmplyVoList.emplyId">
						</td>
						<td style="text-align: center;">
							<input type="text" class="inputText" name="getPayEmplyVoList.account" style="width:100%;">
						</td>
						<td style="text-align: center;">
							<input type="text" class="inputText" name="getPayEmplyVoList.email" style="width:100%;">
						</td>
						<td style="text-align: center;">
							<span class="button" style="text-align: left;">
								<button class="btn_search width50 bgcolor13 create" class="inputText" type="button" onclick="fncDelTr(this)">삭제</button>
							</span>
						</td>
					</tr>
					<c:forEach var="list" items="${list }" varStatus="status">
						<tr>
							<td style="text-align: center;">
								<input type="text" class="inputText" name="getPayEmplyVoList.name" value="${list.name }">
							</td>
							<td style="text-align: center;">
								<input type="text" class="inputText" name="getPayEmplyVoList.emplyId" value="${list.emplyId } " readonly="readonly">
							</td>
							<td style="text-align: center;">
								<input type="text" class="inputText" name="getPayEmplyVoList.account" value="${list.account }" style="width:100%;">
							</td>
							<td style="text-align: center;">
								<input type="text" class="inputText" name="getPayEmplyVoList.email" value="${list.email }" style="width:100%;">
							</td>
							<td style="text-align: center;">
								<span class="button" style="text-align: left;">
									<button class="btn_search width50 bgcolor13 create" type="button" onclick="fncModEmply(this);">수정</button>
								</span>
								<span class="button" style="text-align: left;">
									<button class="btn_search width50 bgcolor13 create" type="button" onclick="fncDelEmply(this);">삭제</button>
								</span>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</form>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />