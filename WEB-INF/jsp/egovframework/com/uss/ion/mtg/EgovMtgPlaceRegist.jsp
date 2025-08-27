<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />" ></script>
<validator:javascript formName="mtgPlaceManage" staticJavascript="false" xhtml="true" cdata="false"/>

<script>
//목록으로
function fncSelectMtgPlaceManageList() {
	var varFrom = document.getElementById("mtgPlaceManage");
	varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceManageList.do'/>";
	varFrom.submit();
}


/* ********************************************************
* 멀티입력 처리 함수
******************************************************** */
function fncInsertMtgPlace(){
	var varFrom = document.getElementById("mtgPlaceManage");
	var checkMtgPlaces = "";
	var checkedCount = 0;

	if(varFrom.opnBeginTm.value == ""){
		alert("개방 오픈 시간을 선택하세요");
		return;
	}
	if(varFrom.opnEndTm.value == ""){
		alert("개방 종료 시간을 선택하세요");
		return;
	}
	if(varFrom.opnBeginTm.value.substring(0,2) >= varFrom.opnEndTm.value.substring(0,2)){
		alert("개방오픈시간이 개방종료시간보다 늦거나 같습니다. 개방시간을 확인하세요.");
		return;
	}

	if(varFrom.opnBeginTm.value.substring(0,2) >= varFrom.opnEndTm.value.substring(0,2)){
		alert("개방오픈시간이 개방종료시간보다 늦거나 같습니다. 개방시간을 확인하세요.");
		return;
	}

	varFrom.checkedMtgPlacesForInsert.value=checkMtgPlaces;
	varFrom.action = "<c:url value='/uss/ion/mtg/insertMtgPlace.do'/>";

	if(confirm("저장 하시겠습니까?")){
		if(!validateMtgPlaceManage(document.mtgPlaceManage)){
			return;
		}else{
			reNameAtchFile();
			document.mtgPlaceManage.submit();
		}
	}
}
/* 첨부파일관련*/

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

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의실 관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSelectMtgPlaceManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncInsertMtgPlace(); return false;">저장</button>
		</div>
	</div>

	<div class="subcontents">
		<div class="space10"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의실 사용 등록</h3>
		<form:form commandName="mtgPlaceManage" name="mtgPlaceManage" method="post" action="<c:url value='/uss/ion/mtg/insertMtgPlace.do'/>" enctype="multipart/form-data">
			<input type="hidden" name="checkedMtgPlacesForInsert">
	
			<table class="table_write">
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
						<form:input class="inputText width100p" path="mtgPlaceNm" title="회의실명" size="80" />
					</td>
				</tr>
				<tr>
					<th>수용가능인원<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input class="inputText width150" path="aceptncPosblNmpr" title="수용가능인원" size="80" /> &nbsp;&nbsp;명</td>
					<th>회의시간</th>
					<td>
						<select class="selectText width150" name="opnBeginTm">
							<option value="09:00" selected="selected">09:00</option>
							<option value="10:00">10:00</option>
							<option value="11:00">11:00</option>
							<option value="12:00">12:00</option>
							<option value="13:00">13:00</option>
							<option value="14:00">14:00</option>
							<option value="15:00">15:00</option>
							<option value="16:00">16:00</option>
							<option value="17:00">17:00</option>
							<option value="18:00">18:00</option>
						</select>
						&nbsp;-&nbsp;
						<select class="selectText width150" name="opnEndTm">
							<option value="09:00">09:00</option>
							<option value="10:00">10:00</option>
							<option value="11:00">11:00</option>
							<option value="12:00">12:00</option>
							<option value="13:00">13:00</option>
							<option value="14:00">14:00</option>
							<option value="15:00">15:00</option>
							<option value="16:00">16:00</option>
							<option value="17:00">17:00</option>
							<option value="18:00" selected="selected">18:00</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>위치<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="3">
						<form:input class="inputText width300" path="lcDetail" title="위치" size="80"/>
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
			<div class="space20"></div>
			<h3 class="subtitle2 fl">
				<i class="fa fa-th-large" aria-hidden="true"></i>이미지첨부파일
			</h3>
			<table class="table_write" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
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
			<button type="button" class="btn" onclick="fncInsertMtgPlace(); return false;">저장</button>
		</div>
	</div> -->
</div>
<!-- //컨텐츠영역 -->


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
