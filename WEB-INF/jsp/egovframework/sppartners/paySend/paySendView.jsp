<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.util.Date"  %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>


<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<script type="text/javascript" src="<c:url value='/js/egovframework/com/sym/cal/EgovCalPopup.js' />"></script>
<script type="text/javascript" src="<c:url value='/js/jstree/jstree.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript" src="<c:url value="/validator.do"/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialog.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/showModalDialogCallee.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/cmm/showModalDialogCallee.js'/>" ></script>

<script type="text/javascript">
	function fncAllCheck(obj) {
		if(jQuery(obj).prop("checked")) {
			jQuery("input[type='checkbox']").prop("checked", true);
		} else {
			jQuery("input[type='checkbox']").prop("checked", false);
		}
	}
	
	function fncSendMail() {
		var param = "";
		
		jQuery("input[name='payInfoDetail.payInfoDetailNo']:checked").each(function(i) {
			if (i == 0) {
				param = jQuery(this).val();
			} else {
				param = param + "," + jQuery(this).val();
			}
		});
		
		$.post("/sppartners/paySend/SendMail.do", {checkValue : param}, function(data) {
			console.log('return string : ' + data);
			if (data == false) {
				alert("메일 전송에 실패했습니다. 관리자에게 문의바랍니다.");
			} else {
				alert("메일 전송을 완료했습니다");
			}
		});
	}
	
	$.fn.serializeObject = function () {
	    "use strict";
	    var result = {};
	    var extend = function (i, element) {
	        var node = result[element.name];
	        if ('undefined' !== typeof node && node !== null) {
	           if ($.isArray(node)) {
	               node.push(element.value);
	           } else {
	               result[element.name] = [node, element.value];
	           }
	        } else {
	            result[element.name] = element.value;
	        }
	    };
	 
	    $.each(this.serializeArray(), extend);
	    return result;
	};
</script>

<base target="_self">
<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>급여목록 전송관리</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fr">
			<button type="button" class="btn_search width80 bgcolor13 save" onclick="fncSendMail();">메일발송</button>
		</div>
	</div>
	<div class="subcontents" style="overflow-x:scroll;">
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>급여정보 상세보기
		</h3>
		<form name="fm" action="" method="post">
			<div style="width:100%;white-space:nowrap;">		
				<table class="table_write">
					<colgroup>
						<col>
						<col width="50px;">
						<col width="100px;">
						<col width="80px;">
						<col width="150px;">
						<col width="80px;">
						<col width="200px;">
						<col width="50px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
						<col width="100px;">
					</colgroup>
					<tbody>
						<tr>
							<th><input type="checkbox" onclick="fncAllCheck(this);"></th>
							<th>성명</th>
							<th>팀명</th>
							<th>사원번호</th>
							<th>급여계좌번호</th>
							<th>직급</th>
							<th>기본급</th>
							<th>주휴수당</th>
							<th>연장근로수당</th>
							<th>연차수당</th>
							<th>상여금</th>
							<th>식대</th>
							<th>기타수당</th>
							<th>지급합계</th>
							<th>갑근세</th>
							<th>주민세</th>
							<th>국민연금</th>
							<th>건강보험</th>
							<th>장기요양</th>
							<th>고용보험</th>
							<th>갑근환급</th>
							<th>주민환급</th>
							<th>기타공제</th>
							<th>공제합계</th>
							<th>지급금액</th>
						</tr>
						<c:choose>
							<c:when test="${list.size() ne 0 }">
								<c:forEach var="list" items="${list }" varStatus="status">
									<tr>
										<td style="text-align: center;"><input type="checkbox" name="payInfoDetail.payInfoDetailNo" value="${list.payInfoDetailNo }"></td>
										<td style="text-align: center;">${list.emplyInfo.name }</td>
										<td style="text-align: center;">${list.teamNm }</td>
										<td style="text-align: center;">${list.emplyInfo.emplyId }</td>
										<td style="text-align: center;">${list.emplyInfo.account }</td>
										<td style="text-align: center;">${list.position }</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.basePay }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.holidayPay }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.extendedPay }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.annualAllowance }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.bonus }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.dispatchPay }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.otherAllowance }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.total }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.incomeTax }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.residenceTax }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.nationalPension }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.healthInsurance }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.longRecuperation }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.unemploymentInsurance }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.incomeRefund }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.residentRefund }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.otherDeductions }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.deductionTotal }" pattern="#,###" />
										</td>
										<td style="text-align: center;">
											<fmt:formatNumber value="${list.allowanceTotal }" pattern="#,###" />
										</td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td colspan="31">데이터가 없습니다.</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
			</div>
		</form>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />