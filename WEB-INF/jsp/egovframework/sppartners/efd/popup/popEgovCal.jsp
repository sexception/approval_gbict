<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<base target="_self"/>
<title>선택</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/font-awesome.min.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/sp_css/edocument.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js'/>"></script>

<link type="text/css" rel="stylesheet" href="<c:url value='/css/egovframework/com/sym/cal/cal.css' />" />
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>
<script type="text/javaScript">

	/* ********************************************************
	 * 연월변경
	 ******************************************************** */
	function fnChangeCalendar(year, month){
		var varForm			=  document.getElementsByName("Form")[0];
		varForm.action      = "<c:url value='/popup/popCallEogvCal.do'/>";
		varForm.year.value  = year;
		varForm.month.value = month;
		varForm.submit();
	}
	
	/* ********************************************************
	 * 결과연월일 반환
	 ******************************************************** */
	function fnReturnDay(day){
		var retVal   = new Object();
		var sYear    = "0000"+document.Form.year.value;
		var sMonth   = "00"+document.Form.month.value;
		var sDay     = "00"+day;
		retVal.year  = sYear.substr(sYear.length-4,4);
		retVal.month = sMonth.substr(sMonth.length-2,2);
		retVal.day   = sDay.substr(sDay.length-2,2);
		retVal.sDate = retVal.year + retVal.month + retVal.day;
		retVal.vDate = retVal.year + "." + retVal.month + "." + retVal.day;
		
		var parent = window.dialogArguments;
		var array = new Array();
		var item = new Object();
		item.dbValue = retVal.sDate;		// 코드ID값 : DB저장용
		item.hwpValue = retVal.vDate;		// 코드명값 : 한글 표시용
		array.push(item);
		
		var json = JSON.stringify(array);	// Object 객체 Json으로 변환
		parent.showModalDialogCallback(json);
		self.close();
	}
</script>
</head>
<body>
<form name="Form" action ="<c:url value='/popup/popCallEogvCal.do'/>" method="post">
<input type="hidden" name="year" value="${resultList[0].year}" />
<input type="hidden" name="month" value="${resultList[0].month}" />
<input type="hidden" name="day" />
	<table cellpadding="1" class="table-line">
	 <thead>
	  <tr>
	    <th class="title" width="36" nowrap colspan=1>
	    	<a href="javascript:fnChangeCalendar(${resultList[0].year-1},${resultList[0].month});"  style="selector-dummy:expression(this.hideFocus=false);cursor:pointer;cursor:hand;"><img src="<c:url value='/images/egovframework/com/sym/cal/icon_pre_year.gif' />" alt="이전년도"></a>
	    </th>
	    <th class="title" width="36" nowrap colspan=1>
	    	<a href="javascript:fnChangeCalendar(${resultList[0].year},${resultList[0].month-1});"  style="selector-dummy:expression(this.hideFocus=false);cursor:pointer;cursor:hand;"><img src="<c:url value='/images/egovframework/com/sym/cal/icon_pre_month.gif' />" alt="이전달"></a>
	    </th>
	    <th class="title" width="108" nowrap colspan=3>${resultList[0].year}년${resultList[0].month}월</th>
	    <th class="title" width="36" nowrap colspan=1>
	    	<a href="javascript:fnChangeCalendar(${resultList[0].year},${resultList[0].month+1});"  style="selector-dummy:expression(this.hideFocus=false);cursor:pointer;cursor:hand;"><img src="<c:url value='/images/egovframework/com/sym/cal/icon_aft_month.gif' />" alt="다음달"></a>
	    </th>
	    <th class="title" width="36" nowrap colspan=1>
	    	<a href="javascript:fnChangeCalendar(${resultList[0].year+1},${resultList[0].month});"  style="selector-dummy:expression(this.hideFocus=false);cursor:pointer;cursor:hand;"><img src="<c:url value='/images/egovframework/com/sym/cal/icon_aft_year.gif' />" alt="다음년도"></a>
	  </tr>
	  <tr>
	    <th class="title" width="36" nowrap>일</th>
	    <th class="title" width="36" nowrap>월</th>
	    <th class="title" width="36" nowrap>화</th>
	    <th class="title" width="36" nowrap>수</th>
	    <th class="title" width="36" nowrap>목</th>
	    <th class="title" width="36" nowrap>금</th>
	    <th class="title" width="36" nowrap>토</th>
	  </tr>
	 </thead>
	 <tbody>
		<tr>
	 		<c:forEach var="result" items="${resultList}" varStatus="status">
				<c:choose>
				<c:when test='${result.day == ""}'>
			 		<c:choose>
			 		<c:when test='${result.weeks != 6}'>
						<td></td>
					</c:when>
					</c:choose>
				</c:when>
				<c:otherwise>
			 		<c:choose>
			 		<c:when test='${result.restAt == "Y" }'>
					    <td class="lt_text3" nowrap STYLE="color:red;cursor:pointer;cursor:hand" onClick="javascript:fnReturnDay(${result.day});">
					    	${result.day}
					    </td>
					</c:when>
					<c:otherwise>
					    <td class="lt_text3" nowrap STYLE="color:black;cursor:pointer;cursor:hand" onClick="javascript:fnReturnDay(${result.day});">
					    	${result.day}
					    </td>
					</c:otherwise>
					</c:choose>
			 		<c:choose>
			 		<c:when test='${result.week == 7}'>
					    <c:out value="</tr>" escapeXml="false"/>
					    <c:out value="<tr>" escapeXml="false"/>
					</c:when>
					</c:choose>
				</c:otherwise>
				</c:choose>
			</c:forEach>
		</tr>
	 </tbody>
	</table>
</form>
</body>
</html>
