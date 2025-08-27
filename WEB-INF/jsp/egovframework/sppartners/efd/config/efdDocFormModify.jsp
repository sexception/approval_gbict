<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<%
	/**
  * @Class Name  : docFormModify.jsp
  * @Description : docFormModify 화면
  * @Modification Information
  * @
  * @  수정일     수정자                   수정내용
  * @ -------    --------    ---------------------------
  * @ 2016.07.16  임종호                  최초 생성
  *
  *  @author 임종호
  *  @since 2016.07.06
  *  @version 1.0
  *  @see
  *
  */
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javascript" src="<c:url value='/validator.do'/>"></script>
<validator:javascript formName="docFormVO" staticJavascript="false" xhtml="true" cdata="false"/>

<script type="text/javaScript">
	/* ********************************************************
	* 초기화
	******************************************************** */
	jQuery(function() {
	});
	/* ********************************************************
	* 저장처리화면
	******************************************************** */
	function fn_modify_DocForm(form) {
		if(confirm("<spring:message code="common.save.msg" />")){
			if(!validateDocFormVO(form)){
				return;
			}else{
				//form.cmd.value = "Regist";
				
				/* // 결재순서 셋팅
				for (var i = 1; i <= 5; i++) {
					var sanctnerCnt = 1;
					var spprtrCnt = 1;
					var ccCnt = 1;
					var rcverCnt = 1;
					
					jQuery('[name="docFormsanctnLnList.sanctnTy"]:not(":first")').each(function() {
						var $select = jQuery(this).closest('tr').find('select').eq(0);
						if( jQuery(this).val() == 'SANCTNER' ) {
							if( $select.val() == i ) {
								var dom = '<input type="hidden" name="docFormsanctnLnList.sanctnOrdr" value="'+sanctnerCnt+'_'+$select.val()+'" />';
								jQuery(this).closest('tr').find('td').eq(0).append(dom);
								sanctnerCnt++;
							}
						}
						if( jQuery(this).val() == 'SPPRTR' ) {
							if( $select.val() == i ) {
								var dom = '<input type="hidden" name="docFormsanctnLnList.sanctnOrdr" value="'+spprtrCnt+'_'+$select.val()+'" />';
								jQuery(this).closest('tr').find('td').eq(0).append(dom);
								spprtrCnt++;
							}
						}
						if( jQuery(this).val() == 'CC' ) {
							if( $select.val() == i ) {
								var dom = '<input type="hidden" name="docFormsanctnLnList.sanctnOrdr" value="'+ccCnt+'_'+$select.val()+'" />';
								jQuery(this).closest('tr').find('td').eq(0).append(dom);
								ccCnt++;
							}
						}
						if( jQuery(this).val() == 'RCVER' ) {
							if( $select.val() == i ) {
								var dom = '<input type="hidden" name="docFormsanctnLnList.sanctnOrdr" value="'+rcverCnt+'_'+$select.val()+'" />';
								jQuery(this).closest('tr').find('td').eq(0).append(dom);
								rcverCnt++;
							}
						}
					});
				} */
				
				// 변수명 변경
				jQuery('#docFormTbody').find('input[name="docFormParamList.hwpParam"]:not(":first")').each(function(i) {
					fncRename(this, i);
				});
				jQuery('#docFormTbody').find('input[name="docFormParamList.dbParam"]:not(":first")').each(function(i) {
					fncRename(this, i);
				});
				jQuery('#docFormTbody').find('select[name="docFormParamList.fnct"]:not(":first")').each(function(i) {
					fncRename(this, i);
				});
				/* jQuery('#docFormTbody').find('input[name="docFormParamList.fnct"]:not(":first")').each(function(i) {
					fncRename(this, i);
				}); */
				
				/* jQuery('#sanctnLnTbody').find('[name="docFormsanctnLnList.sanctnOrdr"]:not(":first")').each(function(i){
					fncRename(this, i);
				});
				jQuery('#sanctnLnTbody').find('[name="docFormsanctnLnList.sanctnTy"]:not(":first")').each(function(i){
					fncRename(this, i);
				});
				jQuery('#sanctnLnTbody').find('[name="docFormsanctnLnList.sanctnerId"]:not(":first")').each(function(i){
					fncRename(this, i);
				});
				jQuery('#sanctnLnTbody').find('[name="docFormsanctnLnList.rspofcId"]:not(":first")').each(function(i){
					fncRename(this, i);
				}); */
				
				form.action = "<c:url value='/efd/config/DocFormModify.do'/>";
				reNameAtchFile();
				form.submit();
			}
		}
	}
	
	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fn_list_DocForm(){
		location.href = "<c:url value='/efd/config/DocFormList.do'/>";
	}
	
	/* ********************************************************
	* 문서양식변수 추가
	******************************************************** */
	function fncAddDocParam(obj) {
		var tbody = jQuery(obj).closest('tbody');
		var tr = tbody.find('tr').first();
		//var tr = jQuery('#trDocParam');
		tbody.find('tr').last().prev()
			.after(tr.clone().removeAttr('style'));
	}
	
	/* ********************************************************
	* 문서양식변수 삭제
	******************************************************** */
	function fncDelDocParam(obj) {
		jQuery(obj).closest('tr').remove();
	}
	
	/*
	 * object의 name 속성을 재정의한다.(배열로 만들기 위함)
	 */
	function fncRename(obj, i) {
		var names = jQuery(obj).attr('name').split('.');
		var rname = names[0] + '[' + i + '].' + names[1];
		jQuery(obj).attr('name', rname);
	}
	
	/* ********************************************************
	* 문서양식결재선 추가
	******************************************************** */
	function fncAddDocSanctnLn(obj) {
		var tbody = jQuery(obj).closest('tbody');
		var tr = tbody.find('tr').first();
		tbody.find('tr').last().prev()
			.after(tr.clone().removeAttr('style'));
	}
	
	/* ********************************************************
	* 문서양식결재선 삭제
	******************************************************** */
	function fncDelDocSanctnLn(obj) {
		jQuery(obj).closest('tr').remove();
	}
	
	/* ********************************************************
	* 사용자선택 팝업창
	******************************************************** */
	var userBtn;
	function fncPopUserOne(obj) {
		window.open("<c:url value='/popup/popUserOne.do'/>", 'userOne', 'scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
		userBtn = jQuery(obj);
	}
	/* ********************************************************
	* 사용자선택 콜백 함수
	******************************************************** */
	function showModalDialogCallback(retVal) {
		var result = jQuery.parseJSON(retVal);
		
		userBtn.closest('td').find('span').remove();
		var dom = '<span><input type="hidden" name="docFormsanctnLnList.sanctnerId" value="'+ result.esntlId +'" />'
				+ result.userNm + '(' + result.orgnztNm + ')</span>';
		userBtn.closest('td').prepend(dom);
	}
	/* ********************************************************
	* 결재자 삭제 함수
	******************************************************** */
	function fncDelSanctner(obj) {
		var span = jQuery(obj).closest('span');
		span.empty();
		span.append('<input type="hidden" name="docFormsanctnLnList.sanctnerId" />');
	}
</script>
<!-- 컨텐츠영역 -->
<form:form commandName="docFormVO" name="docFormVO" method="post" enctype="multipart/form-data">
	<input name="cmd" type="hidden" value="Modify">
	<input name="docFormId" type="hidden" value="<c:out value='${docFormVO.docFormId}'/>">
	
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>문서양식관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fn_list_DocForm();">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fn_modify_DocForm(document.docFormVO);">저장</button>
		</div>
	</div>
	<div class="subcontents">
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>순번</th>
					<td>
						<form:select path="formOrdr" cssClass="selectText width100">
							<c:forEach begin="1" end="20" var="item">
								<form:option value="${item }" label="${item }"/>
							</c:forEach>
						</form:select>
					</td>
				</tr>
				<tr>
					<th>양식유형<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:select path="formTy" cssClass="selectText width150">
							<form:option value="" label="선택"/>
							<form:options items="${formTy }" itemValue="code" itemLabel="codeNm"/>
						</form:select>
						<div><form:errors path="formTy" cssClass="error"/></div>
					<!-- <input type="text" class="inputText width100p"> -->
					</td>
				</tr>
				<tr>
					<th>양식명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="formSj" title="양식명" size="60" maxlength="60" class="inputText width100p"/>
	      				<div><form:errors path="formSj"/></div>
					</td>
				</tr>
				<tr>
					<th>양식설명</th>
					<td>
						<form:textarea path="formDc" title="양식설명" class="textArea width100p height300"/>
	      				<div><form:errors path="formDc"/></div>
					</td>
				</tr>
				<tr>
					<th>보존연한</th>
					<td>
						<form:select path="prsrvTrm" cssClass="selectText width100">
	    					<form:option value="99" label="영구"/>
	    					<form:option value="1" label="1년"/>
	    					<form:option value="3" label="3년"/>
	    					<form:option value="5" label="5년"/>
	    					<form:option value="10" label="10년"/>
	    				</form:select>
					</td>
				</tr>
				<tr>
					<th>보안구분</th>
					<td>
						<form:select path="scrtyAt" cssClass="selectText width100">
	    					<form:option value="Y" label="공개"/>
	    					<form:option value="N" label="비공개"/>
	    				</form:select>
					</td>
				</tr>
				<tr>
					<th>사용여부</th>
					<td>
						<form:select path="useAt" cssClass="selectText width100">
	    					<form:option value="Y" label="사용"/>
	    					<form:option value="N" label="미사용"/>
	    				</form:select>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space30"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="table_write" id="atchFile">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${docFormVO.atchFileId}" />
				</c:import>
				<tr>
					<th>첨부파일</th>
					<td class="padleft10">
						<input name="" class="inputFile width300 atchFile" type="file">
					</td>
				</tr>
			</tbody>
		</table>
		
		<c:if test="${empty docFormVO.atchFileId}">
		  	<input name="atchFileAt" type="hidden" value="N">
	  	</c:if>

	  	<c:if test="${not empty docFormVO.atchFileId}">
	  		<input name="atchFileAt" type="hidden" value="Y">
	  	</c:if>
	  	
	  	<!-- 첨부파일 개수 설정을 위한 Hidden 설정 -->
		<input type="hidden" name="returnUrl" value="<c:url value='/efd/config/DocFormModifyView.do'/>" >
		
		<%-- <div class="space30"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>문서양식결재선
		</h3>
		<table class="tableview">
			<colgroup>
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="width300">
				<col class="width150">
			</colgroup>
			<thead>
				<tr>
					<th>결재순서</th>
					<th>결재유형</th>
					<th>결재자ID</th>
					<th>직책명</th>
					<th>삭제</th>
				</tr>
			</thead>
			<tbody id="sanctnLnTbody">
				<tr style="display: none;">
					<td class="alignC">
						<select class="selectText" name="docFormsanctnLnList.sanctnOrdr">
							<c:forEach var="sel" begin="1" end="5">
								<option value="${sel }">${sel }</option>
							</c:forEach>
						</select>
					</td>
					<td class="alignC">
						<select name="docFormsanctnLnList.sanctnTy">
							<c:forEach var="item" items="${sanctnTy }">
								<option value="${item.code }">${item.codeNm }</option>
							</c:forEach>
						</select>
					</td>
					<td class="alignC">
						<span><input type="hidden" name="docFormsanctnLnList.sanctnerId"/></span>
						<button type="button" class="btn" onClick="fncPopUserOne(this);">결재자선택</button>
					</td>
					<td class="alignC">
						<select name="docFormsanctnLnList.rspofcId">
							<option value="">선택</option>
							<c:forEach var="item" items="${rspofcId }">
								<option value="${item.code }">${item.codeNm }</option>
							</c:forEach>
						</select>
					</td>
					<td class="alignC"><input type="button" class="btn" value="삭제" onclick="fncDelDocSanctnLn(this);"></td>
				</tr>
				<c:forEach var="sanctn" items="${sanctnLnList }">
					<tr>
						<td class="alignC">
							<select class="selectText" name="sanctnOrdr">
								<c:forEach var="sel" begin="1" end="5">
									<option value="${sel }" <c:if test="${sel eq fn:split(sanctn.sanctnOrdr, '_')[1] }">selected</c:if>>${sel }</option>
								</c:forEach>
							</select>
						</td>
						<td class="alignC">
							<select name="docFormsanctnLnList.sanctnTy">
								<c:forEach var="item" items="${sanctnTy }">
									<option value="${item.code }" <c:if test="${sanctn.sanctnTy eq item.code }">selected</c:if>>${item.codeNm }</option>
								</c:forEach>
							</select>
						</td>
						<td class="alignC">
							<c:choose>
								<c:when test="${not empty sanctn.sanctnerId }">
									<span><input type="hidden" name="docFormsanctnLnList.sanctnerId" value="${sanctn.sanctnerId }"/>${sanctn.userNm }(${sanctn.orgnztNm }) <a href="#" onclick="fncDelSanctner(this);">x</a></span>
								</c:when>
								<c:otherwise>
									<span><input type="hidden" name="docFormsanctnLnList.sanctnerId" /></span>
								</c:otherwise>
							</c:choose>
								
							
							<button type="button" class="btn" onClick="fncPopUserOne(this);">결재자선택</button>
						</td>
						<td class="alignC">
							<select name="docFormsanctnLnList.rspofcId">
								<option value="">선택</option>
								<c:forEach var="item" items="${rspofcId }">
									<option value="${item.code }" <c:if test="${sanctn.rspofcId eq item.code }">selected</c:if>>${item.codeNm }</option>
								</c:forEach>
							</select>
						</td>
						<td class="alignC"><input type="button" class="btn" value="삭제" onclick="fncDelDocSanctnLn(this);"></td>
					</tr>
				</c:forEach>
				<tr>
					<td colspan="5" class="alignC"><input type="button" class="btn" value="추가" onclick="fncAddDocSanctnLn(this);"></td>
				</tr>
			</tbody>
		</table> --%>
		
		<div class="space30"></div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>문서양식관리 변수
		</h3>
		<table class="table_view">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="width150">
				<col class="width100">
			</colgroup>
			<thead>
				<tr>
					<th>테이블명</th>
					<td colspan="3"><form:input path="tableName" title="테이블명" size="60" maxlength="60" class="inputText width100p"/></td>
				</tr>
				<tr>
					<th>한글변수</th>
					<th>DB변수</th>
					<th>기능</th>
					<th>삭제</th>
				</tr>
			</thead>
			<tbody id="docFormTbody">
				<tr id="trDocParam" style="display: none;">
					<td><input type="text" name="docFormParamList.hwpParam" value="" title="한글변수" size="20" maxlength="20" class="inputText width100p"/></td>
					<td><input type="text" name="docFormParamList.dbParam" value="" title="DB변수" size="20" maxlength="20" class="inputText width100p"/></td>
					<td class="alignC">
						<select name="docFormParamList.fnct" class="selectText width200">
							<option value="">없음</option>
							<option value="<c:url value='/popup/popCallEogvCal.do'/>">달력</option>
							<option value="<c:url value='/popup/popCmmnCode.do?type=one&codeId=COM056'/>">휴가구분</option>
							<option value="<c:url value='/popup/popCmmnCode.do?type=one&codeId=COM107'/>">초과근무종류구분</option>
						</select>
						<!-- <input type="text" name="docFormParamList.fnct" value="" title="기능" size="55" maxlength="100" class="inputText width100p"/> -->
					</td>
					<td class="alignC"><input type="button" class="btn_search width50 bgcolor13" value="삭제" onclick="fncDelDocParam(this);"></td>
				</tr>
				<c:forEach var="item" items="${paramList }">
					<tr>
						<td><input type="text" name="docFormParamList.hwpParam" value="${item.hwpParam }" title="한글변수" size="20" maxlength="20" class="inputText width100p"/></td>
						<td><input type="text" name="docFormParamList.dbParam" value="${item.dbParam }" title="DB변수" size="20" maxlength="20" class="inputText width100p"/></td>
						<td class="alignC">
							<select name="docFormParamList.fnct" class="selectText width200">
								<option value="">없음</option>
								<option value="<c:url value='/popup/popCallEogvCal.do'/>" <c:if test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCallEogvCal.do')}">selected</c:if>>달력</option>
								<option value="<c:url value='/popup/popCmmnCode.do?type=one&codeId=COM056'/>" <c:if test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCmmnCode.do?type=one&codeId=COM056')}">selected</c:if>>휴가구분</option>
								<option value="<c:url value='/popup/popCmmnCode.do?type=one&codeId=COM107'/>" <c:if test="${item.fnct eq pageContext.request.contextPath.concat('/popup/popCmmnCode.do?type=one&codeId=COM107')}">selected</c:if>>초과근무종류구분</option>
							</select>
							<%-- <input type="text" name="docFormParamList.fnct" value="${item.fnct }" title="기능" size="55" maxlength="100" class="inputText width100p"/> --%>
						</td>
						<td class="alignC"><input type="button" class="btn_search width50 bgcolor13" value="삭제" onclick="fncDelDocParam(this);"></td>
					</tr>
				</c:forEach>
				<tr>
					<td colspan="4" class="alignC"><input type="button" class="btn_search width50 bgcolor13" value="추가" onclick="fncAddDocParam(this);"></td>
				</tr>
			</tbody>
		</table>
	</div>
	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="fn_list_DocForm();">목록</button>
      	</div>
      	<div class="fr">
        	<button type="button" class="btn" onClick="fn_modify_DocForm(document.docFormVO);">저장</button>
      	</div>
    </div> -->
</div>
</form:form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />