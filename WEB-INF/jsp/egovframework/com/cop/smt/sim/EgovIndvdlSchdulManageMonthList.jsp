<%@page import="java.util.Calendar"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.HashMap"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="egovframework.rte.psl.dataaccess.util.EgovMap"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
java.util.Calendar cal = java.util.Calendar.getInstance();
// java.util.Date dateNow = cal.getInstance(new SimpleTimeZone(0x1ee6280, "KST")).getTime();
//String sImgUrl = "/images/egovframework/com/cop/smt/sim/";
//String sCssUrl = "/css/egovframework/com/cop/smt/sim/";
String strYear = request.getParameter("year");
String strMonth = request.getParameter("month");

int year = cal.get(java.util.Calendar.YEAR);
int month = cal.get(java.util.Calendar.MONTH);
int date = cal.get(java.util.Calendar.DATE);

if(strYear != null) {
	year = Integer.parseInt(strYear);
	month = Integer.parseInt(strMonth);
} else {

}
//년도/월 셋팅
cal.set(year, month, 1);

int startDay = cal.getMinimum(java.util.Calendar.DATE);
int endDay = cal.getActualMaximum(java.util.Calendar.DAY_OF_MONTH);
int start = cal.get(java.util.Calendar.DAY_OF_WEEK);
int newLine = 0;

%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javaScript" language="javascript">

/* ********************************************************
* 초기화 현재날짜
******************************************************** */
jQuery(function() {
	var now = new Date();
	var year = now.getFullYear();
	var month = now.getMonth()+1;
	var day = now.getDate();

	var selYear = <%=year%>;
	var selMonth = <%=month+1%>;

	if( year == selYear && month == selMonth ) {
		jQuery('.calender_s_day').each(function() {
			var tagA = jQuery(this).find('a');
			if( $.trim(tagA.html()) == day ) {
				//jQuery(this).addClass('actived');
				jQuery(this).closest('td').attr('style', 'background: #f6f6f6;');
			}
		});
	}
});

/* ********************************************************
* 개인/부서/전체 일정 조회 설정
******************************************************** */

//개인 부서 전체 일정 선택
function fnEgovIndvdlSchdul(){
	document.IndvdlSchdulManageVO.submit();
}

//검색 기능
function fnSearch(){
	document.IndvdlSchdulManageVO.submit();
}
/* ********************************************************
 * event 조회 처리
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
   	document.IndvdlSchdulManageVO.submit();
}
/* ********************************************************
* 일정 등록 팝업창열기
******************************************************** */
function fnEgovSchdulRegist(Date){
	var retVal;
	var url = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegist.do?schdulBgnde=' />"+Date;
	var varParam = new Object();
	var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 460px; dialogHeight: 620px; resizable=no;toolbar=no;location=no;status=no";
	retVal = window.showModalDialog(url, varParam, openParam);
	//IE에서만 작동
	if(retVal)
	{
		fnCallback(retVal);
	}
// 	window.location.reload(true);
// 	window.("<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegist.do?schdulBgnde=' />"+Date, self , "scrollbars=yes,menubar=no,left=200,top=200,width=450,height=610 resizable=no,toolbar=no,location=no,status=no");
}
//크롬에서만 작동
function showModalDialogCallback(retVal) {
	fnCallback(retVal);
}
function fnCallback(result){
	if(result != null){
		window.location.reload(true);
	}
}
/* ********************************************************
* 일정 상세보기 팝업창열기
******************************************************** */
function fnEgovSchdulDetail(schdulId){

	var retVal;
	var url = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do?schdulId=' />"+schdulId;
// 	var varParam = new Object();
	var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 610px; resizable=no;toolbar=no;location=no;status=no";
	retVal = window.showModalDialog(url, self, openParam);

	if(retVal)
	{
		fnCallback(retVal);
	}
// 	window.location.reload(true);
// 	window.open("<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do?schdulId=' />"+schdulId, self , " scrollbars=yes,menubar=no,left=200,top=200,width=450,height=610 resizable=no,toolbar=no,location=no,status=no");
}
function showModalDialogCallback() {
    setTimeout(function() {
       window.location.reload(true);
    }, 300);
}
/* ********************************************************
* select로 선택해서 달력 조회
******************************************************** */
function onClickSearch() {
	var year = $("select[name=selectYear]").val();
	var month = $("select[name=selectMonth]").val();
	if (month == "") {
		month = <%=month%>;
	}
	document.IndvdlSchdulManageVO.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=" + year + "&month=" + month;
	document.IndvdlSchdulManageVO.submit();
}
</script>

<!-- 컨텐츠영역 -->
<form name="IndvdlSchdulManageVO" id="IndvdlSchdulManageVO" action="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=<%=year%>&month=<%=month%>" method="post">
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>나의일정</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<select name="searchCondition" class="selectText fl width150">
				<option value=''>검색범위선택</option>
				<option value='1' <c:if test="${searchCondition == '1'}">selected="selected"</c:if>>일정명</option>
				<option value='2' <c:if test="${searchCondition == '2'}">selected="selected"</c:if>>일정내용</option>
				<option value='3' <c:if test="${searchCondition == '3'}">selected="selected"</c:if>>작성자</option>
			</select>
			<input type="text" name="searchKeyword" class="inputText fl width200" value="${searchKeyword }" onkeydown="javascript:fncSearchEnter();" placeholder="검색어 입력"/>
			<button type="button" onclick="fnSearch()" class="btn_search width50 bgcolor13">검색</button>
		</div>
		<div class="fr">
			<%
				String nowYear = Integer.toString(year);
				String nowMonth = Integer.toString(month+1);
				if(nowMonth.length()<2){
					nowMonth = "0" + nowMonth;
				}
				String nowDate = Integer.toString(date);
				if(nowDate.length()<2){
					nowDate = "0" + nowDate;
				}
				String today = nowYear+nowMonth+nowDate;
			%>
			<button class="btn_search width50 bgcolor13" type="button" onclick="fnEgovSchdulRegist(<%=today%>);">등록</button>
		</div>
	</div>

	<div class="subcontents">
		<ul class="tabmenu">
			<li class="actived"><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />">월간일정</a></li>
			<li><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageWeekList.do' />">주간일정</a></li>
			<li><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />">일별일정</a></li>
		</ul>
<!-- 		<div class="fr" style="margin-right:20px;"> -->
<!-- 			<button class="btn">오늘</button> -->
<!-- 		</div> -->
		<div class="tabmenuline"></div>
		<div class="space20"></div>
		<div class="calendar_category">
			<c:forEach var="schdulKindCodeValue" items="${schdulKindCodeList}" varStatus="status">
				<c:if test="${schdulKindCodeValue eq 2}">
					<c:set var="kc2" value='checked="checked"'/>
				</c:if>
				<c:if test="${schdulKindCodeValue eq 1}">
					<c:set var="kc1" value='checked="checked"'/>
				</c:if>
				<c:if test="${schdulKindCodeValue eq 3}">
					<c:set var="kc3" value='checked="checked"'/>
				</c:if>
				<c:if test="${schdulKindCodeValue eq 4}">
					<c:set var="kc4" value='checked="checked"'/>
				</c:if>
			</c:forEach>
			<input type="checkbox" name="schdulKindCode" value="2" ${kc2} onclick="javascript:fnEgovIndvdlSchdul();"/><span class='p_schedule'></span>개인일정
			<input type="checkbox" name="schdulKindCode" value="1" ${kc1} onclick="javascript:fnEgovIndvdlSchdul();"/><span class='s_schedule'></span>팀일정
			<input type="checkbox" name="schdulKindCode" value="3" ${kc3} onclick="javascript:fnEgovIndvdlSchdul();"/><span class='a_schedule'></span>법인일정
			<input type="checkbox" name="schdulKindCode" value="4" ${kc4} onclick="javascript:fnEgovIndvdlSchdul();"/><span class='w_schedule'></span>협회장님 일정
		</div>
		<div class="space20"></div>
		<div class="s_calendar">
			<div class="calender_herder">
				<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=<%=year-1%>&amp;month=<%=month%>" target="_self">
					<img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전해">
				</a>
				<a href="#">
					<strong><%=year%>년</strong>
				</a>
				<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=<%=year+1%>&amp;month=<%=month%>" target="_self">
					<img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음해">
				</a>
				&nbsp;&nbsp;&nbsp;&nbsp;
				<%if(month>0) {%>
				<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=<%=year%>&amp;month=<%=month-1%>" target="_self">
					<img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전달">
				</a>
				<%} %>
				<a href="#">
					<strong><%=month+1%>월</strong>
				</a>
				<%if(month<11) {%>
				<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />?year=<%=year%>&amp;month=<%=month+1%>" target="_self">
					<img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음달">
				</a>
				<%} %>
				<a href="#" class="fr">
					<select name="selectYear" class="selectText width120" onchange="onClickSearch()">
						<option value="<%=year - 5%>"><%=year - 5%>년</option>
						<option value="<%=year - 4%>"><%=year - 4%>년</option>
						<option value="<%=year - 3%>"><%=year - 3%>년</option>
						<option value="<%=year - 2%>"><%=year - 2%>년</option>
						<option value="<%=year - 1%>"><%=year - 1%>년</option>
						<option value="<%=year%>" selected><%=year%>년</option>
						<option value="<%=year + 1%>"><%=year + 1%>년</option>
						<option value="<%=year + 2%>"><%=year + 2%>년</option>
					</select>
					<select name="selectMonth" class="selectText width120" onchange="onClickSearch()">
						<option value='<%=month%>'><%=month+1%>월</option>
						<option value='0'>1월</option>
						<option value='1'>2월</option>
						<option value='2'>3월</option>
						<option value='3'>4월</option>
						<option value='4'>5월</option>
						<option value='5'>6월</option>
						<option value='6'>7월</option>
						<option value='7'>8월</option>
						<option value='8'>9월</option>
						<option value='9'>10월</option>
						<option value='10'>11월</option>
						<option value='11'>12월</option>
					</select>
					<strong>&nbsp;</strong>
				</a>
				<!-- 오늘 날짜 출력-->
				<div class="calender_today"></div>
			</div>
		<!-- p_schedule 개인스케줄, s_schedule 공유스케줄 -->
		<table class="calender_s">
		<thead>
			<tr>
				<th>SUN</th>
				<th>MON</th>
				<th>TUE</th>
				<th>WED</th>
				<th>THU</th>
				<th>FRI</th>
				<th>SAT</th>
			</tr>
		</thead>
		<tbody>
		<%
			List listResult = (List) request.getAttribute("resultList");
			EgovMap egovMap = new EgovMap();
			out.println("<tr>");
			for (int i = 1; i < start; i++) {
				out.println("<td></td>");
				newLine++;
			}

			for (int i = 1; i <= endDay; i++) {
				String sUseDate = Integer.toString(year);
				sUseDate += Integer.toString(month + 1).length() == 1 ? "0" + Integer.toString(month + 1) : Integer.toString(month + 1);
				sUseDate += Integer.toString(i).length() == 1 ? "0" + Integer.toString(i) : Integer.toString(i);

				int iUseDate = Integer.parseInt(sUseDate);
				out.println("<td><div style=' float: left; width: 10%;' class='calender_s_day'> <a href='javascript:fnEgovSchdulRegist(" + iUseDate + ")'>");
				%>
				<%=i%>
				<% out.println("</a>");%>
				<%
				int flag = 0;
				if (listResult != null) {
					out.println("</div><div style='margin-top:5px; margin-bottom:5px; float: left; width: 90%;'>&nbsp;");
					for (int j = 0, n = listResult.size(); j < n; j++) {
						egovMap = (EgovMap) listResult.get(j);
						String schdulKindCode = (String)egovMap.get("schdulKindCode");
						int iBeginDate = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(0, 8).replaceAll("[^0-9]", ""));
						int iBeginEnd = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(0, 8).replaceAll("[^0-9]", ""));
						if( schdulKindCode.equals("9") ) {
							iBeginDate = Integer.parseInt( sUseDate.substring(0, 4).replaceAll("[^0-9]", "") + ((String)egovMap.get("schdulBgnde")).substring(4, 8).replaceAll("[^0-9]", "") );
							iBeginEnd = Integer.parseInt( sUseDate.substring(0, 4).replaceAll("[^0-9]", "") + ((String)egovMap.get("schdulEndde")).substring(4, 8).replaceAll("[^0-9]", "") );
						}
						if (iUseDate >= iBeginDate && iUseDate <= iBeginEnd) {
							if (schdulKindCode.equals("9")) {
								 if (flag != i) {%>
									<img src="<c:url value='/images/egovframework/com/cop/smt/sim/birth01.png'/>" alt='생일'/> &nbsp;
								 <%
								 }
								 flag = i;
								 %>
							 	<abbr title="생일">[<%=(String)egovMap.get("userNm") %>] </abbr>
							<%}%>
						<%}
					}
					out.println("</div><br/>");
					for (int j = 0, n = listResult.size(); j < n; j++) {
						egovMap = (EgovMap) listResult.get(j);
						int iBeginDate = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(0, 8).replaceAll("[^0-9]", ""));
						int iBeginEnd = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(0, 8).replaceAll("[^0-9]", ""));
						int bgnHH = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(8, 10).replaceAll("[^0-9]", ""));
						int bgnMM = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(10, 12).replaceAll("[^0-9]", ""));
						int endHH = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(8, 10).replaceAll("[^0-9]", ""));
						int endMM = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(10, 12).replaceAll("[^0-9]", ""));
						String sLocation = (String)egovMap.get("schdulPlace");
						String schdulKindCode = (String)egovMap.get("schdulKindCode");
						String schdulSe = (String)egovMap.get("schdulSe");
						if (iUseDate >= iBeginDate && iUseDate <= iBeginEnd) {
							if (schdulKindCode.equals("2")) {
								if( schdulSe.equals("R") || schdulSe.equals("Q") ){%>
									<span class="p_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>"><%=(String)egovMap.get("schdulNm") %></abbr></a><br/>
								<%}
								else{%>
									<span class="p_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>">[<%=(String)egovMap.get("userNm") %>] <%=(String)egovMap.get("codeNm") %></abbr></a><br/>
								<%}%>
							<%} else if (schdulKindCode.equals("1")) {
									if( schdulSe.equals("R") || schdulSe.equals("Q") ){%>
										<span class="s_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>"><%=(String)egovMap.get("schdulNm") %></abbr></a><br/>
									<%}
									else{%>
										<span class="s_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>">[<%=(String)egovMap.get("userNm") %>] <%=(String)egovMap.get("codeNm") %></abbr></a><br/>
									<%}%>
							<%} else if (schdulKindCode.equals("3")) {
									if( schdulSe.equals("R") || schdulSe.equals("Q") ){%>
										<span class="a_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>"><%=(String)egovMap.get("schdulNm") %></abbr></a><br/>
									<%}
									else{%>
										<span class="a_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>">[<%=(String)egovMap.get("userNm") %>] <%=(String)egovMap.get("codeNm") %></abbr></a><br/>
									<%} %>
							<%} else if (schdulKindCode.equals("4")) {%>
								<span class="w_schedule"></span><a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')"><abbr title="제목 : <%=(String)egovMap.get("schdulNm") %><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <%=bgnHH%>시<%=bgnMM%>분 - <%=endHH%>시<%=endMM%>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <%=sLocation %><%}%>">[원장님 일정]</abbr></a><br/>
<%-- 							<%} else if (schdulKindCode.equals("9")) {%> --%>
<%-- 								&nbsp<img src="/images/egovframework/com/cop/smt/sim/birth01.png" alt="생일"/> &nbsp;<%=(String)egovMap.get("userNm") %><br/> --%>
							<%}%>
<%-- 							<a href="javascript:fnEgovSchdulDetail('<%=(String)egovMap.get("schdulId")%>')">[<%=(String)egovMap.get("userNm") %>] &nbsp; <%=(String)egovMap.get("schdulNm") %></a><br/> --%>
						<%}
					}
				} else {
					out.println("</div>");
				}
				out.println("</td>");
				newLine++;
				if (newLine == 7) {
					out.println("</tr>");
					out.println("<tr>");
					newLine = 0;
				}
			}
			//마지막 공란 LOOP
			while(newLine > 0 && newLine < 7) {
				out.println("<TD>&nbsp;</TD>");
				newLine++;
			}
		%>

			</tbody>
			</table>
		</div>
	</div>

	<%-- <div class="bottombtngroup">
		<div class="fr">
			<button class="btn" type="button" onclick="fnEgovSchdulRegist(<%=today%>);">등록</button>
		</div>
	</div> --%>
</div>
<!-- //공개된 일정 -->
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />