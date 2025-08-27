<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu04" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>회의관리</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
	
	<div class="fl">
		<form name="listForm" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>" method="post"  onsubmit="return false;">
			<input type="hidden" name="mtgPlaceId">
			<input type="hidden" name="resveId">
			<input type="hidden" name="pageIndex">
			<input type="hidden" name="cmd">
			<input type="hidden" name="searchCondition" value="1">
			<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
			<input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe    }'/>" />
			<input name="resveDeView" type="text" class="inputText fl width200 datepic" value="${mtgPlaceManageVO.resveDeView}" readOnly onclick="$('.datepic').datepicker('show');" title="회의일자">
			<a href="#"><i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i></a>
			<button type="button" class="btn_search width50 bgcolor13" onclick="fncSelectMtgPlaceResveManageList('1'); return false;">조회</button>&nbsp;※회의일자 변경시 조회 버튼 클릭하셔야 예약 리스트가 조회됩니다.
			</form>
		</div>
	</div>
	

	<div class="subcontents">
		<!--  
		<form name="listForm" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>" method="post"  onsubmit="return false;">
		<input type="hidden" name="mtgPlaceId">
		<input type="hidden" name="resveId">
		<input type="hidden" name="pageIndex">
		<input type="hidden" name="cmd">
		<input type="hidden" name="searchCondition" value="1">
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>회의일자</th>
					<td>
						<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
						<input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe    }'/>" />
						<input name="resveDeView" type="text" class="inputText width200 datepic" value="${mtgPlaceManageVO.resveDeView}" readOnly onclick="$('.datepic').datepicker('show');" title="회의일자">
						<a href="#">
							<i class="fa fa-calendar-o" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i>
						</a> ※회의일자 변경시 조회 버튼 클릭하셔야 예약 리스트가 조회됩니다.
						<button type="button" class="btn" onclick="fncSelectMtgPlaceResveManageList('1'); return false;">조회</button>	
					</td>
				</tr>
			</tbody>
		</table>
		</form>
-->
		<div class="space10"></div>
			<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>회의실 예약 현황</h3>
			<table class="tablewriteline tablechoice">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
				<col class="widthauto">
			</colgroup>
			<thead>
				<tr>
					<th>회의실</th>
					<th colspan="2">08</th>
					<th colspan="2">09</th>
					<th colspan="2">10</th>
					<th colspan="2">11</th>
					<th colspan="2">12</th>
					<th colspan="2">13</th>
					<th colspan="2">14</th>
					<th colspan="2">15</th>
					<th colspan="2">16</th>
					<th colspan="2">17</th>
					<th colspan="2">18</th>
					<th colspan="2">19</th>
					<th colspan="2">20</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="mtgPlaceResveManage" items="${mtgPlaceManageList}" varStatus="status">
				<tr>
					<td><c:out value='${mtgPlaceResveManage.mtgPlaceNm}'/></td>
					
    <c:if test="${mtgPlaceResveManage.resveTemp0800!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0800,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0800,20,fn:length(mtgPlaceResveManage.resveTemp0800))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0800=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="0800">
            <input type="hidden" name="resveEndTm"   value="0800">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0830!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0830,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0830,20,fn:length(mtgPlaceResveManage.resveTemp0830))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0830=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="0830">
            <input type="hidden" name="resveEndTm"   value="0830">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0900!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0900,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0900,20,fn:length(mtgPlaceResveManage.resveTemp0900))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0900=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="0900">
            <input type="hidden" name="resveEndTm"   value="0900">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0930!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0930,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp0930,20,fn:length(mtgPlaceResveManage.resveTemp0930))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp0930=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="0930">
            <input type="hidden" name="resveEndTm"   value="0930">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1000!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1000,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1000,20,fn:length(mtgPlaceResveManage.resveTemp1000))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1000=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1000">
            <input type="hidden" name="resveEndTm"   value="1000">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1030!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1030,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1030,20,fn:length(mtgPlaceResveManage.resveTemp1030))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1030=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1030">
            <input type="hidden" name="resveEndTm"   value="1030">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1100!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1100,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1100,20,fn:length(mtgPlaceResveManage.resveTemp1100))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1100=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1100">
            <input type="hidden" name="resveEndTm"   value="1100">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1130!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1130,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1130,20,fn:length(mtgPlaceResveManage.resveTemp1130))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1130=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1130">
            <input type="hidden" name="resveEndTm"   value="1130">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1200!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1200,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1200,20,fn:length(mtgPlaceResveManage.resveTemp1200))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1200=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1200">
            <input type="hidden" name="resveEndTm"   value="1200">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1230!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1230,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1230,20,fn:length(mtgPlaceResveManage.resveTemp1230))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1230=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1230">
            <input type="hidden" name="resveEndTm"   value="1230">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1300!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1300,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1300,20,fn:length(mtgPlaceResveManage.resveTemp1300))}'/>">
            <a href="#" ></a>
            </Acronym></span>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1300=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1300">
            <input type="hidden" name="resveEndTm"   value="1300">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1330!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1330,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1330,20,fn:length(mtgPlaceResveManage.resveTemp1330))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1330=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1330">
            <input type="hidden" name="resveEndTm"   value="1330">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1400!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1400,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1400,20,fn:length(mtgPlaceResveManage.resveTemp1400))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1400=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1400">
            <input type="hidden" name="resveEndTm"   value="1400">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1430!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1430,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1430,20,fn:length(mtgPlaceResveManage.resveTemp1430))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1430=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1430">
            <input type="hidden" name="resveEndTm"   value="1430">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1500!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1500,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1500,20,fn:length(mtgPlaceResveManage.resveTemp1500))}'/>">
            <a href="#" ></a>
            </Acronym></span>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1500=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1500">
            <input type="hidden" name="resveEndTm"   value="1500">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1530!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1530,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1530,20,fn:length(mtgPlaceResveManage.resveTemp1530))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1530=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1530">
            <input type="hidden" name="resveEndTm"   value="1530">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1600!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1600,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1600,20,fn:length(mtgPlaceResveManage.resveTemp1600))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1600=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1600">
            <input type="hidden" name="resveEndTm"   value="1600">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1630!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1630,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1630,20,fn:length(mtgPlaceResveManage.resveTemp1630))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1630=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1630">
            <input type="hidden" name="resveEndTm"   value="1630">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1700!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1700,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1700,20,fn:length(mtgPlaceResveManage.resveTemp1700))}'/>">
            <a href="#" ></a>
            </Acronym></span>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1700=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1700">
            <input type="hidden" name="resveEndTm"   value="1700">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1730!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1730,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1730,20,fn:length(mtgPlaceResveManage.resveTemp1730))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1730=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1730">
            <input type="hidden" name="resveEndTm"   value="1730">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1800!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1800,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1800,20,fn:length(mtgPlaceResveManage.resveTemp1800))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1800=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1800">
            <input type="hidden" name="resveEndTm"   value="1800">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1830!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1830,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1830,20,fn:length(mtgPlaceResveManage.resveTemp1830))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1830=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1830">
            <input type="hidden" name="resveEndTm"   value="1830">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1900!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1900,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1900,20,fn:length(mtgPlaceResveManage.resveTemp1900))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1900=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1900">
            <input type="hidden" name="resveEndTm"   value="1900">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1930!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1930,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp1930,20,fn:length(mtgPlaceResveManage.resveTemp1930))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp1930=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="1930">
            <input type="hidden" name="resveEndTm"   value="1930">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp2000!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp2000,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp2000,20,fn:length(mtgPlaceResveManage.resveTemp2000))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp2000=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="2000">
            <input type="hidden" name="resveEndTm"   value="2000">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp2030!='0' }">
    <td class="reservation">
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageDetail.do'/>">
            <input type="hidden" name="resveId"    value="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp2030,0,20) }'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="cmd" value="detail">
            <Acronym Title="<c:out value='${fn:substring(mtgPlaceResveManage.resveTemp2030,20,fn:length(mtgPlaceResveManage.resveTemp2030))}'/>">
            <a href="#" ></a>
            </Acronym>
        </form>
    </td>
    </c:if>
    <c:if test="${mtgPlaceResveManage.resveTemp2030=='0' }">
    <td>
        <form name="item" method="post" action="<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>">
            <input type="hidden" name="mtgPlaceId" value="<c:out value='${mtgPlaceResveManage.mtgPlaceId      }'/>">
            <input type="hidden" name="resveId"    value="">
            <input type="hidden" name="cmd"        value="insert">
            <input type="hidden" name="resveBeginTm" value="2030">
            <input type="hidden" name="resveEndTm"   value="2030">
            <input type="hidden" name="resveDe" value="<c:out value='${mtgPlaceManageVO.resveDe         }'/>">
            <a href="#" ></a>
        </form>
    </td></c:if>

				</tr>
				</c:forEach>
			</tbody>
			</table>
	</div>

  <div class="bottombtngroup">
    <!--<div class="fr">
      <button type="button" class="btn"  onClick="location.href='/bsupport/bsupport02_1_list.php?method=bsupport01_list'">목록</button>
    </div>-->
  </div>
</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />" ></script>
<script type="text/javascript">
/*설명 : 회의실  예약목록 조회 */
function fncSelectMtgPlaceResveManageList(pageNo){
	document.listForm.searchCondition.value = "1";
	document.listForm.pageIndex.value = pageNo;
	document.listForm.resveDe.value = document.listForm.resveDeView.value.replace(/-/gi, '');
	document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceResveManageList.do'/>";
	document.listForm.submit();
}

/*설명 : 회의실 예약 화면 호출 */
function fncInsertMtgPlaceResve() {
	if(document.listForm.pageIndex.value == "") {
		document.listForm.pageIndex.value = 1;
	} 
	document.listForm.action = "<c:url value='/uss/ion/mtg/selectMtgPlaceResveManage.do'/>";
	document.listForm.submit(); 
}

/* 설명: 회의실 예약 상세보기 */
$('form').on('click', 'a', function() {
	$(this).closest('form').submit();
});

//달력 함수
$(function(){
	$(".datepic").datepicker({
// 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
// 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
// 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
// 	  buttonText: "달력", // 버튼 툴팁
	  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
	  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
	  nextText: '다음 달', // next 아이콘의 툴팁.
	  prevText: '이전 달', // prev 아이콘의 툴팁.
	  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
	  yearRange: '-5:+5', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
	  defaultDate: new Date(),
	  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
	  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
	  showButtonPanel: true,
	  closeText: '닫기',
	  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
	  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
	  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
	}); 
});
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />