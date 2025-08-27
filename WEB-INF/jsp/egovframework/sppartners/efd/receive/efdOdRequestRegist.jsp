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
  * @Class Name  : efdOdRequestRegist.jsp
  * @Description : efdOdRequestRegist 화면
  * @Modification Information
  * @
  * @  수정일       수정자                   수정내용
  * @ -------      --------    ---------------------------
  * @ 2016.10.27  	임종호                  최초 생성
  *
  *  @author 임종호
  *  @since 2016.10.27
  *  @version 1.0
  *  @see
  *
  */
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<script type="text/javascript" src="<c:url value='/js/multiFile.js' /> "></script>
<script type="text/javascript" src="<c:url value='/validator.do'/>"></script>
<validator:javascript formName="odRequestVO" staticJavascript="false" xhtml="true" cdata="false"/>
		
<script type="text/javaScript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	jQuery(function() {
		
		// 첨부파일
		var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
		multi_selector.addElement(document.getElementById('egovComFileUploader'));
		
		var now = new Date();
		var nowFormat = now.getFullYear() + "-" + ("0" + (now.getMonth() + 1)).slice(-2) + "-" + ("0" + now.getDate()).slice(-2);
		jQuery('input[name="rceptDate"]').val(nowFormat);
	});
	
	/* ********************************************************
	* 저장처리화면
	******************************************************** */
	function fn_regist_DocForm(form) {
		if(confirm("<spring:message code="common.save.msg" />")){
			if(!validateOdRequestVO(form)){
				return;
			}else{
				//form.cmd.value = "Regist";
				
				form.chargerNm.value = jQuery(form).find('select[name="chargerId"] option:selected').text(); 
				form.action = "<c:url value='/efd/receive/OdRequestRegist.do'/>";
				reNameAtchFile();
				form.submit();
			}
		}
	}
	
	/* ********************************************************
	* 목록 으로 가기
	******************************************************** */
	function fn_list_DocForm(){
		document.odRequestVO.action = "<c:url value='/efd/receive/OdRequestList.do'/>";
		document.odRequestVO.submit();
	}
	
	// 달력 반복일때 가능하게 수정
	function fncCalendarMulti(obj, form) {
		fn_egov_NormalCalendar(form, jQuery(obj).prev().get(0), jQuery(obj).prev().get(0));
	}
	function fncFormSelUser() {
		var pUrl = "<c:url value='/popup/popUserOne.do'/>";
		window.open(pUrl,'','scrollbars=yes,menubar=no,left=200,top=200,width=310,height=580, resizable=no,toolbar=no,location=no,status=no');
	}

	function showModalDialogCallback(returnValue) {
		var result = jQuery.parseJSON(returnValue);
		jQuery('input[name="chargerNm"]').val(result.orgnztNm + ' ' + result.userNm + ' ' + result.rspofcNm);
		jQuery('input[name="chargerId"]').val(result.esntlId);
	}
	
	//달력 함수
	$(function() {
		$(".datepic").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+10', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
		  defaultDate: new Date(),
		  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
		  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
		  showButtonPanel: true,
		  closeText: '닫기',
		  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
		  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
		});
	});
</script>

<!-- 컨텐츠영역 -->
<form:form commandName="odRequestVO" name="odRequestVO" method="post" enctype="multipart/form-data">
	<form:hidden path="searchCondition"/>
	<form:hidden path="searchKeyword"/>
	<form:hidden path="pageIndex"/>
	<form:hidden path="odrId"/>
	<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공문접수신청</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fn_list_DocForm();">목록</button>
      	</div>
      	<div class="fr">
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fn_regist_DocForm(document.odRequestVO);">신청</button>
      	</div>
	</div>
	<div class="subcontents restart_contents_wrap_2">
<!-- 		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div> -->
		<table class="table_write">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="odSj" title="제목" size="500" maxlength="500" class="inputText width100p"/>
						<div><form:errors path="odSj"/></div>
					</td>
				</tr>
				<tr>
					<th>접수일자<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="rceptDate" title="접수일자" class="inputText width100" readonly="true"/>
						<!-- <a href="#" onclick="fncCalendarMulti(this, document.odRequestVO);"><i class="fa fa-calendar"></i></a> -->
						<div><form:errors path="rceptDate"/></div>
					</td>
				</tr>
				<tr>
					<th>보낸기관명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="sendNm" title="보낸가관명" size="500" maxlength="500" class="inputText width100p"/>
	      				<div><form:errors path="sendNm"/></div>
					</td>
				</tr>
				<tr>
					<th>문서번호<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="sendDocNo" title="문서번호" size="200" maxlength="200" class="inputText width100p"/>
	      				<div><form:errors path="sendDocNo"/></div>
					</td>
				</tr>
				<tr>
					<th>발신일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="sendDate" title="발신일" class="inputText width100 datepic" readonly="true"/>
						<!-- <a href="#" onclick="fncCalendarMulti(this, document.odRequestVO);"><i class="fa fa-calendar"></i></a> -->
						<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a>
						<div><form:errors path="sendDate"/></div>
					</td>
				</tr>
				<tr>
					<th>담당자<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<c:choose>
							<c:when test="${empty odRequestVO.odrId }">
								<%-- <input type="text" name="chargerNm" value="${user.orgnztNm } ${user.name} ${user.rspofcNm}" title="담당자" class="inputText width300" readonly/> --%>
								<%-- <form:hidden path="chargerId" value="${user.uniqId }" title="담당자"/> --%>
								<input type="hidden" name="chargerNm" />
								<select name="chargerId" class="selectText width300">
									<option value="${user.uniqId}">${user.orgnztNm } ${user.name} ${user.rspofcNm}</option>
									<c:forEach var="item" items="${user.adbCtsList}" varStatus="status">
										<option value="${item.ctsEsntlId}">${item.orgnztNm } ${user.name} ${item.rspofcNm }</option>
									</c:forEach>
								</select>
							</c:when>
							<c:otherwise>
								<input type="text" name="chargerNm" value="${odRequestVO.chargerNm }" title="담당자" class="inputText width100p" readonly/>
								<form:hidden path="chargerId" title="담당자"/>
							</c:otherwise>
						</c:choose>
	      				<div><form:errors path="chargerId"/></div>
	      				<!-- <button type="button" class="btn" onClick="fncFormSelUser();">사용자선택</button> -->
					</td>
				</tr>
				<tr>
					<th>공문내용</th>
					<td>
						<form:textarea path="odCn" title="공문내용" class="textArea width100p height200"/>
	      				<div><form:errors path="odCn"/></div>
					</td>
				</tr>
				<tr>
					<th>특이사항</th>
					<td>
						<form:textarea path="etc" title="특이사항" class="textArea width100p height200"/>
	      				<div><form:errors path="etc"/></div>
					</td>
				</tr>
				<tr>
					<th>붙임</th>
					<td>
						<form:textarea path="attachNm" title="붙임" class="textArea width100p height100"/>
	      				<div><form:errors path="attachNm"/></div>
					</td>
				</tr>
			</tbody>
		</table>
		<!-- 첨부화일 업로드를 위한 Start -->
		<div class="space10"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tablewrite" id="atchFile">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>첨부파일</th>
					<td>
						<div class="inline">
							<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">
<!-- 							<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button> -->
							<c:if test="${empty odRequestVO.atchFileId}">
							  	<input name="atchFileAt" type="hidden" value="N">
						  	</c:if>
						  	<c:if test="${not empty odRequestVO.atchFileId}">
						  		<input name="atchFileAt" type="hidden" value="Y">
						  	</c:if>
						  	<!-- 첨부파일 개수 설정을 위한 Hidden 설정 -->
							<input type="hidden" name="returnUrl" value="<c:url value='/efd/receive/OdRequestRegistView.do'/>" >
							<div id="egovComFileList">
								<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
									<c:param name="param_atchFileId" value="${odRequestVO.atchFileId}" />
									<c:param name="param_sp" value="Y" />
								</c:import>
							</div>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		<!-- 첨부화일 업로드를 위한 End -->
	</div>
<!--  	<div class="bottombtngroup"> 
 		<div class="fl"> 
			<button type="button" class="btn_search width50 bgcolor13" onClick="fn_list_DocForm();">목록</button> 
      	</div> 
       	<div class="fr"> 
        	<button type="button" class="btn_search width50 bgcolor13" onClick="fn_regist_DocForm(document.odRequestVO);">신청</button> 
       	</div> 
     </div> --> 
</div>
</form:form>
<!-- 컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />