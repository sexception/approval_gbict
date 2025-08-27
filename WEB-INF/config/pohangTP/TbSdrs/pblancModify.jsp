<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<base target="_self">
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js'/>"></script>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>

<script type="text/javascript">
	function fn_goList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancList.do'/>"
		document.subForm.submit();
	}

	function fn_save() {
		document.subForm.bsnstotsdate.value = document.subForm.bsnstotsdate.value.replace(/-/gi, "");
		document.subForm.bsnstotedate.value = document.subForm.bsnstotedate.value.replace(/-/gi, "");
		document.subForm.rqstsdate.value = document.subForm.rqstsdate.value.replace(/-/gi, "");
		document.subForm.rqstedate.value = document.subForm.rqstedate.value.replace(/-/gi, "");
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/pblancSave.do'/>";
		reNameAtchFile();
		document.subForm.submit();
	}
	
	$(document).ready(function(){
		document.subForm.bsnstotsdate.value = document.subForm.bsnstotsdate.value.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		document.subForm.bsnstotedate.value = document.subForm.bsnstotedate.value.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		document.subForm.rqstsdate.value = document.subForm.rqstsdate.value.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		document.subForm.rqstedate.value = document.subForm.rqstedate.value.replace(/(\d{4})(\d{2})(\d{2})/g, '$1-$2-$3');
		$("#bsnsnum").val("<c:out value='${tbSdrsPblancVO.bsnsnum}'/>").attr("selected", "selected");
	});
	
	$(function(){
		$(".datepic, .datepic2, .datepic3, .datepic4").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+20', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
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
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>공고 정보 수정</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_goList();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_save();">저장</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>공고정보
		</h3>
		<form name="subForm" method="post" enctype="multipart/form-data">
			<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbSdrs/pblancModify.do'/>" />
			<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
			<input type="hidden" name="pblancseq" value="<c:out value='${tbSdrsPblancVO.pblancseq}'/>" />
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>
							사업연도<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<select class="selectText width120" id="bsnsnum" name="bsnsnum" value="<c:out value="${tbSdrsPblancVO.bsnsnum}"/>">
								<option>2010</option>
								<option>2011</option>
								<option>2012</option>
								<option>2013</option>
								<option>2014</option>
								<option>2015</option>
								<option>2016</option>
								<option>2017</option>
								<option>2018</option>
								<option>2019</option>
							</select>
							&nbsp;년도
						</td>
						<th>공고번호</th>
						<td>
							<input type="text" class="inputText width100p" name="pblancnum" value="<c:out value="${tbSdrsPblancVO.pblancnum}"/>">
						</td>
					</tr>
					<tr>
						<th>
							지원기관<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<input type="text" class="inputText width100p" name="spnt" value="<c:out value="${tbSdrsPblancVO.spnt}"/>">
						</td>
						<th>사업유형</th>
						<td>
							<input type="text" class="inputText width100p" name="bsnstype" value="<c:out value="${tbSdrsPblancVO.bsnstype}"/>">
						</td>
					</tr>
					<tr>
						<th>
							사업명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<input type="text" class="inputText width100p" name="bsnsname" value="<c:out value="${tbSdrsPblancVO.bsnsname}"/>">
						</td>
					</tr>
					<tr>
						<th>총 사업기간</th>
						<td>
							<input type="text" class="inputText datepic" readonly style="width: calc(50% - 30px)" name="bsnstotsdate" value="<c:out value="${tbSdrsPblancVO.bsnstotsdate}"/>">
							<a href="#"><i class="fa fa-calendar" onclick="$('.datepic').datepicker('show');"></i></a> ~
							<input type="text" class="inputText datepic2" readonly style="width: calc(50% - 30px)" name="bsnstotedate" value="<c:out value="${tbSdrsPblancVO.bsnstotedate}"/>">
							<a href="#"><i class="fa fa-calendar" onclick="$('.datepic2').datepicker('show');"></i></a>
						</td>
						<th>신청기간</th>
						<td>
							<input type="text" class="inputText datepic3" readonly style="width: calc(50% - 30px)" name="rqstsdate" value="<c:out value="${tbSdrsPblancVO.rqstsdate}"/>">
							<a href="#"><i class="fa fa-calendar" onclick="$('.datepic3').datepicker('show');"></i></a> ~
							<input type="text" class="inputText datepic4" readonly style="width: calc(50% - 30px)" name="rqstedate" value="<c:out value="${tbSdrsPblancVO.rqstedate}"/>">
							<a href="#"><i class="fa fa-calendar" onclick="$('.datepic4').datepicker('show');"></i></a>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
			</h3>
			<table class="tablewrite" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${tbSdrsPblancVO.atchFileId}" />
					</c:import>
					<tr>
						<th>첨부파일</th>
						<td>
							<div class="inline">
								<input name="" class="inputFile width300 atchFile" type="file">
								<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>공고내용
			</h3>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>내용</th>
						<td>
							<textarea class="textArea width100p height300" id="ckeditor" name="pblanccn"><c:out value='${tbSdrsPblancVO.pblanccn}' /></textarea>
						</td>
					</tr>
				</tbody>
			</table>
		</form>
	</div>
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_goList();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_save();">저장</button>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
 <!-- //컨텐츠영역 -->
 <script>
   $(function(){
        
       CKEDITOR.replace( 'ckeditor', {//해당 이름으로 된 textarea에 에디터를 적용
           width:'100%',
           height:'400px',
           filebrowserImageUploadUrl: '${pageContext.request.contextPath}/ckeditor/ckeditorImageUpload.do' //여기 경로로 파일을 전달하여 업로드 시킨다.
       });
        
        
       CKEDITOR.on('dialogDefinition', function( ev ){
           var dialogName = ev.data.name;
           var dialogDefinition = ev.data.definition;
         
           switch (dialogName) {
               case 'image': //Image Properties dialog
                   //dialogDefinition.removeContents('info');
                   dialogDefinition.removeContents('Link');
                   dialogDefinition.removeContents('advanced');
                   break;
           }
       });
        
   });
 </script>
