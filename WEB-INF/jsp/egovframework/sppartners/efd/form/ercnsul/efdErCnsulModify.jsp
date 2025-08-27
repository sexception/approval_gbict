<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
			<div style="height:calc(100%); padding:10px;overflow-y:auto;">
				<div class="space10"></div>
				<h3 class="subtitle2 fl">
					<i class="fa fa-th-large" aria-hidden="true"></i>검사조서
				</h3>
				<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
				<table class="table_write">
					<colgroup>
						<col class="width150">
						<col class="widthauto">
					</colgroup>
					<tbody>
						<tr>
							<th>계약명</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erSj" value="${erCnsul.erSj }" class="inputText width100p" maxlength="1000">
							</td>
						</tr>
						<tr>
							<th>계약자</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erNm" value="${erCnsul.erNm }" class="inputText width100p" maxlength="1000">
							</td>
						</tr>
						<tr>
							<th>계약년월일</th>
							<td class="alignL">
								<input type="text" name="erCnsul.contractDate" value="${erCnsul.contractDate }" class="inputText width200" maxlength="50">
							</td>
						</tr>
						<tr>
							<th>계약금액</th>
							<td class="alignL">
								금&nbsp;<input type="text" name="erCnsul.erMoney1" value="${erCnsul.erMoney1 }" class="inputText width200" maxlength="50" >&nbsp;원정(<input type="text" name="erCnsul.erMoney2" value="${erCnsul.erMoney2 }" class="inputText width250" maxlength="100">)
							</td>
						</tr>
						<tr>
							<th>계약기간</th>
							<td class="alignL">
								<input type="text" class="inputText width100" name="erCnsul.erSDate" value="${erCnsul.erSDate }" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a> ~
								<input type="text" class="inputText width100" name="erCnsul.erEDate" value="${erCnsul.erEDate }" readonly>
								<a href="#" onclick="fncCalendarMulti(this, document.cnsulVO);"><i class="fa fa-calendar"></i></a>
							</td>
						</tr>
						<tr>
							<th>완료년월일</th>
							<td class="alignL">
								<input type="text" name="erCnsul.completeDate" value="${erCnsul.completeDate }" class="inputText width200" maxlength="50">
							</td>
						</tr>
						<tr>
							<th>기타사항</th>
							<td class="alignL">
								<textarea name="erCnsul.etc" maxlength="4000" class="textArea width100p height200">${erCnsul.etc }</textarea>
							</td>
						</tr>
						<tr>
							<th>수행률</th>
							<td class="alignL">
								<input type="text" name="erCnsul.erRate" value="${erCnsul.erRate }" class="inputText width100" maxlength="50">%
							</td>
						</tr>
						<tr>
							<th>작성년월일</th>
							<td class="alignL">
								<select name="erCnsul.year" class="selectText width100">
									<jsp:useBean id="today" class="java.util.Date" />
									<fmt:formatDate value="${today}" pattern="yyyy" var="start"/>
									<option value="<c:out value="${start + 1}" />" <c:if test="${erCnsul.year eq start + 1 }">selected</c:if>><c:out value="${start + 1}" /></option>
									<option value="<c:out value="${start}" />" <c:if test="${erCnsul.year eq start }">selected</c:if>><c:out value="${start}" /></option>
									<option value="<c:out value="${start - 1}" />" <c:if test="${erCnsul.year eq start - 1 }">selected</c:if>><c:out value="${start - 1}" /></option> 
								</select>년
								<select name="erCnsul.month" class="selectText width100">
									<c:forEach var="mm" begin="1" end="12">
										<c:set var="cMM" value='${mm < 10 ? "0".concat(mm) : mm }'/>
										<option <c:if test="${erCnsul.month eq cMM }">selected</c:if>>${cMM }</option>
									</c:forEach>
								</select>월
								<select name="erCnsul.day" class="selectText width100">
									<c:forEach var="dd" begin="1" end="31">
										<c:set var="cDD" value='${dd < 10 ? "0".concat(dd) : dd }'/>
										<option <c:if test="${erCnsul.day eq cDD }">selected</c:if>>${cDD }</option>
									</c:forEach>
								</select>일
							</td>
						</tr>
					</tbody>
				</table>
			</div>
<!-- //컨텐츠영역 -->

<script type="text/javascript">

function fncViewKorean(obj) {
	if(obj.value == '') 
		obj.value = '0';
	else {
		var result = viewKorean(uncomma(obj.value).toString());
		jQuery('input[name="erCnsul.erMoney2"]').val(result);
	}
}

function fncFormSave() {
	var sjName = "";
	
	var erSj = jQuery('input[name="erCnsul.erSj"]').val();
	var erNm = jQuery('input[name="erCnsul.erNm"]').val();
	var contractDate = jQuery('input[name="erCnsul.contractDate"]').val();
	var erMoney1 = jQuery('input[name="erCnsul.erMoney1"]').val();
	var erMoney2 = jQuery('input[name="erCnsul.erMoney2"]').val();
	var erSDate = jQuery('input[name="erCnsul.erSDate"]').val();
	var erEDate = jQuery('input[name="erCnsul.erEDate"]').val();
	var completeDate = jQuery('input[name="erCnsul.completeDate"]').val();
	var etc = jQuery('textarea[name="erCnsul.etc"]').text();
	var erRate = jQuery('input[name="erCnsul.erRate"]').val();
	var year = jQuery('select[name="erCnsul.year"]').val();
	var month = jQuery('select[name="erCnsul.month"]').val();
	var day = jQuery('select[name="erCnsul.day"]').val();
	
	// 품의서 제목 생성
	sjName = erSj;
	
	if( sjName != '' ) {
		vHwpCtrl.PutFieldText('계약명', erSj);
		vHwpCtrl.PutFieldText('계약자', erNm);
		vHwpCtrl.PutFieldText('계약일자', contractDate);
		vHwpCtrl.PutFieldText('계약금액1', erMoney1);
		vHwpCtrl.PutFieldText('계약금액2', erMoney2);
		vHwpCtrl.PutFieldText('계약기간', erSDate + " ~ " + erEDate);
		vHwpCtrl.PutFieldText('완료일자', completeDate);
		vHwpCtrl.PutFieldText('기타사항', etc.replace(/\n/g, '\r\n'));
		vHwpCtrl.PutFieldText('수행률', erRate);
		vHwpCtrl.PutFieldText('년도', year);
		vHwpCtrl.PutFieldText('월', month);
		vHwpCtrl.PutFieldText('일', day);
		
		jQuery('form[name="cnsulVO"]').find('input[name="cnsulSj"]').val(sjName);
		return true;
	} else {
		alert('계약명을 입력 해 주세요.');
		return false;
	}
}

</script>
