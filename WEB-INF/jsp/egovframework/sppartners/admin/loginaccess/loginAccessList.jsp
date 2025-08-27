<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu10" />

<script>

function searchkeydown(event) {
	if(event.keyCode == 13) { fncSearch(); };
}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>로그인 관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">

	</div>
	
	<div class="subcontents">
		<table class="table_list">
			<colgroup>
				<col class="width120">
				<col class="width120">
				<col class="widthauto">
				<col class="widthauto">
				<col class="width120">
			</colgroup>
			<thead>
				<tr>
					<th>로그인 관리</th>
					<th>요일</th>
					<th>시작시간</th>
					<th>종료시간</th>
					<th>상태</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td>로그인</td>
					<td>
						<select class="selectText width100" name="yoil" id="yoil">
							<option value="2" <c:if test="${loginAccess.yoil eq '2' }">selected</c:if>>월</option>
							<option value="3" <c:if test="${loginAccess.yoil eq '3' }">selected</c:if>>화</option>
							<option value="4" <c:if test="${loginAccess.yoil eq '4' }">selected</c:if>>수</option>
							<option value="5" <c:if test="${loginAccess.yoil eq '5' }">selected</c:if>>목</option>
							<option value="6" <c:if test="${loginAccess.yoil eq '6' }">selected</c:if>>금</option>
						</select>
					</td>
					<td>
						<select class="selectText width100" name="sHtime" id="sHtime">
							<option value="18" <c:if test="${loginAccess.sHtime eq '18' }">selected</c:if>>18시</option>
							<option value="19" <c:if test="${loginAccess.sHtime eq '19' }">selected</c:if>>19시</option>
							<option value="20" <c:if test="${loginAccess.sHtime eq '20' }">selected</c:if>>20시</option>
							<option value="21" <c:if test="${loginAccess.sHtime eq '21' }">selected</c:if>>21시</option>
							<option value="22" <c:if test="${loginAccess.sHtime eq '22' }">selected</c:if>>22시</option>
							<option value="23" <c:if test="${loginAccess.sHtime eq '23' }">selected</c:if>>23시</option>
						</select>
						:
						<select class="selectText width100" name="sMtime" id="sMtime">
							<option value="00" <c:if test="${loginAccess.sMtime eq '00' }">selected</c:if>>00분</option>
							<option value="10" <c:if test="${loginAccess.sMtime eq '10' }">selected</c:if>>10분</option>
							<option value="20" <c:if test="${loginAccess.sMtime eq '20' }">selected</c:if>>20분</option>
							<option value="30" <c:if test="${loginAccess.sMtime eq '30' }">selected</c:if>>30분</option>
							<option value="40" <c:if test="${loginAccess.sMtime eq '40' }">selected</c:if>>40분</option>
							<option value="50" <c:if test="${loginAccess.sMtime eq '50' }">selected</c:if>>50분</option>
						</select>
					</td>
					<td>
						<select class="selectText width100" name="eHtime" id="eHtime">
							<option value="18" <c:if test="${loginAccess.eHtime eq '18' }">selected</c:if>>18시</option>
							<option value="19" <c:if test="${loginAccess.eHtime eq '19' }">selected</c:if>>19시</option>
							<option value="20" <c:if test="${loginAccess.eHtime eq '20' }">selected</c:if>>20시</option>
							<option value="21" <c:if test="${loginAccess.eHtime eq '21' }">selected</c:if>>21시</option>
							<option value="22" <c:if test="${loginAccess.eHtime eq '22' }">selected</c:if>>22시</option>
							<option value="23" <c:if test="${loginAccess.eHtime eq '23' }">selected</c:if>>23시</option>
							<option value="00" <c:if test="${loginAccess.eHtime eq '00' }">selected</c:if>>00시</option>
						</select>
						:
						<select class="selectText width100" name="eMtime" id="eMtime">
							<option value="00" <c:if test="${loginAccess.eMtime eq '00' }">selected</c:if>>00분</option>
							<option value="10" <c:if test="${loginAccess.eMtime eq '10' }">selected</c:if>>10분</option>
							<option value="20" <c:if test="${loginAccess.eMtime eq '20' }">selected</c:if>>20분</option>
							<option value="30" <c:if test="${loginAccess.eMtime eq '30' }">selected</c:if>>30분</option>
							<option value="40" <c:if test="${loginAccess.eMtime eq '40' }">selected</c:if>>40분</option>
							<option value="50" <c:if test="${loginAccess.eMtime eq '50' }">selected</c:if>>50분</option>
						</select>
					</td>
					<td><input type="checkbox" name="accFlg" id="accFlg2" value="" <c:if test="${loginAccess.accFlg eq 'N' }">checked="true"</c:if> onchange="javascript:accFlgChange();"><label for="accFlg2">제한</label></td>
				</tr>
			</tbody>
		</table>
	</div>
</div>
<!-- //컨텐츠영역 -->

<script>
	
	/* 저장 버튼 클릭 */
	function accFlgChange(){
		var yoil = document.getElementById('yoil').value;
		var sHtime = document.getElementById('sHtime').value;
		var sMtime = document.getElementById('sMtime').value;
		var eHtime = document.getElementById('eHtime').value;
		var eMtime = document.getElementById('eMtime').value;
		var accFlg = "";
		if(document.getElementById("accFlg2").checked){
			accFlg = 'N';
		}else {
			accFlg = 'Y';
		}
		
		var param = '?yoil=' + yoil  + '&sHtime=' + sHtime  + '&sMtime=' + sMtime  + '&eHtime=' + eHtime  + '&eMtime=' + eMtime + '&accFlg=' + accFlg;
		
		location.href = '${pageContext.request.contextPath}' + "/admin/loginaccess/loginAccessUpdt.do" + param;	
	}
	

</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />