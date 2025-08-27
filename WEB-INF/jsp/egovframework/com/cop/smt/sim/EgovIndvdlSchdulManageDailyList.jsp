<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.HashMap"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.util.Calendar"%>
<%@ page import="egovframework.rte.psl.dataaccess.util.EgovMap"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%!
    public String DateTypeIntForString(int iInput){
		String sOutput = "";
		if(Integer.toString(iInput).length() == 1){
			sOutput = "0" + Integer.toString(iInput);
		}else{
			sOutput = Integer.toString(iInput);
		}

       return sOutput;
    }
%>

<%

String sImgUrl = "<c:url value='/images/egovframework/com/cmm/'/>";
String sCssUrl = "<c:url value='/css/egovframework/com/cmm/'/>";

int iNowYear = (Integer)request.getAttribute("year");
pageContext.setAttribute("iNowYear", iNowYear);

int iNowMonth = (Integer)request.getAttribute("month");
pageContext.setAttribute("iNowMonth", iNowMonth);

int iNowDay = (Integer)request.getAttribute("day");
pageContext.setAttribute("iNowDay", iNowDay);

java.util.Calendar cal = java.util.Calendar.getInstance();

int year = cal.get(java.util.Calendar.YEAR);
int month = cal.get(java.util.Calendar.MONTH);
int date = cal.get(java.util.Calendar.DATE);

//년도/월 셋팅
cal.set(iNowYear, iNowMonth, 1);

int iEndDay = cal.getActualMaximum(java.util.Calendar.DAY_OF_MONTH);

Integer[] dayArr = new Integer[iEndDay];
for (int i = 0; i < iEndDay; i++) {
	dayArr[i] = i + 1;
}
pageContext.setAttribute("dayArr", dayArr);

%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<script>

// var gOpener = parent.document.all? parent.document.IndvdlSchdulManageVO : parent.document.getElementById("IndvdlSchdulManageVO") ;
// /* ********************************************************
// * 주관 부서 팝업창열기
// ******************************************************** */
// function fn_egov_regist_DeptSchdulManage(sDate){

// 	gOpener.schdulBgnde.value = sDate;
// 	gOpener.schdulEndde.value = sDate;
// 	gOpener.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegist.do' />";
// 	gOpener.submit();
// }


// /* ********************************************************
// * 주관 부서 팝업창열기
// ******************************************************** */
// function fn_egov_detail_DeptSchdulManage(schdulId){

// 	gOpener.schdulId.value = schdulId;
// 	gOpener.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do' />";
// 	gOpener.submit();
// }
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
// window.open("<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageRegist.do?schdulBgnde=' />"+Date, self , "scrollbars=yes,menubar=no,left=200,top=200,width=450,height=610 resizable=no,toolbar=no,location=no,status=no");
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
// 	window.open("<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDetail.do?schdulId=' />"+schdulId, self , "scrollbars=yes,menubar=no,left=200,top=200,width=450,height=610 resizable=no,toolbar=no,location=no,status=no");
}
function showModalDialogCallback() {
    setTimeout(function() {
       window.location.reload(true);
    }, 300);
}
//개인 부서 전체 일정 선택
function fnEgovIndvdlSchdul(){
	document.deptSchdulManageVO.submit();
}
/* ********************************************************
 * event 조회 처리 
 ******************************************************** */
function fncSearchEnter(){
	if(event.keyCode != 13) {
		return false;
	}
   	document.deptSchdulManageVO.submit();
}
//검색 기능
function fnSearch(){
	document.deptSchdulManageVO.submit();
}
// var ifr= parent.document.all? parent.document.all.SchdulView : parent.document.getElementById("SchdulView") ;

// function do_resize() {
// 	resizeFrame(1);
// }

//가로길이는 유동적인 경우가 드물기 때문에 주석처리!
// function resizeFrame(re) {

// 	if(ifr){

// 		var innerHeight = document.body.scrollHeight + (document.body.offsetHeight - document.body.clientHeight);

// 		if(ifr.style.height != innerHeight) //주석제거시 다음 구문으로 교체 -> if (ifr.style.height != innerHeight || ifr.style.width != innerWidth)
// 		{ifr.style.height = innerHeight;}

// 	}
// }
/* ********************************************************
* select로 선택해서 달력 조회
******************************************************** */
function onClickSearch() {
	var iNowYear = $("select[name=selectYear]").val();
	var iNowMonth = $("select[name=selectMonth]").val();
	if (iNowMonth == "") {
		iNowMonth = <%=month%>;
	}
	var iNowDay = $("select[name=selectDay]").val();
	if (iNowDay == "") {
		iNowDay = 1;
	}
	document.deptSchdulManageVO.action = "<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=" + iNowYear + "&month=" + iNowMonth + "&day=" + iNowDay;
	document.deptSchdulManageVO.submit();
}
</script>

<!-- 컨텐츠영역 -->
<form name="deptSchdulManageVO" id="deptSchdulManageVO" action="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear }'/>&month=<c:out value='${iNowMonth }'/>&day=<c:out value='${iNowDay }'/>" method="post">
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>일별일정</h2>
			<div class="rbtn"></div>
		</div>
		<div class="topbtngroup">
			<div class="fl">
<!-- 				<select name="schdulSe" class="selectText width120"> -->
<!-- 					<option value=''>일정구분</option> -->
<%-- 					<c:forEach var="schdulSeInfo" items="${schdulSe}" varStatus="status"> --%>
<%-- 						<option value='${schdulSeInfo.code}' <c:if test="${schdulSeInfo.code == schdulSe1}">selected="selected"</c:if> >${schdulSeInfo.codeNm}</option> --%>
<%-- 					</c:forEach> --%>
<!-- 				</select> -->
				<select name="searchCondition" class="selectText fl width150">
					<option value=''>검색범위선택</1option>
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
				pageContext.setAttribute("today", today);
			%>
				<button class="btn" type="button" onclick="fnEgovSchdulRegist(<c:out value='${today }'/>);">등록</button>
			</div>
		</div>
	
		<div class="subcontents">
			<ul class="tabmenu">
				<li><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageMonthList.do' />">월간일정</a></li>
				<li><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageWeekList.do' />">주간일정</a></li>
				<li class="actived"><a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />">일별일정</a></li>
			</ul>
<!-- 			<div class="fr" style="margin-right:20px;"><button class="btn">오늘</button></div> -->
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
			
			<!-- 메인 달력 -->
			<div class="s_calendar">
				<div class="calender_herder">
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear-1}'/>&amp;month=<c:out value='${iNowMonth}'/>&amp;day=<c:out value='${iNowDay}'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전날"></a>
					<a href="#"><strong><c:out value='${iNowYear}'/>년</strong></a>
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear+1 }'/>&amp;month=<c:out value='${iNowMonth }'/>&amp;day=<c:out value='${iNowDay}'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음날"></a> 
					&nbsp;&nbsp;&nbsp;&nbsp;
					<%if(iNowMonth > 0 ){ %>
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear }'/>&amp;month=<c:out value='${iNowMonth-1 }'/>&amp;day=<c:out value='${iNowDay }'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전날"></a>
					<%}%>
					<a href="#"><strong><c:out value='${iNowMonth+1 }'/>월</strong></a>
					<%if(iNowMonth < 11 ){ %>
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear }'/>&amp;month=<c:out value='${iNowMonth+1 }'/>&amp;day=<c:out value='${iNowDay }'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음날"></a> 
					<%}%>
					&nbsp;&nbsp;&nbsp;&nbsp;
					<%if(iNowDay > 1 ){ %>
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear }'/>&amp;month=<c:out value='${iNowMonth }'/>&amp;day=<c:out value='${iNowDay-1 }'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_lbtn.png'/>" alt="이전날"></a>
					<%}%>
					<a href="#"><strong><c:out value='${iNowDay }'/>일</strong></a>
					<%if(iNowDay < iEndDay ){ %>
					<a href="<c:url value='/cop/smt/sim/EgovIndvdlSchdulManageDailyList.do' />?year=<c:out value='${iNowYear }'/>&amp;month=<c:out value='${iNowMonth }'/>&amp;day=<c:out value='${iNowDay+1 }'/>"><img src="<c:url value='/images/pohangTp/main/calender_s_rbtn.png'/>" alt="다음날"></a> 
					<%}%>
					<a href="#" class="fr">
						<select name="selectYear" class="selectText width120" onchange="onClickSearch()">
							<option value="<%=iNowYear - 5%>"><%=iNowYear - 5%>년</option>
							<option value="<%=iNowYear - 4%>"><%=iNowYear - 4%>년</option>
							<option value="<%=iNowYear - 3%>"><%=iNowYear - 3%>년</option>
							<option value="<%=iNowYear - 2%>"><%=iNowYear - 2%>년</option>
							<option value="<%=iNowYear - 1%>"><%=iNowYear - 1%>년</option>
							<option value="<%=iNowYear%>" selected><%=iNowYear%>년</option>
							<option value="<%=iNowYear + 1%>"><%=iNowYear + 1%>년</option>
							<option value="<%=iNowYear + 2%>"><%=iNowYear + 2%>년</option>
						</select>
						<select name="selectMonth" class="selectText width120" onchange="onClickSearch()">
							<option value='<%=iNowMonth%>'><%=iNowMonth+1%>월</option>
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
						<select name="selectDay" class="selectText width120" onchange="onClickSearch()">
							<option value=''><%=iNowDay%>일</option>
							<c:forEach items="${dayArr}" var="day">
								<option value='${day}'>${day}일</option>
							</c:forEach>
						</select>
						<strong>&nbsp;</strong>
					</a>
				</div>
		
				<!-- p_schedule 개인스케줄, s_schedule 공유스케줄 -->
				<div class="calenderdayWrap">
					<table class="calender_d">
						<colgroup>
							<col class="width200">
							<col class="widthauto">
						</colgroup>
						<tbody>
						<%
						List listResult = (List) request.getAttribute("resultList");
						EgovMap egovMap = new EgovMap();
						if (listResult != null) {
							for (int i = 0, n = listResult.size(); i < n; i++) {
								egovMap = (EgovMap) listResult.get(i);
								pageContext.setAttribute("egovMap", egovMap);%>
								<tr>
									<td>
									<%
									int bgnHH = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(8, 10));
									pageContext.setAttribute("bgnHH", bgnHH);
									int bgnMM = Integer.parseInt(((String)egovMap.get("schdulBgnde")).substring(10, 12));
									pageContext.setAttribute("bgnMM", bgnMM);
									int endHH = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(8, 10));
									pageContext.setAttribute("endHH", endHH);
									int endMM = Integer.parseInt(((String)egovMap.get("schdulEndde")).substring(10, 12));
									pageContext.setAttribute("endMM", endMM);
									String sLocation = (String)egovMap.get("schdulPlace");
									pageContext.setAttribute("sLocation", sLocation);
									String schdulKindCode = (String)egovMap.get("schdulKindCode");
									String schdulSe = (String)egovMap.get("schdulSe");
									if (schdulKindCode.equals("2")) {
										out.print("<span class='p_schedule'></span>");
									} else if (schdulKindCode.equals("1")) {
										out.print("<span class='s_schedule'></span>");
									} else if (schdulKindCode.equals("3")) {
										out.print("<span class='a_schedule'></span>");
									} else if (schdulKindCode.equals("4")) {
										out.print("<span class='w_schedule'></span>");
									} else if (schdulKindCode.equals("9")) {
										out.print("<img src='"+request.getContextPath()+"/images/egovframework/com/cop/smt/sim/birth01.png' alt='생일'/>");
									}
									out.print(" (");
									out.print( ((String)egovMap.get("schdulBgnde")).substring(8,10) +"시");
									out.print( ((String)egovMap.get("schdulBgnde")).substring(10,12) +"분~");
									out.print( ((String)egovMap.get("schdulEndde")).substring(8,10) +"시");
									out.print( ((String)egovMap.get("schdulEndde")).substring(10,12) +"분 ");
									out.print(")");
									%>
									</td>
									<td>
									<%if(schdulKindCode.equals("1")||schdulKindCode.equals("2")||schdulKindCode.equals("3")||schdulKindCode.equals("4")) { %>
									<abbr title="제목 : <c:out value='${egovMap.schdulNm} '/><%if(bgnHH+bgnMM+endHH+endMM != 0){out.println(); %>시간: <c:out value='${bgnHH }'/>시<c:out value='${bgnMM }'/>분 - <c:out value='${endHH }'/>시<c:out value='${endMM }'/>분 <%}%> <%if(!sLocation.equals("")){out.println(); %>장소 : <c:out value='${sLocation }'/><%}%>"><a href="javascript:fnEgovSchdulDetail('<c:out value='${egovMap.schdulId }'/>')">
									<%}if(schdulKindCode.equals("9")){%>
									<abbr title="생일">
									[<c:out value='${egovMap.userNm }'/>]
									</abbr>
									<%}if(schdulKindCode.equals("1")||schdulKindCode.equals("2")||schdulKindCode.equals("3")) { 
										if( schdulSe.equals("R") || schdulSe.equals("Q") ){%>
											<c:out value='${egovMap.schdulNm }'/>
										<%}
										else{%>
											[<c:out value='${egovMap.userNm }'/>] <c:out value='${egovMap.codeNm }'/>
										<%}%>
									</a></abbr>
									<%
									}else if(schdulKindCode.equals("4")){
									%>
									[원장님 일정]
									</a></abbr>
									<%}%>
									</td>
								</tr>
							<%}
						}
						%>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	
		<%-- <div class="bottombtngroup">
			<div class="fr">
				<button class="btn" type="button" onclick="fnEgovSchdulRegist(<c:out value='${today }'/>);">등록</button>
			</div>
		</div>  --%>
	</div>
	<!-- //공개된 일정 -->
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />