<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_go_write() {
		
		document.subForm.taskReqstSeq.value = "${tbSdrsComListInfo.taskReqstSeq}"
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do'/>";
		document.subForm.submit();
	}

	function fn_egov_go_prev() {
		if(document.subForm.taskReqstSeq.value == "")
		{
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList${searchVO.pageTp}.do'/>";
		}else{
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>";
		}
		document.subForm.submit();
	}

	function fn_egov_go_insert() {
		
		reNameSdrsBsnsActPlnFileForm();
		
		if(document.subForm.taskReqstSeq.value == "")
		{
			document.subForm.taskReqstSeq.value = "${tbSdrsComListInfo.taskReqstSeq}"
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstInsertBsns.do'/>";
		}else{
			alert("수정되었습니다.");
			document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModifyBsns.do'/>";	
		}
		
		document.subForm.submit();
	}
	
	function reNameSdrsBsnsActPlnFileForm()
	{
		for(i=0; i < $(".bsnsActPlnVersion").length; i++)
		{
			$(".bsnsActPlnVersion:eq("+i+")").attr("name", "TbSdrsBsnsActPlnFileList["+i+"].version");
			$(".bsnsActPlnDocSj:eq("+i+")").attr("name", "TbSdrsBsnsActPlnFileList["+i+"].docSj");
			$(".bsnsActPlnatchFileId:eq("+i+")").attr("name", "file_"+i);
			$(".bsnsActPlnRm:eq("+i+")").attr("name", "TbSdrsBsnsActPlnFileList["+i+"].rm");
		}
	}
	
	function addSdrsBsnsActPlnFile()
	{
		var template  = "<tr>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p bsnsActPlnVersion\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p bsnsActPlnDocSj\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"file\" name = \"\" class=\"inputFile width100p bsnsActPlnatchFileId\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<input type=\"text\" name = \"\" class=\"inputText width100p bsnsActPlnRm\">";
			template += "	</td>";
			template += "	<td>";
			template += "		<button type=\"button\" onclick=\"deletetTbSdrsBsnsActPlnFile(this)\" class=\"btn\">삭제</button>";
			template += "	</td>";
			template += "</tr>";
			
		$("#tbBsnsActPln tbody").append(template);
	}
	
	function deletetTbSdrsBsnsActPlnFile(obj)
	{
		$(obj).parent().parent().remove();
	}
	function deleteBsnsActPlnFile(bsnsActplnFileSeq, atchFileId)
	{
		if(confirm("삭제 하시겠습니까?"))
		{
			document.subForm.bsnsActplnFileSeq.value = bsnsActplnFileSeq;
			document.subForm.atchFileId.value = atchFileId;
			document.subForm.action="<c:url value='/pohangTP/TbSdrs/taskReqst/bsnsActPlnFileDelete.do'/>";
			document.subForm.submit();	
		}
	}
	function bsnsActFirstDel()
	{
		$(".bsnsActPlnVersion:eq(0)").val("");
		$(".bsnsActPlnDocSj:eq(0)").val("");
		$(".bsnsActPlnatchFileId:eq(0)").val("");
		$(".bsnsActPlnRm:eq(0)").val("");
	}
</script>
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
  <div class="subtitle">
    <div class="lbtn"></div>
    <h2>과제 정보
		<c:choose>
			<c:when test="${tbSdrsBsnsActPln.taskReqstSeq == null}">등록</c:when>
			<c:otherwise>수정</c:otherwise>
		</c:choose>
	</h2>
    <div class="rbtn"></div>
  </div>
  <div class="topbtngroup">
    <div class="fl">
      <button type="button" class="btn" onClick="javascript:fn_egov_go_prev();">취소</button>
      
    </div>
    <div class="fr">
    <c:if test="${tbSdrsBsnsActPln.taskReqstSeq == null}">
    	<button type="button" class="btn" onClick="javascript:fn_egov_go_write();">이전</button>
    </c:if>
      <button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">저장</button>
    </div>
  </div>
  <div class="subcontents top110 calc160">
    <ul class="tabmenu">
      <li><a href="#" onclick="javascript:fn_egov_go_write()">과제 정보</a></li>
      <li class="actived"><a href="#">사업계획서</a></li>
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
          <td>${tbSdrsComListInfo.bsnsNum }년도</td>
          <th>지원기관</th>
          <td>${tbSdrsComListInfo.spnt }</td>
        </tr>
        <tr>
          <th>사업명</th>
          <td colspan="3">${tbSdrsComListInfo.bsnsName }</td>
        </tr>
        <tr>
          <th>과제명</th>
          <td colspan="3">${tbSdrsComListInfo.taskNameKo }</td>
        </tr>
      </tbody>
    </table>
    
    <form name="subForm" method="post" enctype="multipart/form-data">
    <input type="hidden" name="taskReqstSeq" value="${tbSdrsBsnsActPln.taskReqstSeq }">
	<input type="hidden" name="bsnsActplnFileSeq">
	<input type="hidden" name="atchFileId">
	<input type="hidden" name="pageTp" value="${searchVO.pageTp}">
	
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}" />
	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
	
    <div class="space40"></div>
    <h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>사업목표</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea name="bsnsGoal" class="textArea width100p height100">${tbSdrsBsnsActPln.bsnsGoal}</textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>비전과 전략</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea name="visnStrtgy" class="textArea width100p height100">${tbSdrsBsnsActPln.visnStrtgy}</textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>추진 전략</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea name="prtnStrtgy" class="textArea width100p height100">${tbSdrsBsnsActPln.prtnStrtgy}</textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>추진 체계</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea name="prtnSystm" class="textArea width100p height100">${tbSdrsBsnsActPln.prtnSystm}</textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>기대효과</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea name="expcEffect" class="textArea width100p height100">${tbSdrsBsnsActPln.expcEffect}</textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>사업계획서 관리</h3>
    <div class="fr topbtn">
      <button type="button" onClick="addSdrsBsnsActPlnFile()" class="btn">사업계획서 추가</button>
    </div>
    <table class="tablewriteline" id="tbBsnsActPln">
      <colgroup>
      <col class="width80">
      <col class="width300">
      <col class="width300">
      <col class="width200">
      <col class="width80">
      </colgroup>
      <thead>
        <tr>
          <th>버전</th>
          <th>문서제목</th>
          <th>파일첨부</th>
          <th>비고</th>
          <th>삭제</th>
        </tr>
      </thead>
      <tbody>
     	 <c:if test="${tbSdrsBsnsActPlnFileList != null}">
			<c:forEach var="result" items="${tbSdrsBsnsActPlnFileList}" varStatus="status">
				<tr>
					<td>
						${result.version}
					</td>
					<td>
						${result.docSj}
					</td>
					<td>
						<c:import url="/cmm/fms/selectPortalFileInfs.do" charEncoding="utf-8">
							<c:param name="param_atchFileId" value="${result.atchFileId}" />
						</c:import>
					</td>
					<td>
						${result.rm}
					</td>
					<td>
						<button type="button" onclick="deleteBsnsActPlnFile('${result.bsnsActplnFileSeq }', '${result.atchFileId}')" class="btn">삭제</button>
					</td>
				</tr>
			</c:forEach>
		</c:if>
        <tr>
          <td><input type="text" name="" class="inputText width100p bsnsActPlnVersion"></td>
          <td><input type="text" name="" class="inputText width100p bsnsActPlnDocSj"></td>
          <td><input type="file" name="" class="inputFile width100p bsnsActPlnatchFileId" ></td>
          <td><input type="text" name="" class="inputText width100p bsnsActPlnRm"></td>
          <td><button type="button" class="btn" onclick="bsnsActFirstDel()">삭제</button></td>
        </tr>
      </tbody>
    </table>
    </form>
  </div>
<%--   <div class="bottombtngroup">
    <div class="fl">
	     <button type="button" class="btn" onClick="javascript:fn_egov_go_prev();">취소</button>
    </div>
    <div class="fr">
      <c:if test="${tbSdrsBsnsActPln.taskReqstSeq == null}">
    	<button type="button" class="btn" onClick="javascript:fn_egov_go_write();">이전</button>
      </c:if>
      <button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">저장</button>
    </div>
  </div> --%>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
