
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />
<script>
function onlyNumber(event) {
	event = event || window.event;
	var keyID = (event.which) ? event.which : event.keyCode;
	if ((keyID >= 48 && keyID <= 57) || (keyID >= 96 && keyID <= 105) || keyID == 8 || keyID == 46 || keyID == 37 || keyID == 39 || keyID == 9){
		return;
	} else {
		return false;
	}
}
function fn_saveMileage(){
	if(!confirm('저장하시겠습니까?')){
		return;
	}
	<c:if test='${empty resultList }'>
		document.mileageForm.emptyGbn.value="0";
	</c:if>
	<c:if test='${not empty resultList}'>
	document.mileageForm.emptyGbn.value="1";
	</c:if>
	document.mileageForm.action="<c:url value='/pohangTp/community/MileageSave.do'/>";
	document.mileageForm.submit();
}
function fn_goBack(){
	history.back();
}
function fnGoUserList(){
	document.mileageForm.action="<c:url value='/pohangTp/community/userMileageList.do'/>";
	document.mileageForm.submit();
}
</script>
<div class="contents_wrap">
	 <div class="subtitle">
      <div class="lbtn"></div>
      <h2 id="portalBbsTitle">마일리지</h2>
      <div class="rbtn"></div>
    </div>
        <div class="topbtngroup">
      <div class="fl">
      	<button type="button" class="btn" onClick="fnGoUserList()">사용자마일리지보기</button>
        <button type="button" class="btn" onClick="fnGoList()">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="javascript:fn_saveMileage();">저장</button>
      </div>
    </div>
    <div class="subcontents top110 calc160">
      <div class="writepagetxt fr"><i class="fa fa-check" aria-hidden="true"></i>필수 입력항목</div>
      <form name="mileageForm" method="post" >
      <input type="hidden" name="emptyGbn"/>
      	<input type="hidden"  name="flag"/>
		<table class="tablewrite" id="atchFile">
			<tbody>
			<tr >
				<th rowspan="2"></th>
				<th colspan="4">마일리지</th>
			</tr>
			
			<tr>
				<th>글작성</th>
				<th>댓글</th>
				<th>즐겨찾기</th>
				<th>추천</th>
			</tr>
			<c:if test="${not empty resultList}">			
				<c:forEach var="result" items="${resultList }" varStatus="status" >
					<tr>
						<c:choose>
							<c:when test="${result.bbsCode eq '1'}">
								<th>자유게시판</th>
							</c:when>
							<c:when test="${result.bbsCode eq '2'}">
								<th>자료실</th>
							</c:when>
							<c:when test="${result.bbsCode eq '3'}">
								<th>시스템사용문의</th>
							</c:when>
							<c:when test="${result.bbsCode eq '4'}">
								<th>지식정보관리</th>
							</c:when>
							<c:when test="${result.bbsCode eq '5'}">
								<th>지식Q&A</th>
							</c:when>
						</c:choose>
						
						<input type="hidden" value="<c:out value='${result.bbsCode }'/>" name="mileageVO[${status.index }].bbsCode"/>
						<td align="center"><input type="text" class="width120" name="mileageVO[${status.index }].mgBbsWrite" value="<c:out value='${result.mgBbswrite }'/>" onkeydown='return onlyNumber(event)' maxlength="5"></td>
						<td align="center"><input type="text" class="width120" name="mileageVO[${status.index }].mgComment" value="<c:out value='${result.mgComment}'/>" onkeydown='return onlyNumber(event)' maxlength="5"></td>
						<c:choose>
							<c:when test="${result.bbsCode eq '4' }">
								<td align="center"><input type="text" class="width120" name="mileageVO[${status.index }].mgFavorites" value="<c:out value='${result.mgFavorites }'/>" onkeydown='return onlyNumber(event)' maxlength="5"></td>
								<td align="center"><input type="text" class="width120" name="mileageVO[${status.index }].mgRecommend" value="<c:out value='${result.mgRecommend }'/>" onkeydown='return onlyNumber(event)' maxlength="5"></td>
							</c:when>
							<c:otherwise>
								<td align="center"></td>
								<td align="center"></td>
							</c:otherwise>
						</c:choose>
						
					</tr>
				</c:forEach>
			</c:if>
			<c:if test="${empty resultList }">
				 <tr>
					<th>자유게시판</th>
					<input type="hidden" value="1" name="mileageVO[0].bbsCode"/>
					<td align="center"><input type="text" class="width120" name="mileageVO[0].mgBbsWrite"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[0].mgComment"></td>
					<td align="center"></td>
					<td align="center"></td>
				</tr>
				<tr>
					<th>자료실</th>
					<input type="hidden" value="2" name="mileageVO[1].bbsCode"/>
					<td align="center"><input type="text" class="width120" name="mileageVO[1].mgBbsWrite"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[1].mgComment"></td>
					<td align="center"></td>
					<td></td>
				</tr>
				<tr>
					<th>시스템사용문의</th>
					<input type="hidden" value="3" name="mileageVO[2].bbsCode"/>
					<td align="center"><input type="text" class="width120" name="mileageVO[2].mgBbsWrite"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[2].mgComment"></td>
					<td align="center"></td>
					<td align="center"></td>
				</tr>
				<tr>
					<th>지식정보관리</th>
					<input type="hidden" value="4" name="mileageVO[3].bbsCode"/>
					<td align="center"><input type="text" class="width120" name="mileageVO[3].mgBbsWrite"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[3].mgComment"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[3].mgFavorites"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[3].mgRecommend"></td>
				</tr>
				<tr>
					<th>지식Q&A</th>
					<input type="hidden" value="5" name="mileageVO[4].bbsCode"/>
					<td align="center"><input type="text" class="width120" name="mileageVO[4].mgBbsWrite"></td>
					<td align="center"><input type="text" class="width120" name="mileageVO[4].mgComment"></td>
					<td align="center"></td>
					<td align="center"></td>
				</tr> 
			</c:if>
			</tbody>
		</table>
		</form>
		</div>
<!-- 		 <div class="bottombtngroup">
      <div class="fl">
        <button type="button" class="btn" onClick="javascript:fn_goBack();">취소</button>
      </div>
      <div class="fr">
        <button type="button" class="btn" onClick="javascript:fn_saveMileage();">저장</button>
      </div>
    </div> -->
</div>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />