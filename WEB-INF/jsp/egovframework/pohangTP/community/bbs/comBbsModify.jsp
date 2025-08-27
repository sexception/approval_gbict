<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<c:if test="${anonymous == 'true'}">
	<c:set var="prefix" value="/anonymous" />
</c:if>
<script type="text/javascript" src="<c:url value='/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js'/>"></script>
<script type="text/javascript">
	function fn_egov_validateForm(obj) {
		return true;
	}

	function fn_egov_update() {
			
		if(document.board.nttSj.value == "")
		{
			alert("제목을 입력해 주세요.");
			document.board.nttSj.focus();
			return;
		}
		if(CKEDITOR.instances.ckeditor.getData() == "")
		{
			alert("내용을 입력해 주세요.");
			CKEDITOR.instances.ckeditor.focus()
			return;
		}
		reNameAtchFile();
		document.board.action = "<c:url value='/pohangTp/community/comBbsUpdate.do'/>";
		document.board.submit();
		
	}
	function fnGoList()
	{
		document.board.action = "<c:url value='/pohangTp/community/BoardControllView.do'/>";
		document.board.submit();
	}
	
	function fn_moveBbs(){
		if(!confirm('이동하시겠습니까?')){
			return;
		}
		document.moveForm.moveBbsId.value=$("#moveBbsId").val();
		document.moveForm.action = "<c:url value='/pohangTp/community/comMoveBbs.do'/>";
		document.moveForm.submit();
	}

	function fn_copyBbs() {
		
		if (document.board.nttSj.value == "") {
			alert("제목을 입력해 주세요.");
			document.board.nttSj.focus();
			return;
		}
		if (CKEDITOR.instances.ckeditor.getData() == "") {
			alert("내용을 입력해 주세요.");
			CKEDITOR.instances.ckeditor.focus()
			return;
		}
		if($("#moveBbsId").val() == $("input[name=bbsId]").val()){
			alert("같은 게시판에 복사할 수 없습니다.");
			return;	
		}		
		reNameAtchFile();
		/* document.board.nttSj.value = "<c:out value='${result.nttSj}'/>";
		document.board.nttCn.value = "<c:out value='${result.nttCn}'/>"; */
		document.board.bbsIdNew.value=$("#moveBbsId").val();
		document.board.action = "<c:url value='/pohangTp/community/comCopyBbs.do'/>";
		document.board.submit();
	}
</script>
<spring:message code="bbs125" var="bbs125" />
<spring:message code="bbs120" var="bbs120" />
<!-- 컨텐츠영역 -->
<form name="moveForm" method="POST">
<input type="hidden" name="moveBbsId">
<input type="hidden" name="nttId" value="<c:out value="${result.nttId}"/>" />
</form>
  <div class="contents_wrap">
    <div class="subtitle">
      <div class="lbtn"></div>
      <h2 id="portalBbsTitle"></h2>
      <div class="rbtn"></div>
    </div>
    <div class="topbtngroup">
      <div class="fl">
        <button type="button" class="btn_search width50 bgcolor13" onClick="fnGoList()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn_search width50 bgcolor13" onClick="javascript:fn_egov_update();">저장</button>
      </div>
    </div>
    <div class="subcontents" style="padding:10px;">
      <div class="writepagetxt fr"><i class="fa fa-check" aria-hidden="true"></i>필수 입력항목</div>
      <form:form commandName="board" name="board" method="post" enctype="multipart/form-data">
		<table class="table_write" id="atchFile">
		  <colgroup>
		  <col class="width150">
		  <col>
		  </colgroup>
		  <tbody>
		  <c:if test="${loginVO.uniqId eq 'USRCNFRM_00000000000'}">
			  <tr>
			  	<th>이동</th>
			  	<td>
			  		<select id="moveBbsId" class="width150">
			  			<option value="BBSMSTR_000000000120" <c:if test="${result.bbsId eq 'BBSMSTR_000000000120'}">selected="selected"</c:if>>공지사항</option>
			  			<option value="BBSMSTR_000000000121" <c:if test="${result.bbsId eq 'BBSMSTR_000000000121'}">selected="selected"</c:if>>업무보고</option>
			  			<option value="BBSMSTR_000000000122" <c:if test="${result.bbsId eq 'BBSMSTR_000000000122'}">selected="selected"</c:if>>업무매뉴얼</option>
			  			<option value="BBSMSTR_000000000123" <c:if test="${result.bbsId eq 'BBSMSTR_000000000123'}">selected="selected"</c:if>>자유게시판</option>
			  			<option value="BBSMSTR_000000000124" <c:if test="${result.bbsId eq 'BBSMSTR_000000000124'}">selected="selected"</c:if>>자료실</option>		  			
			  		</select>
			  		  	<input type="button" value="이동" class="btn fileplus" onclick="javascript:fn_moveBbs()"/>
			  		  	<input type="button" value="복사" class="btn fileplus" onclick="javascript:fn_copyBbs()"/>			  		  	
			  	</td>
			
			  </tr>
		  </c:if>
		 <c:set var="isboard" value="${bdMstr.bbsId eq bbs120 || bdMstr.bbsId eq bbs125 || bdMstr.bbsId eq 'BBSMSTR_000000000121' || bdMstr.bbsId eq 'BBSMSTR_000000000122' || bdMstr.bbsId eq 'BBSMSTR_000000000123' || bdMstr.bbsId eq 'BBSMSTR_000000000124'}"/>
					<c:if test="${ isboard && author.indexOf('A') > -1}">
			<tr>
				<th>공지설정</th>
				<td>
					<label><input type="checkbox" name="notice" id="notice" value="1" <c:if test="${result.notice eq '1'}" >checked</c:if>> &nbsp;상단고정</label>
				</td>
			</tr>
		</c:if>
		    <tr>
		      <th>제목<i class="fa fa-check" aria-hidden="true"></i></th>
		      <td><input type="text" name="nttSj" class="inputText width100p" value="<c:out value='${result.nttSj}' />"></td>
		    </tr>
		    <tr>
		      <th>내용<i class="fa fa-check" aria-hidden="true"></i></th>
		      <td><textarea class="textArea width100p height300" id="ckeditor" name="nttCn"><c:out value='${result.nttCn}' /></textarea></td>
		    </tr>
		    <!-- 첨부파일 여러개일 경우 tr태그 반복 -->
			<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
				<c:param name="param_atchFileId" value="${result.atchFileId}" />
			</c:import>
		    <tr>
		      <th>첨부파일</th>
		      <td>
		      	<input type="file" name="" class="inputFile width300 atchFile">
		      	<button type="button" class="btn_search width50 bgcolor14 fileplus" onclick="addAtchFileScollMove()">추가</button>
		      </td>
		    </tr>
		  </tbody>
		</table>
		<input type="hidden" name="returnUrl" value="<c:url value='/pohangTp/community/BoardControllModify.do'/>" />
		<!-- 첨부파일 삭제 후 리턴 URL -->
		
		<input type="hidden" name="moveBbsId">
		<input type="hidden" name="bbsIdNew">
		<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
		<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>" />
		<input type="hidden" name="searchCnd" value="<c:out value='${searchVO.searchCnd}'/>" />
		<input type="hidden" name="searchWrd" value="<c:out value='${searchVO.searchWrd}'/>" />

		<input type="hidden" name="bbsId" value="<c:out value='${result.bbsId}'/>" />
		<input type="hidden" name="nttId" value="<c:out value="${result.nttId}"/>" />
		<input type="hidden" name="ntcrNm" value=<c:out value="${result.ntcrNm}"/> />
		<input type="hidden" name="password" value=<c:out value="${result.password}"/> />
		<input type="hidden" name="bbsAttrbCode" value="<c:out value='${bdMstr.bbsAttrbCode}'/>" />
		<input type="hidden" name="bbsTyCode" value="<c:out value='${bdMstr.bbsTyCode}'/>" />
		<input type="hidden" name="replyPosblAt" value="<c:out value='${bdMstr.replyPosblAt}'/>" />
		<input type="hidden" name="fileAtchPosblAt" value="<c:out value='${bdMstr.fileAtchPosblAt}'/>" />
		<input type="hidden" name="posblAtchFileSize" value="<c:out value='${bdMstr.posblAtchFileSize}'/>" />
		<input type="hidden" name="tmplatId" value="<c:out value='${bdMstr.tmplatId}'/>" />
		<input type="hidden" name="posblAtchFileNumber" value="<c:out value='${bdMstr.posblAtchFileNumber}'/>" />

		<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
		<input type="hidden" name="authFlag" value="<c:out value='${bdMstr.authFlag}'/>" />
		<c:if test="${bdMstr.bbsAttrbCode != 'BBSA01'}">
			<input id="ntceBgnde" name="ntceBgnde" type="hidden" value="10000101">
			<input id="ntceEndde" name="ntceEndde" type="hidden" value="99991231">
		</c:if>
		<c:if test="${anonymous != 'true'}">
			<!--  <input type="hidden" name="ntcrNm" value="dummy">-->
			<!--validator 처리를 위해 지정 -->
			<!-- <input type="hidden" name="password" value="dummy"><!-- validator 처리를 위해 지정 -->
		</c:if>
      </form:form>
    </div>
<!--     <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="fnGoList()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="javascript:fn_egov_update();">저장</button>
      </div>
    </div> -->
  </div>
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
  