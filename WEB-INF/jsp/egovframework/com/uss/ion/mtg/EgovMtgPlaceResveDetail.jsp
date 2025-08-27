<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", user.getAuthor());
%>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<form:form commandName="mtgPlaceResve" name="mtgPlaceResve" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
		<div style="visibility:hidden;display:none;"><input name="iptSubmit" type="submit" value="전송" title="전송"></div>
		<input type="hidden" name="cmd" value="updt" >
		<input type="hidden" name="mtgPlaceId" value ="<c:out value='${mtgPlaceManageVO.mtgPlaceId}'/>">
		<input type="hidden" name="resveDe"    value ="<c:out value='${mtgPlaceManageVO.resveDe   }'/>"/>
		<input type="hidden" name="resveId"    value ="<c:out value='${mtgPlaceManageVO.resveId   }'/>"/> 
		<input type="hidden" name="wid"        value ="<c:out value='${mtgPlaceManageVO.wid   }'/>"/> 
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<c:if test="${mtgPlaceManageVO.mtgPlaceTemp2 eq loginUniqId || author.indexOf('A') > -1}">
				<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManage(); return false;">수정</button>
				<button type="button" class="btn" onclick="fncDeleteMtgPlaceResve(); return false;">예약취소</button>
			</c:if>
		</div>
		</form:form>
	</div>

	<div class="subcontents top110 calc160">
		<div class="space30"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의예약내역</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150"/>
				<col class="widthauto"/>
				<col class="width150"/>
				<col class="widthauto"/>
			</colgroup>
			<tbody>
				<tr>
					<th>제목</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.mtgSj}'/></td>
				</tr>
				<tr>
					<th>회의실</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.mtgPlaceNm}'/></td>
				</tr>
				<tr>
					<th>위치</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.mtgPlaceTemp3}'/><c:out value='${mtgPlaceManageVO.lcDetail}'/></td>
				</tr>
				<tr>
					<th>이미지</th>
					<td colspan="3">
						<c:if test="${!empty mtgPlaceManageVO.atchFileId}">
							<c:import charEncoding="utf-8" url="/uss/ion/mtg/selectMtgPlaceImage.do" >
								<c:param name="param_atchFileId" value="${mtgPlaceManageVO.atchFileId}" />
							</c:import>
						</c:if>	
					</td>
				</tr>
				<tr>
					<th>예약자</th>
					<td><c:out value='${mtgPlaceManageVO.mtgPlaceTemp4}'/></td>
					<th>소속부서</th>
					<td><c:out value='${mtgPlaceManageVO.mtgPlaceTemp5}'/></td>
				</tr>
				<tr>
					<th>예약시간</th>
					<td colspan="3"><c:out value='${mtgPlaceManageVO.resveDe}'/> &nbsp;&nbsp;<c:out value='${mtgPlaceManageVO.resveBeginTm}'/> ~ <c:out value='${mtgPlaceManageVO.resveEndTm}'/></td>
				</tr>
				<tr>
					<th>내부회의참석자</th>
					<td colspan="3">
						<c:forEach var="InnerAtdrnInfo" items="${InnerAtdrnList}" varStatus="status">
							<input name="innerAtdrnUserNm" type="text" size="10" value="<c:out value='${InnerAtdrnInfo.innerAtdrnUserNm}'/> <c:out value='${InnerAtdrnInfo.innerAtdrnRspofcNm}'/>" style="width:40%; border:none; background-color:transparent;"  disabled="disabled" style="width:5%;"><br/>
						</c:forEach>
					</td>
				</tr>
				<tr>
					<th>외부회의참석자</th>
					<td colspan="3">
						<c:forEach var="ExtrlAtdrnInfo" items="${ExtrlAtdrnList}" varStatus="status">
							<input name="extrlMtgAtdrn" type="text" size="10" value="<c:out value='${ExtrlAtdrnInfo.atdrnEmail}'/>" maxlength="50" style="width:40%; border:none; background-color:transparent;"  disabled="disabled" title=외부회의참석자><br>
						</c:forEach>
					</td>
				</tr>
			</tbody>
		</table>
	</div>

	<%-- <div class="bottombtngroup">
	<form:form commandName="mtgPlaceResve" name="mtgPlaceResve" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
		<div style="visibility:hidden;display:none;"><input name="iptSubmit" type="submit" value="전송" title="전송"></div>
		<input type="hidden" name="cmd" value="updt" >
		<input type="hidden" name="mtgPlaceId" value ="<c:out value='${mtgPlaceManageVO.mtgPlaceId}'/>">
		<input type="hidden" name="resveDe"    value ="<c:out value='${mtgPlaceManageVO.resveDe   }'/>"/>
		<input type="hidden" name="resveId"    value ="<c:out value='${mtgPlaceManageVO.resveId   }'/>"/> 
		<div class="fl">
			<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManageList(); return false;">목록</button>
		</div>
		<div class="fr">
			<c:if test="${mtgPlaceManageVO.mtgPlaceTemp2 eq loginUniqId || author.indexOf('A') > -1}">
				<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManage(); return false;">수정</button>
				<button type="button" class="btn" onclick="fncDeleteMtgPlaceResve(); return false;">예약취소</button>
			</c:if>
		</div>
	</form:form>
	</div> --%>
</div>

<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<validator:javascript formName="mtgPlaceManage" staticJavascript="false" xhtml="true" cdata="false"/>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialog.js'/>" ></script>
<script>
var ctx = "${pageContext.request.contextPath}";

function fncSelectMtgPlaceResveManageList() {
    var varFrom = document.getElementById("mtgPlaceResve");
    varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>";
    varFrom.submit();       
}

<c:if test="${mtgPlaceManageVO.mtgPlaceTemp2 eq loginUniqId || author.indexOf('A') > -1}">
	/*설명 : 회의실 예약 수정조회 */
	function fncSelectMtgPlaceResveManage() {
		var varFrom = document.getElementById("mtgPlaceResve");
		varFrom.cmd.value  = "updt";
		varFrom.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>";
		varFrom.submit();   
	}
	
	/*설명 : 회의실 예약 삭제 */
	function fncDeleteMtgPlaceResve() {
		var varFrom = document.getElementById("mtgPlaceResve");
		varFrom.action = "<c:url value='/uss/ion/mtg/deleteMtgPlaceResve.do'/>";
		var wid = $('[name=wid]').val();
		if (wid == 0) {
			alert("(재)포항테크노파크에서 만든 회의실은 삭제할 수 없습니다.");
			return false;
		} else {
			if(confirm("취소 하시겠습니까?")){
				$.post(ctx + '/uss/ion/mtg/deleteMtgPlaceResve.do', $('[name=mtgPlaceResve]').serialize(), function(data) {
					if (data.success == true) {
						var url = 'http://www.ptp.or.kr/api/met_api.php';
						jQuery.ajax({
							url : url,
							contentType: "application/json; charset=utf-8;",
							data : {
								act : 'delete',
								wid : wid
							},
							type : 'get',
							dataType : 'jsonp',
							jsonpCallback: 'myCallback'
						}).success(function(data) {
							location.href = ctx + '/uss/ion/mtg/selectMtgPlaceResveManageList.do';
							alert('회의실 삭제를 완료 하였습니다.');
						}).fail(function(obj, status, errorMsg) {
							alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
						});
					} else {
						alert('회의실 삭제에 실패 하였습니다.');
					}
				});
			}
		}
	}
</c:if>
</script>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
