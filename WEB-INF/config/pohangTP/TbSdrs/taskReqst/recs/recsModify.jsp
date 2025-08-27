<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript">
	function fn_egov_go_Update() {
		
		if($("#sj").val() == ""){
			alert("제목을 입력 해주세요");
			$("#sj").focus();
			return;
		}
		if(CKEDITOR.instances.ckeditor.getData() == "")
		{
			alert("내용을 입력해 주세요.");
			CKEDITOR.instances.ckeditor.focus()
			return;
		}
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsUpdate.do'/>"
		reNameAtchFile();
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
	
	function fn_egov_go_detail() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsView.do'/>"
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
			<a href="#" onclick="fn_egov_go_detail()"><button type="button" class="btn">취소</button></a>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_Update();">저장</button>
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
				<li class="actived"><a href="#">자료실</a></li>
				<li><a href="#" onclick="fn_egov_go_resultList()">성과</a></li>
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
					<td>
						<c:out value="${tbSdrsComListVO.bsnsNum}" />
						년도
					</td>
					<th>지원기관</th>
					<td>
						<c:out value="${tbSdrsComListVO.spnt}" />
					</td>
				</tr>
				<tr>
					<th>사업명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.bsnsName}" />
					</td>
				</tr>
				<tr>
					<th>과제명</th>
					<td colspan="3">
						<c:out value="${tbSdrsComListVO.taskNameKo}" />
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<form name="subForm" method="post" enctype="multipart/form-data">
			<input type="hidden" name="returnUrl" value="<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsModify.do'/>" />
			<input type="hidden" name="recsseq" value="${tbSdrsRecsVO.recsseq }" />
			<input type="hidden" name="taskReqstSeq" value="${tbSdrsRecsVO.taskReqstSeq}">
			<input type="hidden" name="pageTp" value="${searchVO1.pageTp}">
			
			<input type="hidden" name="pageUnitC" value="${pSearchVO.pageUnitC}">
			<input type="hidden" name="pageIndexC" value="${pSearchVO.pageIndexC}" />
			<input type="hidden" name="searchConditionC" value="${pSearchVO.searchConditionC}" />
			<input type="hidden" name="searchKeywordC" value="${pSearchVO.searchKeywordC}" />
			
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
							제목<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<input type="text" class="inputText width100p" name="sj" id="sj" value="<c:out value='${tbSdrsRecsVO.sj }' />">
						</td>
					</tr>
					<tr>
						<th>
							내용<i class="fa fa-check" aria-hidden="true"></i>
						</th>
						<td>
							<textarea class="textArea width100p height300" id="ckeditor" name="cn"><c:out value='${tbSdrsRecsVO.cn }' /></textarea>
						</td>
					</tr>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${tbSdrsRecsVO.atchFileId}" />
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
			<a href="#" onclick="fn_egov_go_detail()"><button type="button" class="btn">취소</button></a>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_Update();">저장</button>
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