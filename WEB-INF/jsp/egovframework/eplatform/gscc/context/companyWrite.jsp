<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />
<style>
<!--
#calImg {
	font-size: 20px;
	margin-left: 1px;
	vertical-align: middle;
}
-->
</style>

<script type="text/javascript">
	
	
	function fngotoWrite() {
		
		if(document.frm.companynm.value == "")
		{
			alert("기업명을 입력해 주세요.");
			document.frm.companynm.focus();
			return;
		}
		if(document.frm.ceo.value == "")
		{
			alert("대표자명을 입력해 주세요.");
			document.frm.ceo.focus();
			return;
		}
		if(document.frm.startdate.value == "" ||  document.frm.startdate.value.length != 10){
			alert("설립일자를 입력하지 않았거나, 잘못된 형식입니다,");
			document.frm.startdate.focus();
			return; 
		}
		
		document.frm.startdate.value = document.frm.startdate.value.replace(/-/gi, "");
		if(document.frm.homepage.value != "")
		{
			document.frm.homepage.value = "http://" + document.frm.homepage.value;
		}
		document.frm.firstTel.value = document.frm.P_PHONE1.value + "-" + document.frm.P_PHONE2.value + "-" + document.frm.P_PHONE3.value;
		document.frm.fax.value = document.frm.fax1.value + "-" + document.frm.fax2.value + "-" + document.frm.fax3.value;
		
		document.frm.action = "<c:url value='/eplatform/gscc/context/addTbCompanyinfo.do'/>";
		document.frm.submit();
	}

	function fngotoModify(){
		if(document.frm.companynm.value == "")
		{
			alert("기업명을 입력해 주세요.");
			document.frm.companynm.focus();
			return;
		}
		if(document.frm.ceo.value == "")
		{
			alert("대표자명을 입력해 주세요.");
			document.frm.ceo.focus();
			return;
		}
		if(document.frm.startdate.value == "" ||  document.frm.startdate.value.length != 10){
			alert("설립일자를 입력하지 않았거나, 잘못된 형식입니다,");
			document.frm.startdate.focus();
			return; 
		}
		
		document.frm.startdate.value = document.frm.startdate.value.replace(/-/gi, "");
		document.frm.homepage.value = "http://" + document.frm.homepage.value;
		document.frm.firstTel.value = document.frm.P_PHONE1.value + "-" + document.frm.P_PHONE2.value + "-" + document.frm.P_PHONE3.value;
		document.frm.fax.value = document.frm.fax1.value + "-" + document.frm.fax2.value + "-" + document.frm.fax3.value;
		
		document.frm.action = "<c:url value='/eplatform/gscc/context/modifyCompanyinfo.do'/>";
		document.frm.submit();
	}	
	function fnInitData(){
		var tmp;
		document.frm.homepage.value = document.frm.homepage.value.replace("http://", "");
		if(document.frm.firstTel.value != "" ){
			tmp = document.frm.firstTel.value.split("-");
			document.frm.P_PHONE1.value = tmp[0];
			document.frm.P_PHONE2.value = tmp[1];
			document.frm.P_PHONE3.value = tmp[2];		
		}
		if(document.frm.fax.value != ""){
			tmp = document.frm.fax.value.split("-");
			document.frm.fax1.value = tmp[0];
			document.frm.fax2.value = tmp[1];
			document.frm.fax3.value = tmp[2];	
		}	
				
	}
</script>

<body onload="javascript:fnInitData()">
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>기업편람</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
			<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">기업편람</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
			<form name="frm" method="post" >	
			<div class="subcontents">
	          <table class="tablewrite">
	            <colgroup>
	            <col class="width120">
	            <col class="width230">
	            <col class="width120">
	            <col class="width230">
	            </colgroup>
	            <tbody>
	              <tr>
	                <th>기업명</th>
	                <td colspan="3"><input type="text" name="companynm" class="width566" value="<c:out value='${tbCompanyinfoVO.companynm}'/>"></td>
	              </tr>
	              <tr>
	                <th>대표자명</th>
	                <td><input type="text" name="ceo" class="width200" placeholder="두명이상일 경우 ,콤마로 구분" value="<c:out value='${tbCompanyinfoVO.ceo}'/>"></td>
	                <th>설립일자</th>
	                <td>
	                	<fmt:parseDate var="sdate" value="${tbCompanyinfoVO.startdate}" pattern="yyyyMMdd" />						
	                	<input type="text" name="startdate" class="width180" placeholder="예)2016-01-01" value="<fmt:formatDate value="${sdate}" pattern="yyyy-MM-dd" />">
	                	<a href="#LINK" onClick="javascript:fn_egov_NormalCalendar(document.frm, document.frm.startdate);"> <i id="calImg" class="fa fa-calendar-check-o"></i></a>
	                </td>
	                	
	              </tr>
	              <tr>
	                <th>대표번호</th>
	                <td><select name="P_PHONE1" title="전화번호 첫번째 자리 선택" id="P_PHONE1">
	                    <option title="02" value="02">02</option>
	                    <option title="031" value="031">031</option>
	                    <option title="032" value="032">032</option>
	                    <option title="033" value="033">033</option>
	                    <option title="041" value="041">041</option>
	                    <option title="042" value="042">042</option>
	                    <option title="043" value="043">043</option>
	                    <option title="044" value="044">044</option>
	                    <option title="051" value="051">051</option>
	                    <option title="052" value="052">052</option>
	                    <option title="053" value="053">053</option>
	                    <option title="054" value="054">054</option>
	                    <option title="055" value="055">055</option>
	                    <option title="061" value="061">061</option>
	                    <option title="062" value="062">062</option>
	                    <option title="063" value="063">063</option>
	                    <option title="064" value="064">064</option>
	                  </select>
	                  &nbsp;<input name="P_PHONE2" title="전화번호 두번째 입력 칸" class="width50" id="P_PHONE2" type="text" maxlength="4">
	                  &nbsp;<input name="P_PHONE3" title="전화번호 세번째 입력 칸" class="width50" id="P_PHONE3" type="text" maxlength="4">
	                  <input type="hidden" name="firstTel" value="<c:out value='${tbCompanyinfoVO.firstTel}'/>">
	                </td>
	                <th>대표팩스</th>
	                <td><select name="fax1" title="팩스번호 첫번째 자리 선택" id="fax1">
	                    <option title="02" value="02">02</option>
	                    <option title="031" value="031">031</option>
	                    <option title="032" value="032">032</option>
	                    <option title="033" value="033">033</option>
	                    <option title="041" value="041">041</option>
	                    <option title="042" value="042">042</option>
	                    <option title="043" value="043">043</option>
	                    <option title="044" value="044">044</option>
	                    <option title="051" value="051">051</option>
	                    <option title="052" value="052">052</option>
	                    <option title="053" value="053">053</option>
	                    <option title="054" value="054">054</option>
	                    <option title="055" value="055">055</option>
	                    <option title="061" value="061">061</option>
	                    <option title="062" value="062">062</option>
	                    <option title="063" value="063">063</option>
	                    <option title="064" value="064">064</option>
	                  </select>
	                  &nbsp;<input name="fax2" title="팩스번호 두번째 입력 칸" class="width50" id="fax2" type="text" maxlength="4">
	                  &nbsp;<input name="fax3" title="팩스번호 세번째 입력 칸" class="width50" id="fax3" type="text" maxlength="4">
	                  <input type="hidden" name="fax" value="<c:out value='${tbCompanyinfoVO.fax}'/>">
	              </td>
	              </tr>
	              <tr>
	                <th>주소</th>
	                <td colspan="3"><input type="text" name="addr" class="width566" value="<c:out value='${tbCompanyinfoVO.addr}'/>"></td>
	              </tr>
	              <tr>
	                <th>홈페이지</th>
	                <td colspan="3">http://
	                  <input type="text" name="homepage" class="width520" value="<c:out value='${tbCompanyinfoVO.homepage}'/>"></td>
	              </tr>
	              <tr>
	                <th>사업분야</th>
	                <td colspan="3"><textarea name="business" class="width100p height250"><c:out value='${tbCompanyinfoVO.business}'/></textarea></td>
	              </tr>
	            </tbody>
	          </table>
	          <div class="btngroup fright">
	          	<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/companylist.do'/>'">취소</button>
	          	<c:choose>        	
		          	<c:when test="${tbCompanyinfoVO.modify == 'Y'}">
						<button type="button" class="btn01 bgcolor01" onClick="javascript:fngotoModify()">저장</button>
					</c:when>
					<c:otherwise>
						<button type="button" class="btn01 bgcolor01" onClick="javascript:fngotoWrite()">저장</button>
					</c:otherwise>	
				</c:choose>            
	          </div>
	        </div>
	        	<input type="hidden" name="cid" value="<c:out value='${tbCompanyinfoVO.cid}'/>">
	        	<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
	        </form>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
