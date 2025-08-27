<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu06" />

<%
	/*
	 * 날짜 : 20160810
	 * 작성자 : 채종욱
	 * 목적 : 지원사업관리 뷰 화면
	 * 변경내용 : 디자인 작성
	 * 
	 * 날짜 : 20160815
	 * 작성자 : 채종욱 
	 * 변경내용 : 뷰 등록 
	 *		
	 * 날짜 : 20160831
	 * 작성자 : 채종욱
	 * 변경내용 : 
	 *	1. 첨부 파일 보기 추가
	 *   2. 줄바꿈이 정상적으로 되도록 변경
	 *	  변경 전  : <c:out value="${bsnspblancVO.pblancCn}" />
	 *    변경 후  : ${bsnspblancVO.pblancCn}
	 *	3. 지원 분야 중 지원유형이 같을 경우 row를 병합하는 함수 추가
	 *   4. 사업 상태 코드화 변경  
	 */
%>
<script type="text/javascript">
	function fn_egov_go_List() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancList01.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_Modify() {
		document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancModify.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_task_List() {
		document.recpForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancViewRecept.do'/>"
		document.recpForm.submit();
	}

	function checkAuth() {
		var bsnsPblanc = $("#bsnsPblanc").val();
		var uniqId = $("#uniqId").val();

		$.ajax({
			url : "<c:url value='/pohangTp/TbSpmg/bsnsplancViewCheckAuth.do'/>",
			data : {
				"bsnsPblanc" : bsnsPblanc,
				"uniqId" : uniqId,
			},
			dataType : 'json',
			success : function(data) {
				//alert(data.res);
				if (data.res == 1) {
					fn_egov_go_task_List();
				} else {
					alert("권한이 없습니다.");
				}
			},
			error : function(request, status, error) {
				//alert("code:" + request.status + "\n" + "message:" + request.responseText + "\n" + "error:" + error);
			}
		});
	}

	function fn_egov_go_Delete() {
		if (confirm("해당 공고정보를 삭제 하시겠습니까?") == true) {
			document.subForm.action = "<c:url value='/pohangTp/TbSpmg/bsnsplancDelete.do'/>"
			document.subForm.submit();
		} else {
			return;
		}
	}

	$(document).ready(function() {
<%/*
			 * 날짜 : 20160831
			 * 작성자 : 채종욱
			 * 목적 : 셀 안의 내용이 같을 때 병합하는 함수
			 *  $.fn.rowspan : row 합치기
			 *  $.fn.colspan : column 합치기 
			 * 변경내용
			 */%>
	$.fn.rowspan = function(colIdx, isStats) {
			return this.each(function() {
				var that;
				$('tr', this).each(function(row) {
					$('td:eq(' + colIdx + ')', this).filter(':visible').each(function(col) {

						if ($(this).html() == $(that).html() && (!isStats || isStats && $(this).prev().html() == $(that).prev().html())) {
							rowspan = $(that).attr("rowspan") || 1;
							rowspan = Number(rowspan) + 1;

							$(that).attr("rowspan", rowspan);

							// do your action for the colspan cell here            
							$(this).hide();

							//$(this).remove(); 
							// do your action for the old cell here

						} else {
							that = this;
						}

						// set the that if not already set
						that = (that == null) ? this : that;
					});
				});
			});
		};

		$.fn.colspan = function(rowIdx) {
			return this.each(function() {

				var that;
				$('tr', this).filter(":eq(" + rowIdx + ")").each(function(row) {
					$(this).find('th').filter(':visible').each(function(col) {
						if ($(this).html() == $(that).html()) {
							colspan = $(that).attr("colSpan") || 1;
							colspan = Number(colspan) + 1;

							$(that).attr("colSpan", colspan);
							$(this).hide(); // .remove();
						} else {
							that = this;
						}

						// set the that if not already set
						that = (that == null) ? this : that;

					});
				});
			});
		}

		// 지원 분야 중 지원 유형이 같을 경우 병합  
		$('#suprealm').rowspan(0);

	});

	$(window).load(function() {
		//console.log( "window loaded" );
	});
	
	//결재상신
	function fn_goApproval() {
		var dom = '<input type="hidden" name="formTyNm" value="지원사업공고양식" />';
		jQuery('form[name="subForm"]').append(dom);
		document.subForm.action = "<c:url value='/efd/draft/DraftingTargetRegistView.do' />";
		document.subForm.submit();
	}
</script>
<form name="recpForm" id="recpForm" method="post">
	<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${bsnspblancVO.bsnsPblanc}" />
	<input type="hidden" name="uniqId" id="uniqId" value="${bsnspblancVO.uniqId}" />
	<input type="hidden" name="pageTp" value="${bsnspblancVO.pageTp}" />
</form>
<!-- 컨텐츠영역 -->
<form name="subForm" id="subForm" method="post">
	<input type="hidden" name="bsnsPblanc" id="bsnsPblanc" value="${bsnspblancVO.bsnsPblanc}" />
	<input type="hidden" name="uniqId" id="uniqId" value="${bsnspblancVO.uniqId}" />
	<input type="hidden" name="pageTp" value="${bsnspblancVO.pageTp}" />
	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}"/>
	<input type="hidden" name="searchCondition2" value="${searchVO.searchCondition2}"/>
	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}"/>
	<input type="hidden" name="pageUnit" value="${searchVO.pageUnit}">
	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
	<div class="contents_wrap">
		<div class="subtitle">
			<div class="lbtn"></div>
			<h2>지원사업 상세정보</h2>
			<div class="rbtn"></div>
		</div>

		<div class="topbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">수정</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Delete();">삭제</button>
			</div>
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">목록</button>
				<c:if test="${bsnspblancVO.sanctnCode == '01'}">
					<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
				</c:if>			
			</div>
		</div>
		<div class="subcontents top110 calc160">
			<ul class="tabmenu">
				<li class="actived"><a href="#">공고정보</a></li>
				<li><a href="javascript:checkAuth();">접수현황</a></li>
			</ul>
			<div class="tabmenuline"></div>
			<div class="space20"></div>
			<table class="tableview">
				<colgroup>
					<col class="width150">
					<col>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>사업연도</th>
						<td>
							<c:out value="${bsnspblancVO.bsnsNum}" />
							년도
						</td>
						<th>사업상태</th>
						<td>
							<c:forEach items="${comCode202}" var="comCodeList" varStatus="status">
								<c:if test='${bsnspblancVO.bsnsStatusCd == comCodeList.code}'>
									<c:out value='${comCodeList.codeNm}' />
								</c:if>
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th>사업명</th>
						<td colspan="3">
							<c:out value="${bsnspblancVO.bsnsName}" />
						</td>
					</tr>
					<tr>
						<th>전산입력기간</th>
						<td colspan="3">
							<fmt:formatDate value="${bsnspblancVO.cmptInputSdate}" pattern="yyyy.MM.dd HH:mm" />
							&nbsp;~&nbsp;
							<fmt:formatDate value="${bsnspblancVO.cmptInputEdate}" pattern="yyyy.MM.dd HH:mm" />
						</td>
					</tr>
					<tr>
						<th>사업기간</th>
						<td>
							<fmt:parseDate var="bsns_start_date" value="${bsnspblancVO.bsnsSdate}" pattern="yyyyMMdd" />
							<fmt:parseDate var="bsns_end_date" value="${bsnspblancVO.bsnsEdate}" pattern="yyyyMMdd" />
							<fmt:formatDate value="${bsns_start_date}" pattern="yyyy.MM.dd" />
							&nbsp;~&nbsp;
							<fmt:formatDate value="${bsns_end_date}" pattern="yyyy.MM.dd" />
						</td>
						<th>신청 마감</th>
						<td>
							<fmt:formatDate value="${bsnspblancVO.closingDate}" pattern="yyyy.MM.dd HH:mm" />
						</td>
					</tr>
					<tr>
						<th>지원기업</th>
						<td>
							<c:out value="${bsnspblancVO.supTrget}" />
						</td>
						<th>접수처</th>
						<td>
							<c:out value="${bsnspblancVO.infofc}" />
						</td>
					</tr>
					<tr>
						<th>지원분야</th>
						<td colspan="3">
							<table class="tablewriteline" id="suprealm">
								<colgroup>
									<col class="widthauto">
									<col class="widthauto">
								</colgroup>
								<thead>
									<tr>
										<th>지원유형</th>
										<th>지원항목</th>
									</tr>
								</thead>
								<tbody>
									<c:if test="${tbSpmgSuprealmVO != null}">
										<c:forEach var="tbSpmgSuprealmVO" items="${tbSpmgSuprealmVO}" varStatus="status">
											<tr>
												<td>
													<c:out value="${tbSpmgSuprealmVO.supType}" />
												</td>
												<td>
													<c:out value="${tbSpmgSuprealmVO.supItem}" />
												</td>
											</tr>
										</c:forEach>
									</c:if>
								</tbody>
							</table>
						</td>
					</tr>
					<tr>
						<td colspan="4">
							${bsnspblancVO.pblancCn}
							<!--<c:out value="${bsnspblancVO.pblancCn}" />//-->
						</td>
					</tr>
				</tbody>
			</table>
			<div class="space40"></div>
			<h3 class="subtitle2">
				<i class="fa fa-th-large" aria-hidden="true"></i>사업진행코멘트
			</h3>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col class="width150">
					<col  >					
				</colgroup>
				<c:if test="${not empty bsnsProgessCmt}">
					<thead>
						<tr>
							<th>년</th>
							<th>월</th>
							<th>내용</th>
						</tr>
					</thead>
				</c:if>
				<tbody id="bsnsComment">
					<c:if test="${not empty bsnsProgessCmt}">
						<c:forEach var="result" items="${bsnsProgessCmt }">
							<tr>
								<td align="center">
									<c:out value='${result.year }'/>년																
								</td>
								<td align="center"> 
									<c:out value='${result.month }'/>월
								</td>
								<td align="center">
									<c:out value='${result.comment }'/>
								</td>
								
							</tr>
						</c:forEach>
					</c:if>
					<c:if test="${empty bsnsProgessCmt}">
						<tr>
							<td align="center" colspan="3">
								등록된 사업진행 코멘트가 없습니다.
							</td>
						</tr>
					</c:if>					
				</tbody>
			</table>
			<div class="space40"></div>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
					<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
						<c:param name="param_atchFileId" value="${bsnspblancVO.atchFileId}" />
					</c:import>
				</tbody>
			</table>
		</div>
		<%-- <div class="bottombtngroup">
			<div class="fl">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">수정</button>
				<button type="button" class="btn" onClick="javascript:fn_egov_go_Delete();">삭제</button>
			</div>
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:fn_egov_go_List();">목록</button>
				<c:if test="${bsnspblancVO.sanctnCode == '01'}">
					<button type="button" class="btn" onClick="javascript:fn_goApproval();">결재 상신</button>
				</c:if>
			</div>
		</div> --%>
	</div>
</form>
<!-- //컨텐츠영역 -->
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
