<%@page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@page import="egovframework.com.cmm.LoginVO"%>
<% 
/**
 * @Class Name : EgovDeptJobRegist.jsp
 * @Description : 부서업무 등록
 * @Modification Information
 * @
 * @  수정일      수정자            수정내용
 * @ -------        --------    ---------------------------
 * @ 2010.07.12   장철호          최초 생성
 *
 *  @author 공통컴포넌트개발팀 장철호
 *  @since 2010.07.12
 *  @version 1.0 
 *  @see
 *  
 */
%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("deptJobRqesterId", user.getUniqId());
	pageContext.setAttribute("deptJobRqesterNm", user.getName());
%>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="deptJobVO" staticJavascript="false" xhtml="true" cdata="false"/>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>업무요청</h2>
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
	<form:form commandName="deptJobVO" name="deptJobVO" method="post" action="<c:url value='/cop/smt/djm/insertDeptJob.do' />" enctype="multipart/form-data">
		<form:hidden path="searchDeptId" value="${deptJobVO.searchDeptId}"/>
		<form:hidden path="deptJobBxId" value="common"/>
		<form:hidden path="deptJobBxNm" value="common"/>
		<form:hidden path="deptId" value="111"/>
		<form:hidden path="deptNm" value="222"/>
		<form:hidden path="priort" value="1"/>
	<table class="table_write">
		<colgroup>
			<col class="width200">
			<col class="widthauto">
		</colgroup>
		<tbody>
			<tr>
				<th>업무명<i class="fa fa-check" aria-hidden="true"></i></th>
				<td>
					<form:input class="inputText width100p" path="deptJobNm"/>
				</td>
			</tr>
			<tr>
				<th>업무요청자</th>
				<td>
					<form:hidden path="deptJobRqesterId" value="${deptJobRqesterId}"/>
					${deptJobRqesterNm}
				</td>
			</tr>
			<tr>
				<th>업무내용<i class="fa fa-check" aria-hidden="true"></i></th>
				<td><form:textarea class="textArea width100p height300" path="deptJobCn" /></td>
			</tr>
			<tr>
				<th>업무담당자<i class="fa fa-check" aria-hidden="true"></i></th>
				<td>
					<form:hidden path="chargerId" />
					<form:input class="inputText width200" path="chargerNm" readonly="true"/>
					<button type="button" class="btn_search width50 bgcolor13 charger">검색</button>
				</td>
			</tr>
			<tr>
				<th>긴급여부</th>
				<td><label class="c_grap c_grap_red">
						<form:radiobutton path="emrgCode" value="1" />
						긴급&nbsp;&nbsp;</label>
					<label class="c_grap c_grap_blue">
						<form:radiobutton path="emrgCode" value="2" checked="true"/>
						보통&nbsp;&nbsp;</label>
					<label class="c_grap c_grap_gray">
						<form:radiobutton path="emrgCode" value="3" />
						낮음&nbsp;&nbsp;</label></td>
			</tr>
			<tr>
				<th>보안여부</th>
				<td><label class="c_grap c_grap_gray">
						<form:radiobutton path="scrtCode" value="1" id="scrtCode1" checked="true"/>일반&nbsp;&nbsp;</label>
					<label class="c_grap c_grap_red">
						<form:radiobutton path="scrtCode" value="2" id="scrtCode2"/>보안&nbsp;&nbsp;
					</label>&nbsp;
					<form:password class="inputText width200 password scrtPw" path="scrtPw" placeholder="비밀번호를 입력해 주세요." />
				</td>
			</tr>
		</tbody>
	</table>
	</form:form>
	</div>

	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn save">저장</button>
		</div>
	</div> -->
</div>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javascript">
(function() {
	/* 업무 담당자 선택 화면 */
	$('[name=deptJobVO]').on('click', '.charger', function() {
		var retVal;
		var url = '<c:url value="/cop/smt/djm/selectChargerPopup.do"/>';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 500px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);

// 		var retVal;
// 		var url = '<c:url value="/cop/smt/djm/selectChargerPopup.do"/>';
// 		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 500px; resizable=no;toolbar=no;location=no;status=no";
// 		retVal = window.showModalDialog(url, self, openParam);
		
// 		if(retVal)
// 		{	
// 			fnCallback(retVal);
// 		}
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		fn_egov_insert_deptjob();
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		fn_egov_list_deptjob();
	});

	/* 저장 함수 */
	function fn_egov_insert_deptjob() {
		if (!validateDeptJobVO(document.deptJobVO)){
			return;
		}

		if (confirm('<spring:message code="common.regist.msg" />')) {
			document.deptJobVO.action = "<c:url value='/cop/smt/djm/insertDeptJob.do'/>";
			document.deptJobVO.submit();
		}
	}

	/* 목록 함수 */
	function fn_egov_list_deptjob() {
		document.deptJobVO.action = "<c:url value='/cop/smt/djm/selectDeptJobList.do'/>";
		document.deptJobVO.submit();
	}

	/* 일반, 보안 버튼 클릭 */
	$(".scrtPw").attr('disabled', true);
	$('#scrtCode1').click(function() {
		$(".scrtPw").attr('disabled', true);
	});
	$('#scrtCode2').click(function() {
		$(".scrtPw").attr('disabled', false);
	});
})();
</script>
	<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
