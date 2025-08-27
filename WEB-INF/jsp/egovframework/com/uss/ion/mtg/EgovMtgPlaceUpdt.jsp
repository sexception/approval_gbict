<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의실관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncUpdtMtgPlace(); return false;">저장</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="space30"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의실 수정</h3>

		<form:form commandName="mtgPlaceManage" name="mtgPlaceManage" method="post" action="<c:url value='/uss/ion/mtg/updtMtgPlace.do'/>"  enctype="multipart/form-data">
		<input type="hidden" name="returnUrl" value="<c:url value='/uss/ion/mtg/selectMtgPlaceManage.do'/>" />
		<input type="hidden" name="checkedMtgPlacesForInsert">
		<input type="hidden" name="cmd" value="update">
		<input type="hidden" name="mtgPlaceId" value ="<c:out value='${mtgPlaceManage.mtgPlaceId}'/>">

		<!-- 검색조건 유지 -->
		<input type="hidden" name="searchCondition" value="<c:out value='${mtgPlaceManageVO.searchCondition}'/>" >
		<input type="hidden" name="searchKeyword" value="<c:out value='${mtgPlaceManageVO.searchKeyword}'/>" >
		<input type="hidden" name="pageIndex" value="<c:out value='${mtgPlaceManageVO.pageIndex}'/>" >
		
		<!--  첨부파일 테이블 레이아웃 End. /cmm/fms/selectImageFileInfs.do -->
		<c:if test="${mtgPlaceManage.atchFileId eq null || mtgPlaceManage.atchFileId eq ''}">
			<input type="hidden" name="fileListCnt" value="0" />
			<input type="hidden" name="atchFileAt" value="N">
		</c:if> 
		<c:if test="${mtgPlaceManage.atchFileId ne null && mtgPlaceManage.atchFileId ne ''}">
			<input type="hidden" name="atchFileAt" value="Y"> 
		</c:if>

		<table class="tablewrite">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>회의실<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<form:input class="inputText width100p" path="mtgPlaceNm" title="회의실명" />
					</td>
				</tr>
				<tr>
					<th>수용가능인원<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input class="inputText width150" path="aceptncPosblNmpr" title="수용가능인원" />&nbsp;&nbsp;명
					</td>
					<th>가뇽가능시간</th>
					<td>
					<select class="selectText width120" name="opnBeginTm">
						<option value="09:00" <c:if test="${mtgPlaceManage.opnBeginTm == '09:00'}"> selected </c:if>>09:00</option>
						<option value="10:00" <c:if test="${mtgPlaceManage.opnBeginTm == '10:00'}"> selected </c:if>>10:00</option>
						<option value="11:00" <c:if test="${mtgPlaceManage.opnBeginTm == '11:00'}"> selected </c:if>>11:00</option>
						<option value="12:00" <c:if test="${mtgPlaceManage.opnBeginTm == '12:00'}"> selected </c:if>>12:00</option>
						<option value="13:00" <c:if test="${mtgPlaceManage.opnBeginTm == '13:00'}"> selected </c:if>>13:00</option>
						<option value="14:00" <c:if test="${mtgPlaceManage.opnBeginTm == '14:00'}"> selected </c:if>>14:00</option>
						<option value="15:00" <c:if test="${mtgPlaceManage.opnBeginTm == '15:00'}"> selected </c:if>>15:00</option>
						<option value="16:00" <c:if test="${mtgPlaceManage.opnBeginTm == '16:00'}"> selected </c:if>>16:00</option>
						<option value="17:00" <c:if test="${mtgPlaceManage.opnBeginTm == '17:00'}"> selected </c:if>>17:00</option>
						<option value="18:00" <c:if test="${mtgPlaceManage.opnBeginTm == '18:00'}"> selected </c:if>>18:00</option>
					</select>
					&nbsp;-&nbsp;
					<select class="selectText width120" name="opnEndTm">
						<option value="09:00" <c:if test="${mtgPlaceManage.opnEndTm == '09:00'}"> selected </c:if>>09:00</option>
						<option value="10:00" <c:if test="${mtgPlaceManage.opnEndTm == '10:00'}"> selected </c:if>>10:00</option>
						<option value="11:00" <c:if test="${mtgPlaceManage.opnEndTm == '11:00'}"> selected </c:if>>11:00</option>
						<option value="12:00" <c:if test="${mtgPlaceManage.opnEndTm == '12:00'}"> selected </c:if>>12:00</option>
						<option value="13:00" <c:if test="${mtgPlaceManage.opnEndTm == '13:00'}"> selected </c:if>>13:00</option>
						<option value="14:00" <c:if test="${mtgPlaceManage.opnEndTm == '14:00'}"> selected </c:if>>14:00</option>
						<option value="15:00" <c:if test="${mtgPlaceManage.opnEndTm == '15:00'}"> selected </c:if>>15:00</option>
						<option value="16:00" <c:if test="${mtgPlaceManage.opnEndTm == '16:00'}"> selected </c:if>>16:00</option>
						<option value="17:00" <c:if test="${mtgPlaceManage.opnEndTm == '17:00'}"> selected </c:if>>17:00</option>
						<option value="18:00" <c:if test="${mtgPlaceManage.opnEndTm == '18:00'}"> selected </c:if>>18:00</option>
					</select></td>
				</tr>
				<tr>
					<th>위치<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<form:input class="inputText width300" path="lcDetail" title="위치상세" />
					</td>
				</tr>
				<tr>
					<th>비품정보</th>
					<td colspan="3">
						<form:textarea class="width100p height150 textArea" path="mtgrumEquiInfo" title="비품정보" style="width:490px" />
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>이미지첨부파일
		</h3>
		<table class="tablewrite" id="atchFile">
			<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
				<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
					<c:param name="param_atchFileId" value="${mtgPlaceManage.atchFileId}" />
				</c:import>
				<tr>
					<th>이미지첨부파일</th>
					<td>
						<div class="inline">
							<input name="" class="inputFile width300 atchFile" type="file">
							<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		</form:form>
	</div>

	<!-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onclick="fncUpdtMtgPlace(); return false;">저장</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />" ></script>
<validator:javascript formName="mtgPlaceManage" staticJavascript="false" xhtml="true" cdata="false"/>
<script>
function fncSelectMtgPlaceManageList() {
    var varFrom = document.getElementById("mtgPlaceManage");
    varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
    varFrom.submit();       
}

function fncUpdtMtgPlace() {

	  /* ********비품수정으로 기존 소스 주석
     var fxtrsForm = document.getElementById("fxtrsForm");
     var checkField = fxtrsForm.mtgPlaceCheck;
     var mtgPlaceId = fxtrsForm.mtgPlaceId;
     var fxtrsCd    = fxtrsForm.fxtrsCd;
     var quantity   = fxtrsForm.quantity;
	  */
     var varFrom = document.getElementById("mtgPlaceManage");
     var checkMtgPlaces = "";
     var checkedCount = 0;

     /* ********비품수정으로 기존 소스 주석
     if(checkField) {
     	if(checkField.length > 1) {
             for(var i=0; i < checkField.length; i++) {
                 if(checkField[i].checked) {
                 	checkMtgPlaces += ((checkedCount==0? "" : "$")+fxtrsCd[i].value+","+quantity[i].value);
                     checkedCount++;
                 }
             }
         } else {
             if(checkField.checked) {
             	checkMtgPlaces = fxtrsCd.value+","+quantity.value;
             }
         }
     }   
     */
     varFrom.checkedMtgPlacesForInsert.value=checkMtgPlaces;
     //alert("checkMtgPlaces:"+checkMtgPlaces);
     varFrom.action = "<c:url value='/uss/ion/mtg/updtMtgPlace.do'/>";

     if(confirm("저장 하시겠습니까?")){
	     if(!validateMtgPlaceManage(document.mtgPlaceManage)){           
	         return;
	     }else{
	    	 reNameAtchFile();
	    	 document.mtgPlaceManage.submit();
	     } 
     }
}
/* 첨부파일 부분 */
function addAtchFile()
{
	var template  = "<tr>";
		template += "	<th>이미지파일첨부</th>";
		template += "	<div class=\"inline\">";
		template += "		<td>";
		template += "			<input name=\"\" class=\"inputFile width300 atchFile\" type=\"file\">";
		template += "			<button type=\"button\" class=\"btn fileplus\" onclick=\"deleteAtchFile(this)\">삭제</button>";
		template += "		</td>";
		template += "	</div>";
		template += "</tr>";
	
	$("#atchFile tbody").append(template);
}
//추가된 첨부파일 삭제
function deleteAtchFile(obj) {
	$(obj).parent().parent().remove();
}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
