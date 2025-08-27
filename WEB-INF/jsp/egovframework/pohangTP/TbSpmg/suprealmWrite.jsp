<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<%
	/*
	 * 날짜 : 20160810
	 * 작성자 : 채종욱
	 * 목적 : 지원 유형 기록 부분
	 * 변경내용 : 디자인 작성
	 * 
	 * 날짜 : 20160819
	 * 작성자 : 채종욱
	 * 변경내용 : 사업 정보를 표시하도록 수정 
	 *
	 * 날짜 : 20160822
	 * 작성자 : 채종욱
	 * 변경내용 : 지원 분야 입력, 수정, 삭제 처리 
	 *
	 * 날짜 : 20160902
	 * 작성자 : 채종욱
	 * 변경내용 : 지원 분야 입력, 수정, 삭제 변경 , 
	 *        지원 유형 표 합치기
	 *
	 */
%>
<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancView.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_bsnsplanc_Write() {			
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancModify.do'/>"
		//20160819 채종욱 저장 버튼 누르면 리스트로 가도록 변경
		//document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Insert() {

		if ($("#supType").val() == "") {
			alert("지원 유형을 입력해 주세요.");
			return false;
		}

		if ($("#supItem").val() == "") {
			alert("지원 항목을 입력해 주세요.");
			return false;
		}

		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/tbSpmgSuprealmInsert.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Write() {
		//document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancInsert.do'/>"
		//20160819 채종욱 저장 버튼 누르면 리스트로 가도록 변경

		reNameEvlMfcMng();
	
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/tbSpmgSuprealmInsert.do'/>"
		document.subForm.submit();
	}

		$(function(){
			$("#insertButton").show();
			// update 버튼은 보이기
			$("#updateButton").hide();
		})
			
		fn_egov_go_update = function() {

			$("#subForm").attr("action", "<c:url value='/pohangTp/TbSpmg/tbSpmgSuprealmUpdate.do'/>");
			$("#subForm").submit();

		};
<%/*
			 * 날짜 : 20160822
			 * 작성자 : 채종욱
			 * 변경내용 : 수정 버튼을 눌렀을 때 처리하는 부분
			 *  
			 */%>

	
	var idx = 0;
	function addSdrsRelgoag() {
		
		if ($("#supType").val() == "") {
			alert("지원 유형을 입력해 주세요.");
			return false;
		}

		if ($("#supItem").val() == "") {
			alert("지원 항목을 입력해 주세요.");
			return false;
		}

		for (i = 0; i < idx; i++) {
			//	console.log($("#supType_" + i).val() + "///" + $("#supType").val());
			//	console.log($("#supItem_" + i).val() + "///" + $("#supItem").val());
			if ($("#supType_" + i).val() == $("#supType").val() && $("#supItem_" + i).val() == $("#supItem").val()) {
				alert("이미 같은 지원유형의 지원항목이 존재합니다.");
				return;
			}
		}

		var supType = $("#supType").val();
		var supItem = $("#supItem").val();
		var date = new Date();
		var year = date.getFullYear();
		var month = date.getMonth() + 1;
		var date = date.getDate();
		var cdate = year + "." + month + "." + date;

		var template = "<tr>";
		template += "	<td>";
		template += supType;
		template += "	</td>";
		template += "	<td class=\"alignL\">";
		template += supItem;
		template += "	</td>";
		template += "	<td>";
		template += "		<input type=\"hidden\" name=\"cdate_\" class=\"supRealm\" value=" + cdate + ">" + cdate;
		template += "	</td>";
		template += "	<td>";
		template += "		<input type=\"hidden\" name=\"supType_\" id=\"supType_"+ idx +"\" class=\"supType\" value=" + supType + ">";
		template += "		<input type=\"hidden\" name=\"supItem_\" id=\"supItem_"+ idx +"\" class=\"supItem\" value=" + supItem + ">";
		template += "		<button type=\"button\" id=\"modi\" onclick=\"modifySdrsRelgoag(this,"+ idx +")\" class=\"btn\">수정</button>";
		template += "		<button type=\"button\" onclick=\"deletetSdrsRelgoag(this,"+ idx +")\" class=\"btn\">삭제</button>";
		template += "	</td>";
		template += "</tr>";

		$("#Suprealm tbody").append(template);
				
		var temp = "<option value=\"0\">지원유형 직접입력</option>";
		    temp = "<option value=" + idx + ">" + supType + "</option>";
		$("#subTypeSelect").append(temp);
		
		idx++;
		$("#idxnum").val(idx);
	}

	function deletetSdrsRelgoag(obj,i) {
				
		if(confirm("삭제 하시겠습니까?")){			
			for(var j = 1; j < $("#subTypeSelect option").size(); j ++){
				if($("#subTypeSelect option:eq(" + j + ")").text() == $(obj).parent().prev().prev().prev().text().replace(/(^\s*)|(\s*$)/gi, "")){
					$("#subTypeSelect option:eq("+ j +")").remove();
				}
			}
		
		$(obj).parent().parent().remove();
		idx--;
		}
	}

	function modifySdrsRelgoag(obj,i) {
		//alert(i);
		var res = $(obj).parent().prev().prev().text().replace(/(^\s*)|(\s*$)/gi, "");
		$("#supItem").val($(obj).parent().prev().prev().text().replace(/(^\s*)|(\s*$)/gi, ""));
		$("#supType").val($(obj).parent().prev().prev().prev().text().replace(/(^\s*)|(\s*$)/gi, ""));
		//idx--;
		$("#idxnum").val(parseInt(i) + 1);
		$("#insertButton").hide();
		$("#updateButton").show();
	}

	function modiSdrsRelgoag() {
		var idx = parseInt($("#idxnum").val()) - 1;
		//alert($("#supType_" + idx).parent().prev().prev().prev().text());idxnum
		$("#supType_" + idx).parent().prev().prev().prev().text($("#supType").val());
		$("#supItem_" + idx).parent().prev().prev().text($("#supItem").val());
		$("#supType_" + idx).val($("#supType").val());
		$("#supItem_" + idx).val($("#supItem").val());
		//alert($("#supType_" + idx).val() + "   **" + $("#supItem_" + idx).val());
		$("#insertButton").show();
		$("#updateButton").hide();
		$("#supItem").val("");
		$("#supType").val("");
	}

	function checkEvlMfcMng() {
		var idx = $("#idxnum").val();
		if (idx == 0) {
			return true;
		}
		for (i = 0; i < idx; i++) {
			//	console.log($("#supType_" + i).val() + "///" + $("#supType").val());
			//	console.log($("#supItem_" + i).val() + "///" + $("#supItem").val());
			if ($("#supType_" + i).val() == $("#supType").val() && $("#supItem_" + i).val() == $("#supItem").val()) {
				//alert("같음");
				return false;
			}
		}
	}

	function reNameEvlMfcMng() {
		var index = parseInt("${fn:length(tbSpmgSuprealmVO)}");
		var j = parseInt($(".supType").length) + parseInt(index);
		for (i = index; i < j; i++) {
		//	$(".supType:eq(" + index + ")").attr("name", "tbSpmgSuprealmVOList[" + index + "].supType");
			$("#supType_" + i).attr("name", "tbSpmgSuprealmVOList[" + i + "].supType");
			$("#supItem_" + i).attr("name", "tbSpmgSuprealmVOList[" + i + "].supItem");
		}

	}
	
	function fn_egov_go_Delete() {
		if(confirm("해당 지원유형을 삭제 하시겠습니까?") == true){
			document.subForm.action = "<c:url value='/pohangTp/TbSpmg/tbSpmgSuprealmDelete.do'/>"
			document.subForm.submit();			
		}else{
			return;
		}
	}	
	
	function setText(){
		if($("#subTypeSelect").val()  == 0){
			$("#supType").val('');
		}else{
			$("#supType").val($("#subTypeSelect option:selected").text());
		}
	}
</script>


<!-- 컨텐츠영역 -->
<form name="subForm" id="subForm" method="post">
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지원사업 등록</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
				<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${bsnspblancVO.bsnsPblanc}" />
				<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}"/>
				<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}"/>
				<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}"/>
				<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
				<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
				<input type="hidden" id="idxnum" />
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_bsnsplanc_Write();">이전</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Write();">저장</button>
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<div class="writepagetxt fr">
				<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
			</div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>사업정보
			</h3>
			<table class="tableview">
				<colgroup>
					<col class="width150">
					<col>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>사업연도</th>
						<td>
							<c:out value="${bsnspblancVO.bsnsNum}" />
							년도
						</td>
						<th>사업기간</th>
						<td>
							<fmt:parseDate var="bsnsSdate" value="${bsnspblancVO.bsnsSdate}" pattern="yyyyMMdd" />
							<fmt:parseDate var="bsnsEdate" value="${bsnspblancVO.bsnsEdate}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${bsnsSdate}" pattern="yyyy.MM.dd" />
							&nbsp;~&nbsp;
							<fmt:formatDate value="${bsnsEdate}" pattern="yyyy.MM.dd" />
						</td>
					</tr>
					<tr>
						<th>사업명</th>
						<td colspan="3">
							<c:out value="${bsnspblancVO.bsnsName}" />
						</td>
					</tr>
					<tr>
						<th>
							지원분야<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td colspan="3">
							<div class="inline">
								<select class="selectText width140" name="subTypeSelect" id="subTypeSelect" onchange="setText();">
									<option value="0">지원유형 직접입력</option>
									<c:forEach var="tbSpmgSuprealmOptionVO" items="${tbSpmgSuprealmOptionVO}">
										<option value="${tbSpmgSuprealmOptionVO.supType}">${tbSpmgSuprealmOptionVO.supType}</option>
									</c:forEach>
								</select>
								<input type="hidden" name="supRealmSeq" id="supRealmSeq">
								<input type="text" class="inputText width200" name="supType" id="supType">
								&nbsp;지원항목&nbsp;
								<input type="text" class="inputText" style="width: calc(100% - 454px)" name="supItem" id="supItem">
								<button type="button" class="btn" name="insertButton" id="insertButton" onClick="javascript:addSdrsRelgoag();">등록</button>
								<!-- 수정버튼 클릭시 항목수정 버튼으로 교체 -->
								<button type="button" class="btn" name="updateButton" id="updateButton" onClick="javascript:modiSdrsRelgoag();">수정</button>
							</div>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<table class="tablewriteline" id="Suprealm" class="Suprealm">
				<colgroup>
					<col class="width150">
					<col class="widthauto">
					<col class="width100">
					<col class="width120">
				</colgroup>
				<thead>
					<tr>
						<th>지원유형</th>
						<th>지원항목</th>
						<th>작성일</th>
						<th>관리</th>
					</tr>
				</thead>
				<tbody>
					<c:if test="${tbSpmgSuprealmVO != null}">
						<c:forEach var="tbSpmgSuprealmVO" items="${tbSpmgSuprealmVO}" varStatus="status">
							<tr>
								<td>
									<c:out value="${tbSpmgSuprealmVO.supType}" />
								</td>
								<td class="alignL">
									<c:out value="${tbSpmgSuprealmVO.supItem}" />
								</td>
								<td>
									<fmt:formatDate value="${tbSpmgSuprealmVO.cdate}" pattern="yyyy.MM.dd" />
								</td>
								<td>
									<input type="hidden" name="tbSpmgSuprealmVOList[${status.index}].bsnsPblanc" value="${tbSpmgSuprealmVO.bsnsPblanc}" />
									<input type="hidden" name="tbSpmgSuprealmVOList[${status.index}].supRealmSeq" value="${tbSpmgSuprealmVO.supRealmSeq}" />
									<input type="hidden" name="tbSpmgSuprealmVOList[${status.index}].supType" id="supType_${status.index}" value="${tbSpmgSuprealmVO.supType}" />
									<input type="hidden" name="tbSpmgSuprealmVOList[${status.index}].supItem" id="supItem_${status.index}" value="${tbSpmgSuprealmVO.supItem}" />
									<button class="btn" type="button" name="modifyButton" id="modifyButton" onclick="javascript:modifySdrsRelgoag(this,${status.index});">수정</button>
									<button class="btn" type="button" name="deleteButton" id="deleteButton" onclick="javascript:deletetSdrsRelgoag(this,${status.index});">삭제</button>
								</td>
							</tr>
							<script> idx++;</script>
						</c:forEach>
					</c:if>
				</tbody>
			</table>
		</div>
		<div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">취소</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_bsnsplanc_Write();">이전</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Write();">저장</button>
			</div>
		</div>
	</div>
	<!-- //컨텐츠영역 -->
</form>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />