<%@page import="java.util.ArrayList"%>
<%@page import="egovframework.com.cop.smt.djm.service.DeptJobCharger"%>
<%@page import="java.util.List"%>
<% 
/**
 * @Class Name : EgovDeptJobUpdt.jsp
 * @Description : 부서업무 수정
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

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="deptJobVO" staticJavascript="false" xhtml="true" cdata="false"/>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>요청업무</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
			<!-- <button type="button" class="btn cancel">취소</button> -->
		</div>
		<div class="fr">
			<button type="button" class="btn save">저장</button>
		</div>
	</div>

	<div class="subcontents top110 calc160">
	<form:form commandName="deptJobVO" name="deptJobVO" method="post" action="<c:url value='/cop/smt/djm/insertDeptJob.do' />" enctype="multipart/form-data">
		<form:hidden path="searchDeptId" value="${deptJobVO.searchDeptId}"/>
		<form:hidden path="deptJobId" value="${deptJobVO.deptJobId}"/>
		<form:hidden path="deptJobBxId" value="common"/>
		<form:hidden path="deptJobBxNm" value="common"/>
		<form:hidden path="deptId" value="111"/>
		<form:hidden path="deptNm" value="222"/>
		<form:hidden path="priort" value="1"/>
	<table class="tablewrite">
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
					<form:hidden path="deptJobRqesterId" value="${deptJobVO.deptJobRqesterId}"/>
					${deptJobVO.deptJobRqesterNm}
				</td>
			</tr>
			<tr>
				<th>업무내용<i class="fa fa-check" aria-hidden="true"></i></th>
				<td><form:textarea class="textArea width100p height300" path="deptJobCn" /></td>
			</tr>
			<tr>
				<th>업무담당자<i class="fa fa-check" aria-hidden="true"></i></th>
				<td>
					<%-- <%
					List<DeptJobCharger> chargerList = (List<DeptJobCharger>) request.getAttribute("deptJobChargerList");
					String chargerIds = "";
					String chargerNms = "";
					for (int i = 0, n = chargerList.size(); i < n; i++) {
						DeptJobCharger c = chargerList.get(i);
						if (i + 1 == n) {
							chargerIds += c.getChargerId();
							chargerNms += c.getChargerNm() + "(" + c.getOfcpsNm() + ")";
						} else {
							chargerIds += c.getChargerId() + ",";
							chargerNms += c.getChargerNm() + "(" + c.getOfcpsNm() + ")" + ",";
						}
					}
					%> --%>
					<c:set var="chargerIds" value=""/>
					<c:set var="chargerNms" value=""/>
					<c:forEach var="item" items="${deptJobChargerList }" varStatus="index">
						<c:choose>
							<c:when test="${index.index == 0 }">
								<c:set var="chargerIds" value="${chargerIds}${item.chargerId }"/>
								<c:set var="chargerNms" value="${chargerNms}${item.chargerNm}(${item.ofcpsNm })"/>
							</c:when>
							<c:otherwise>
								<c:set var="chargerIds" value="${chargerIds}${item.chargerId }"/>
								<c:set var="chargerNms" value=",${chargerNms}${item.chargerNm}(${item.ofcpsNm })"/>
							</c:otherwise>
						</c:choose>
					</c:forEach>
					<form:hidden path="chargerId" value="${chargerIds }"/>
					<form:input class="inputText width80p" path="chargerNm" readonly="true" value="${chargerNms}"/>
					<button type="button" class="btn charger">검색</button>
				</td>
			</tr>
			<tr>
				<th>긴급여부</th>
				<td><label>
						<form:radiobutton path="emrgCode" value="1" />
						긴급&nbsp;&nbsp;</label>
					<label>
						<form:radiobutton path="emrgCode" value="2" />
						보통&nbsp;&nbsp;</label>
					<label>
						<form:radiobutton path="emrgCode" value="3" />
						낮음&nbsp;&nbsp;</label></td>
			</tr>
			<tr>
				<th>보안여부</th>
				<td><label>
						<form:radiobutton path="scrtCode" value="1" id="scrtCode1"/>일반&nbsp;&nbsp;</label><label>
						<form:radiobutton path="scrtCode" value="2" id="scrtCode2"/>보안&nbsp;&nbsp;
						<form:password class="inputText width150 password scrtPw" path="scrtPw" placeholder="비밀번호를 입력해 주세요." /></label>
				</td>
			</tr>
		</tbody>
	</table>
	</form:form>
	</div>

	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
			<button type="button" class="btn cancel">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn save">저장</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">
(function() {
	/* 업무 담당자 선택 화면 */
	$('[name=deptJobVO]').on('click', '.charger', function() {
// 		var url = '<c:url value="/cop/smt/djm/selectChargerPopup.do"/>';
// 		window.open(url,'','scrollbars=yes,menubar=no,left=200,top=200,width=339,height=500, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var url = '<c:url value="/cop/smt/djm/selectChargerPopup.do"/>';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 500px; resizable=no;toolbar=no;location=no;status=no";
		retVal = window.showModalDialog(url, self, openParam);
		
		if(retVal)
		{	
			fnCallback(retVal);
		}
	});

	/* 저장 버튼 클릭 */
	$('.save').click(function() {
		fn_egov_update_deptjob();
	});

	/* 취소 버튼 클릭 */
	$('.cancel').click(function() {
		document.deptJobVO.action = "<c:url value='/cop/smt/djm/selectDeptJob.do'/>";
		document.deptJobVO.submit();
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		fn_egov_list_deptjob();
	});

	/* 저장 함수 */
	function fn_egov_update_deptjob() {
		if (!validateDeptJobVO(document.deptJobVO)){
			return;
		}

		if (confirm('<spring:message code="common.regist.msg" />')) {
			document.deptJobVO.action = "<c:url value='/cop/smt/djm/updateDeptJob.do'/>";
			document.deptJobVO.submit();
		}
	}

	/* 목록 화면 함수 */
	function fn_egov_list_deptjob(){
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

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
