<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_go_update() {
		if($("#idx").val() == ""){
			alert("지표명 항목을 선택해 주십시오.");
			return;
		}if($("#goalpt").val() == "" || $("#goalpt").val().length < 0){
			alert("목표치 항목을 입력해 주십시오.");
			$("#goalpt").focus();
			return;
		}
		reNameAtchFile();
		document.subForm.se.value = document.subForm.RadioGroup1.value;
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultUpdate.do'/>"
		document.subForm.submit();
	}
	
	$(document).ready(function(){
		<c:if test="${tbSdrsResultVO.se eq 1}">
			$("#RadioGroup1_0").attr("checked", true);
		</c:if>
		<c:if test="${tbSdrsResultVO.se eq 2}">
			$("#RadioGroup1_1").attr("checked", true);
		</c:if>
		$("#idx").val('${tbSdrsResultVO.idx}').attr("selected","selected"); 
	});
	
	function fn_idx_select(){
		if($("#idx").val() == "IDX008"){
			$("#idxrm").attr("readonly", false);
		}else{
			$("#idxrm").attr("readonly", true);
			$("#idxrm").val("");
		}	
	}
	
	function fn_go_list() {
	
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstView() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstViewBsns() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstBudget() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_taskReqstPartcptn() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_recsList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do'/>"
		document.subForm.submit();
	}
	
	function fn_egov_go_resultList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultList.do'/>"
		document.subForm.submit();
	}
	
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 상세 정보</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_go_list();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_update();">저장</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<c:if test='${searchVO1.pageTp != "01"}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstView()">과제 정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstViewBsns()">사업계획서</a></li>
			</c:if>
			<c:if test='${searchVO1.pageTp != ""}'>
				<li><a href="#" onclick="fn_egov_go_taskReqstBudget()">예산정보</a></li>
				<li><a href="#" onclick="fn_egov_go_taskReqstPartcptn()">참여율</a></li>
				<li><a href="#" onclick="fn_egov_go_recsList()">자료실</a></li>
				<li class="actived"><a href="#">성과</a></li>
			</c:if>
		</ul>
		<div class="tabmenuline"></div>
		<div class="space20"></div>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>연도</th>
					<td>2016 년도</td>
					<th>지원기관</th>
					<td>미래부</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">청년 일자리 창출 사업</td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3">일자리 맞춤형 사업</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<form name="subForm" method="post" enctype="multipart/form-data">
			<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbSdrs/taskReqst/result/resultModify.do'/>" />
			<input type="hidden" name="taskReqstSeq" value="${tbSdrsResultVO.taskReqstSeq}">
			<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
			<input type="hidden" name="resultseq" value="${tbSdrsResultVO.resultseq}"/>
			<input type="hidden" name="se" value="${tbSdrsResultVO.se}"/>
			
			<input type="hidden" name="pageUnitR" value="${pSearchVO.pageUnitR}">
			<input type="hidden" name="pageIndexR" value="${pSearchVO.pageIndexR}" />
			
			<input type="hidden" name="pageUnit" value="${searchVO1.pageUnit}">
			<input type="hidden" name="pageIndex" value="${searchVO1.pageIndex}" />
			<input type="hidden" name="searchCondition2" value="${searchVO1.searchCondition2}" />
			<input type="hidden" name="searchCondition" value="${searchVO1.searchCondition}" />
			<input type="hidden" name="searchKeyword" value="${searchVO1.searchKeyword}" />
			
			<table class="tablewrite" id="atchFile">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>
							구분<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<label> <input type="radio" name="RadioGroup1" value="1" id="RadioGroup1_0"> 실적지표
							</label> <label> <input type="radio" name="RadioGroup1" value="2" id="RadioGroup1_1"> 성과지표
							</label>
						</td>
					</tr>
					<tr>
						<th>
							지표명<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<div class="inline">
								<select class="selectText width120" name="idx" id="idx" onchange="javascript:fn_idx_select();">
									<option value="">선택</option>
									<c:forEach items="${comCode201}" var="comCodeList" varStatus="status">
										<option value="${comCodeList.code}">${comCodeList.codeNm}</option>
									</c:forEach>
								</select>
								<!-- 기타 선택시 활성화 -->
								<input type="text" class="inputText" style="width: calc(100% - 124px)" readonly id="idxrm" name="idxrm" value="${tbSdrsResultVO.idxrm}">
							</div>
						</td>
					</tr>
					<tr>
						<th>
							목표치<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<input type="text" class="inputText width100p" name="goalpt" id="goalpt" value="${tbSdrsResultVO.goalpt}">
						</td>
					</tr>
					<tr>
						<th>달성치</th>
						<td>
							<input type="text" class="inputText width100p" name="achivpt" value="${tbSdrsResultVO.achivpt}">
						</td>
					</tr>
					<tr>
						<th>산출근거</th>
						<td>
							<input type="text" class="inputText width100p" name="computbasis" value="${tbSdrsResultVO.computbasis}">
						</td>
					</tr>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${tbSdrsResultVO.atchFileId}" />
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
		</form>
	</div>
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_go_list();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_update();">저장</button>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
