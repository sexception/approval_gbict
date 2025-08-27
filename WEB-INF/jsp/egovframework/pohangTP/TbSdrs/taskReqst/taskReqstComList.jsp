<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />


<script type="text/javascript">
	function fn_egov_go_insert() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_detail() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>"
		document.subForm.submit();
	}

	function fn_egov_budget() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do?task_reqst_seq=34'/>"
		document.subForm.submit();
	}

	function fn_egov_partcptn() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do?task_reqst_seq=32'/>"
		document.subForm.submit();
	}

	function fn_egov_recs() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/recs/recsList.do?task_reqst_seq=34'/>"
		document.subForm.submit();
	}

	function fn_egov_result() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>"
		document.subForm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 신청 관리</h2>
		<div class="rbtn"></div>
	</div>
	<form name="subForm" method="post"></form>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_egov_go_insert();">등록</button>
		</div>
		<div class="fr">
			<select class="selectText width120">
				<option>선택</option>
				<option>사업연도</option>
				<option>과제명</option>
				<option>총괄책임자명</option>
			</select>
			<input type="text" class="inputText width200" placeholder="검색어 입력">
			<button type="button" class="btn">검색</button>
		</div>
	</div>
	<div class="subcontents top110 calc160">
		<div class="boardinfo">
			<div class="fl">
				총 : <strong>22</strong>건, 쪽번호 : <strong>1</strong> / 5
			</div>
			<div class="fr">
				목록 <a href="#" class="actived">20</a> | <a href="#">40</a> | <a href="#">60</a> | <a href="#">80</a> | <a href="#">100</a>
			</div>
		</div>
		<!-- idx 값에 따라 각각 다른 상태의 과제가 보여진다. 01 : 진행, 02 : 완료, 03: 중단, 00 : 전체-->
		<c:choose>
			<c:when test="${idx eq 01}">
				<table class="tablelist">
					<colgroup>
						<col class="width70">
						<col class="width80">
						<col class="widthauto">
						<col class="width160">
						<col class="width100">
						<col class="width250">
					</colgroup>
					<thead>
						<tr>
							<th>번호</th>
							<th>사업연도</th>
							<th>과제명</th>
							<th>당해연도 사업기간</th>
							<th>총괄책임자명</th>
							<th>관리</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>20</td>
							<td>2016년</td>
							<td class="alignL">
								<a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>">지역특화육성사업</a>
							</td>
							<td>16.06.27 ~ 17.03.15</td>
							<td>홍길동</td>
							<td>
								<button type="button" class="btn" onClick="javascript:fn_egov_budget();">예산정보</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_partcptn();">참여율</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_recs();">자료</button>
								<button type="button" class="btn" onClick="javascript:fn_egov_result();">성과</button>
							</td>
						</tr>
					</tbody>
				</table>
			</c:when>
			<c:when test="${idx eq 02}">
				<table class="tablelist">
					<colgroup>
						<col class="width70">
						<col class="width80">
						<col class="width120">
						<col class="widthauto">
						<col class="width160">
						<col class="width100">
						<col class="width100">
					</colgroup>
					<thead>
						<tr>
							<th>번호</th>
							<th>사업연도</th>
							<th>지원기관</th>
							<th>과제명</th>
							<th>당해연도 사업기간</th>
							<th>총괄책임자명</th>
							<th>등록일</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>17</td>
							<td>2016년</td>
							<td>산업통상자원부</td>
							<td class="alignL">
								<a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>">지역특화육성사업</a>
							</td>
							<td>16.06.27 ~ 17.03.15</td>
							<td>홍길동</td>
							<td>16.05.20</td>
						</tr>
					</tbody>
				</table>
			</c:when>
			<c:when test="${idx eq 03}">
				<table class="tablelist">
					<colgroup>
						<col class="width70">
						<col class="width80">
						<col class="width120">
						<col class="widthauto">
						<col class="width160">
						<col class="width100">
						<col class="width100">
					</colgroup>
					<thead>
						<tr>
							<th>번호</th>
							<th>사업연도</th>
							<th>지원기관</th>
							<th>과제명</th>
							<th>당해연도 사업기간</th>
							<th>총괄책임자명</th>
							<th>등록일</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>16</td>
							<td>2016년</td>
							<td>산업통상자원부</td>
							<td class="alignL">
								<a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstView.do'/>">지역특화육성사업</a>
							</td>
							<td>16.06.27 ~ 17.03.15</td>
							<td>홍길동</td>
							<td>16.05.20</td>
						</tr>
					</tbody>
				</table>
			</c:when>
		</c:choose>
	</div>
	<div class="bottombtngroup">
		<div class="pageNum">
			<ul class="pagination pagination-sm">
				<%-- 			<usi:pagination paginationInfo="${paginationInfo}" type="image" jsFunction="fn_egov_select_noticeList" /> --%>
			</ul>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
