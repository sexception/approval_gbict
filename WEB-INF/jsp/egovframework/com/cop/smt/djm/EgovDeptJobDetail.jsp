<%
/**
 * @Class Name : EgovDeptJobDetail.jsp
 * @Description : 부서업무 상세보기
 * @Modification Information
 * @
 * @  수정일      수정자            수정내용
 * @ -------        --------    ---------------------------
 * @ 2010.07.12   장철호          최초 생성
 *
 *  @author 공통컴포넌트개발팀 장철호
 *  @since 2010.07.12
 *  @version 1.0
 *  @see
 *
 */
%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator" %>
<% pageContext.setAttribute("crlf", "\r\n"); %>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<c:if test="${deptJobVO.searchDeptId eq '1'}">
			<h2>요청업무</h2>
		</c:if>
		<c:if test="${deptJobVO.searchDeptId eq '2' or deptJobVO.searchDeptId eq '3'}">
			<h2>담당업무</h2>
		</c:if>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<c:if test="${deptJobVO.searchDeptId eq '1'}">
				<button type="button" class="btn delete">삭제</button>
				<button type="button" class="btn update">수정</button>
			</c:if>
			<c:if test="${deptJobVO.searchDeptId eq '2' or deptJobVO.searchDeptId eq '3'}">
				
				<c:if test="${empty deptJobBkmK}">
				<button type="button" class="btn bkmkSave">즐겨찾기</button>
				</c:if>
				<c:if test="${not empty deptJobBkmK}">
				<button type="button" class="btn bkmkCancel">즐겨찾기 해제</button>
				</c:if>
				
			</c:if>
		</div>
	</div>

	<div class="subcontents top110 calc160">
		<form:form commandName="deptJobVO" name="deptJobVO" method="post" action="<c:url value='/cop/smt/djm/modifyDeptJob.do'/>" >
		<form:hidden path="deptJobId" />
		<!-- 검색조건 유지 -->
		<input type="hidden" name="searchWrd" value="<c:out value='${deptJobVO.searchWrd}'/>" />
		<input type="hidden" name="searchCnd" value="<c:out value='${deptJobVO.searchCnd}'/>" />
		<input type="hidden" name="pageIndex" value="<c:out value='${deptJobVO.pageIndex}'/>" />
		<input type="hidden" name="searchDeptId" value="<c:out value='${deptJobVO.searchDeptId}'/>" />
		<input type="hidden" name="searchDeptJobBxId" value="<c:out value='${deptJobVO.searchDeptJobBxId}'/>" />
		<!-- 검색조건 유지 -->

		<div class="space40"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>문서정보</h3>
		<table class="tableview">
			<colgroup>
				<col class="width150">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr>
					<th>업무명</th>
					<td>${deptJob.deptJobNm}</td>
				</tr>
				<tr>
					<th>업무요청자</th>
					<td>${deptJob.deptJobRqesterNm}</td>
				</tr>
				<tr>
					<th>상태</th>
					<td>
						<c:if test="${empty deptJobChargerList}">
						진행중
						</c:if>
						<c:if test="${not empty deptJobChargerList}">
						요청완료
						</c:if>
					</td>
				</tr>
				<tr>
					<th>요청일</th>
					<td>
						<fmt:parseDate var="dateString" value="${deptJob.frstRegisterPnttm}" pattern="yyyy-MM-dd HH:mm:ss.0"/>
						<fmt:formatDate value="${dateString }" pattern="yy.MM.dd HH:mm"/>
					</td>
				</tr>
				<tr>
					<th>업무내용</th>
					<td>${fn:replace(deptJob.deptJobCn , crlf , '<br>')}</td>
				</tr>
				<tr>
					<th>업무담당자</th>
					<td>
						<c:forEach var="charger" items="${deptJobChargerList}" varStatus="status">
							<c:if test="${not status.last}">
								<a href="#">${charger.chargerNm} (${charger.orgnztNm}) &nbsp;,&nbsp;</a>
							</c:if>
							<c:if test="${status.last}">
								<a href="#">${charger.chargerNm} (${charger.orgnztNm})</a>
							</c:if>
							
						</c:forEach>
					</td>
				</tr>
				<tr>
					<th>긴급여부</th>
					<td>
						<c:if test="${deptJob.emrgCode eq 1}">
						긴급
						</c:if>
						<c:if test="${deptJob.emrgCode eq 2}">
						보통
						</c:if>
						<c:if test="${deptJob.emrgCode eq 3}">
						낮음
						</c:if>
					</td>
				</tr>
				<tr>
					<th>보안여부</th>
					<td>
						<c:if test="${deptJob.scrtCode eq 1}">
						일반
						</c:if>
						<c:if test="${deptJob.scrtCode eq 2}">
						보안
						</c:if>
					</td>
				</tr>
			</tbody>
		</table>

		<div class="space40"></div>
		<h3 class="subtitle2"> <i class="fa fa-th-large" aria-hidden="true"></i>진행상황</h3>

		<table class="tableview">
				<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<c:forEach var="charger" items="${deptJobChargerList}" varStatus="status">
				<c:if test="${not empty charger.chargerCnfirmPnttm}">
				<tr class="replywrite">
					<th>확인</th>
					<td> ${charger.chargerNm} ${charger.ofcpsNm}이 업무를 확인하였습니다.<br>${fn:substring(charger.chargerCnfirmPnttm, 0, 16)}</td>
				</tr>
				</c:if>
				</c:forEach>
			</tbody>
		</table>
		</form:form>
	</div>

	<%-- <div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn list">목록</button>
		</div>
		<div class="fr">
			<c:if test="${deptJobVO.searchDeptId eq '1'}">
				<button type="button" class="btn delete">삭제</button>
				<button type="button" class="btn update">수정</button>
			</c:if>
		</div>
	</div> --%>
</div>

<script>
(function() {
	/* 수정 버튼 클릭 */
	$('.update').click(function() {
		fn_egov_modify_deptjob();
	});

	/* 삭제 버튼 클릭 */
	$('.delete').click(function() {
		fn_egov_delete_deptjob();
	});

	/* 즐겨찾기 버튼 클릭 */
	$('.topbtngroup').on('click', '.bkmkSave', function() {
		if (!confirm('즐겨찾기를 하시겠습니까?')) {
			return false;
		}

		var param = 'deptJobId=' + $('#deptJobId').val();
		$.post('<c:url value="/cop/smt/djm/insertDeptJobBkmk.do"/>', param, function(data) {
			if (data.JsonResultCode == 'success') {
				var $bkmk = $('.bkmkSave');
				$bkmk.removeClass('bkmkSave');
				$bkmk.text('즐겨찾기 해제');
				$bkmk.addClass('bkmkCancel');
				
				var $deptJob3 = $('.deptJob3');
				var cnt = parseInt($deptJob3.html());
				$deptJob3.text(cnt+1);
			}
		});
	});

	/* 즐겨찾기 해제 버튼 클릭 */ 
	$('.topbtngroup').on('click', '.bkmkCancel', function() {
		if (!confirm('즐겨찾기 해제를 하시겠습니까?')) {
			return false;
		}

		var param = 'deptJobId=' + $('#deptJobId').val();
		$.post('<c:url value="/cop/smt/djm/deleteDeptJobBkmk.do"/>', param, function(data) {
			if (data.JsonResultCode == 'success') {
				var $bkmk = $('.bkmkCancel');
				$bkmk.removeClass('bkmkCancel');
				$bkmk.addClass('bkmkSave');
				$bkmk.text('즐겨찾기');
				
				var $deptJob3 = $('.deptJob3');
				var cnt = parseInt($deptJob3.html());
				$deptJob3.text(cnt-1);
			}
		});
	});

	/* 목록 버튼 클릭 */
	$('.list').click(function() {
		fn_egov_list_deptjob();
	});

	/* 목록 화면 함수 */
	function fn_egov_list_deptjob(){
		document.deptJobVO.action = "<c:url value='/cop/smt/djm/selectDeptJobList.do'/>";
		document.deptJobVO.submit();
	}

	/* 삭제 함수 */
	function fn_egov_delete_deptjob(){
		if(confirm("삭제 하시겠습니까?")){
			document.deptJobVO.action = "<c:url value='/cop/smt/djm/deleteDeptJob.do'/>";
			document.deptJobVO.submit();
		}
	}

	/* 수정 화면 함수 */
	function fn_egov_modify_deptjob() {
		document.deptJobVO.action = "<c:url value='/cop/smt/djm/modifyDeptJob.do'/>";
		document.deptJobVO.submit();
	}
})();


	function fncRemove() {
		if( confirm("삭제 하시겠습니까?") ) {
			alert("삭제 되었습니다.");
			location.href="/bsupport/bsupport01_list2.php?method=bsupport01_list2";
		}
	}
</script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
