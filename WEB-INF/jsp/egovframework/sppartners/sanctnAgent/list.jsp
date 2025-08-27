<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>
<%@ taglib prefix="jwork" uri="http://www.egovframe.go.kr/tags/ext/jfile/jsp"%>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
	pageContext.setAttribute("emplyrId", user.getId());
	pageContext.setAttribute("author", user.getAuthor());
%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<!-- subMenu02의 edocument.css 충돌로 인해 추가 
left Menu-->
<script type="text/javascript">
//달력 반복일때 가능하게 수정
function fncCalendarMulti(obj, form) {
	fn_egov_NormalCalendar(form, jQuery(obj).prev().get(0), jQuery(obj).prev().get(0));
}
</script>
<link rel="stylesheet" href="<c:url value='/js/jstree/themes/default/style.min.css'/>" />
<script src="<c:url value='/js/jstree/jstree.min.js'/>"></script>

<div class="submenu">
	<h2>전자결재</h2>
	<ul>
		<!-- badge 게시판 총 게시물 수 -->
		<li><h3>기안함</h3>
			<ul>
				<li><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=02'/>">- 기안문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/draft/DraftingRegistView.do?cnsulSttus=02&pageUnit=20&pageIndex=1'/>">- 기안작성</a></li>
				<li><a href="<c:url value='/efd/draft/DraftingList.do?cnsulSttus=01'/>">- 임시저장문서<span class="badge">0</span></a></li>
			</ul>
		</li>
		<li><h3>결재함</h3>
			<ul>
				<li><a href="<c:url value='/efd/approval/WaitingList.do'/>">- 결재대기문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/approval/ProceedingList.do?cnsulSttus=02'/>">- 진행문서<span class="badge">0</span></a></li>
			</ul>
		</li>
		<li><h3>문서함</h3>
			<ul>
				<li><a href="<c:url value='/efd/document/DocumentList.do'/>">- 문서대장</a></li>
				<li><a href="<c:url value='/efd/approval/ProceedingList.do?cnsulSttus=04'/>">- 결재문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/CCList.do'/>">- 참조문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/AgentList.do'/>">- 대결/후열문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/complete/ShareList.do'/>">- 전달문서<span class="badge">0</span></a></li>
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/pre/PreApprovalList.do'/>">- 이전데이터</a></li>
				</c:if>
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/document/DocumentMasterList.do'/>">- 문서마스터</a></li>
				</c:if>
			</ul>
		</li>
		<li><h3>접수함</h3>
			<ul>
				<li><a href="<c:url value='/efd/receive/WaitingList.do'/>">- 수신대기문서<span class="badge">0</span></a></li>
				<li><a href="<c:url value='/efd/receive/OdRequestList.do'/>">- 공문접수신청<span class="badge">0</span></a></li>
			</ul>
		</li>
		<li><h3>설정</h3>
			<ul>
				<c:if test="${author.indexOf('A') > -1}">
				<li><a href="<c:url value='/efd/config/DocFormList.do'/>">- 문서양식관리</a></li>
				</c:if>
				<li><a href="<c:url value='/sppartners/sanctnAgent/list.do'/>">- 대결자관리</a></li>
			</ul>
		</li>
	</ul>
</div>

<!-- leftMenu -->

<script type="text/javascript">
	var pUrl = "<c:url value='/efd/LeftMenuBedge.do'/>";
	jQuery.post(pUrl, function(data) {
		jQuery('.badge').each(function(i) {
			var param = "C" + parseInt(i+1);
			jQuery(this).html(data[param]);
		});
	});
</script>

<link rel="stylesheet" type="text/css" href="<c:url value='/css/bsupport.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/layout.css'/>">

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>대결자관리</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<select class="selectText fl width150" name="condition">
				<option value="0" <c:if test="${sanctnAgentVO.searchCondition eq '0'}">selected</c:if>>전체</option>
				<option value="1" <c:if test="${sanctnAgentVO.searchCondition eq '1'}">selected</c:if>>기안자</option>
				<option value="2" <c:if test="${sanctnAgentVO.searchCondition eq '2'}">selected</c:if>>대결자</option>
			</select>
			<input type="text" class="inputText fl width200" placeholder="검색어 입력" name="keyword" value="${sanctnAgentVO.searchKeyword}"/>
			<button type="button" class="btn_search width50 bgcolor13">검색</button>
			<input type="checkbox" name="progressSearch" value="" <c:if test="${sanctnAgentVO.agentAt eq 'Y'}">checked</c:if>/> 진행중
		</div>
		<div class="fr">
			<input type="text" class="inputText width100 datepic" name="tmpSDate" readonly>
			<a href="#"><i class="fa fa-calendar" aria-hidden="true" onclick="$('.datepic').datepicker('show');"></i></a>
			<select name="sHour" class="selectText width100">
				<c:forEach var="hh" begin="0" end="23">
					<option>${hh < 10 ? "0".concat(hh) : hh }</option>
				</c:forEach>
			</select> :
			<select name="sMinute" class="selectText width100">
				<c:forEach var="mm" begin="0" end="59">
					<option>${mm < 10 ? "0".concat(mm) : mm }</option>
				</c:forEach>
			</select> ~
			<input type="text" class="inputText width100 datepic2" name="tmpEDate" readonly>
			<a href="#"><i class="fa fa-calendar" aria-hidden="true" onclick="$('.datepic2').datepicker('show');"></i></a>
			<select name="eHour" class="selectText width100">
				<c:forEach var="hh" begin="0" end="23">
					<option>${hh < 10 ? "0".concat(hh) : hh }</option>
				</c:forEach>
			</select> :
			<select name="eMinute" class="selectText width100">
				<c:forEach var="mm" begin="0" end="59">
					<option>${mm < 10 ? "0".concat(mm) : mm }</option>
				</c:forEach>
			</select>
			<button type="button" class="btn_search width50 bgcolor13 create">등록</button> <!-- create -->
		</div>
	</div>
<div class="subcontents restart_contents_wrap">
	<div class="fl" style="width:260px; height:100%;" >
		<div id="jstree" class="authorJstreeWrap">
			<div class="fr addbookWrap">
				<div id="render" style="margin-top: 35px;"></div>
			</div>
		</div>
	</div>
	<div class="fr" style="width:calc(100% - 260px); height:100%;">
		<div class="contentsArea">
				<table class="table_list">
					<thead>
						<tr>
							<th>신청기간</th>
							<th>등록자</th>
							<th>대결자/부서장</th>
							<th>상태</th>
							<th>진행유무</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="agent" items="${agentList}">
							<tr>
								<td>
									${agent.agentSDate} ~ ${agent.agentEDate}
								</td>
								<td>${agent.selfNm}</td>
								<td>
									<c:if test="${(agent.status eq 1) or (agent.status eq 3)}">
										${agent.agentNm}
									</c:if>
									<c:if test="${agent.status eq 2}">
										${agent.departmentHeadNm}
									</c:if>
									
								</td>
								<td>
									<c:if test="${agent.status eq 0}">
										<c:set var="statusNm" value="수행자 지정"></c:set>
									</c:if>
									<c:if test="${agent.status eq 1}">
										<c:set var="statusNm" value="대결자 승인"></c:set>
									</c:if>
									<c:if test="${agent.status eq 2}">
										<c:set var="statusNm" value="부서장 승인"></c:set>
									</c:if>
									<c:if test="${agent.status eq 3}">
										<c:set var="statusNm" value="결재완료"></c:set>
									</c:if>
				
									<button type="button" class="btn_search width100 bgcolor13 procs"
										sanctnAgentId="${agent.sanctnAgentId}"
										agentSDate="${agent.agentSDate}"
										selfId="${agent.selfId}"
										agentId="${agent.agentId}"
										departmentHeadId="${agent.departmentHeadId}"
										status="${agent.status}">${statusNm}
									</button>
									<c:if test="${((agent.status eq 1) or (agent.status eq 2)) and (agent.selfId == loginVO.uniqId)}">
									<button type="button" class="btn delete"
										sanctnAgentId="${agent.sanctnAgentId}"
										agentSDate="${agent.agentSDate}"
										selfId="${agent.selfId}"
										agentId="${agent.agentId}"
										departmentHeadId="${agent.departmentHeadId}"
										status="${agent.status}">삭제</button>
									</c:if>
								</td>
								<td>
									<c:choose>
										<c:when test="${agent.status eq 3 }">
											<c:choose>
												<c:when test="${agent.agentAt eq 'Y' }">
													대결자 진행중
												</c:when>
												<c:otherwise>
													대결자 종료
												</c:otherwise>
											</c:choose>
										</c:when>
										<c:otherwise>
											승인 진행중
										</c:otherwise>
									</c:choose>
									
								</td>
							</tr>
						</c:forEach>
						<c:if test="${empty agentList}">
							<tr>
								<td colspan="4" class="alignC">데이터가 없습니다.</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>
	</div>
	
	<div class="bottombtngroup">
		<div class="page_num">
			<ul class="pagination pagination-sm">
				<ui:pagination paginationInfo="${paginationInfo}" type="ieetu" jsFunction="fncLinkPage" />
			</ul>
		</div>
	</div>
	
	<input type="hidden" name="authorArr" />
	<form name="frmAgent" action="<c:url value="/efd/config/SanctnAgentRegist.do"/>" method="post">
		<input type="hidden" name="cal_url" value="<c:url value='/sym/cal/EgovNormalCalPopup.do'/>" />
		<input type="hidden" name="agentId"/>
		<input type="hidden" name="selfId" value="${loginVO.uniqId}" />
		<input type="hidden" name="status" />
		<input type="hidden" name="agentAt" />
		<input type="hidden" name="searchCondition" />
		<input type="hidden" name="searchKeyword" />
		<input type="hidden" name="agentSDate" value="${result.agentSDate }"/>
		<input type="hidden" name="agentEDate" value="${result.agentEDate }"/>
	</form>
</div>
<!-- //컨텐츠영역 -->

<%@ include file="/html/egovframework/com/sppartners/adb/template_jstree.html" %>
<%@ include file="/html/egovframework/com/sppartners/adb/template_adbUser.html" %>

<script type="text/javascript" src="<c:url value='/js/jsrender.min.js'/>"></script>
<script type="text/javascript">
	var $render = $('#render'), $jstreeWrap = $('.jstreeWrap');
	var esntlId = "${result.agentId }";
	
	$(document).ready(function() {
		
		var $btns = $('.topbtngroup');
		$btns.on('click', '.agent', function(obj) {
			var frm = jQuery('form[name="frmAgent"]');
			var agentId = frm.find('input[name="agentId"]').val();
			var selfId = "${loginVO.uniqId}";
			if( agentId == '' ) {
				alert('사용자를 선택하여 주십시오.');
				return false;
			} else if( agentId == selfId ) {
				alert('본인을 대결자로 지정할 수 없습니다.');
				return false;
			}
			
			var tmpSDate = jQuery('input[name="tmpSDate"]').val();
			var sHour = jQuery('select[name="sHour"]').val();
			var sMinute = jQuery('select[name="sMinute"]').val();
			var tmpEDate = jQuery('input[name="tmpEDate"]').val();
			var eHour = jQuery('select[name="eHour"]').val();
			var eMinute = jQuery('select[name="eMinute"]').val();
			
			if( jQuery(this).hasClass("start") ) {
				var dt = new Date();
				tmpSDate = dt.getFullYear() + '-' + parseInt(dt.getMonth()+1) + '-' + dt.getDate();
				sHour = dt.getHours();
				sMinute = dt.getMinutes();
				jQuery('input[name="tmpSDate"]').val(tmpSDate);
				jQuery('select[name="sHour"]').val(sHour);
				jQuery('select[name="sMinute"]').val(sMinute);
				
			}
			
			if( jQuery(this).hasClass("stop") ) {
				var dt = new Date();
				tmpEDate = dt.getFullYear() + '-' + parseInt(dt.getMonth()+1) + '-' + dt.getDate();
				eHour = dt.getHours();
				eMinute = dt.getMinutes();
				jQuery('input[name="tmpEDate"]').val(tmpEDate);
				jQuery('select[name="eHour"]').val(eHour);
				jQuery('select[name="eMinute"]').val(eMinute);
			}
			
			var sFullDate = tmpSDate + ' ' + sHour + ':' + sMinute;
			var eFullDate = tmpEDate + ' ' + eHour + ':' + eMinute;
			
			
			frm.find('input[name="agentSDate"]').val(sFullDate);
			frm.find('input[name="agentEDate"]').val(eFullDate);
			
			frm.attr('action', '<c:url value="/efd/config/SanctnAgentRegist.do"/>');
			if( jQuery(this).hasClass("start") || jQuery(this).hasClass("config")) {
				frm.find('input[name="agentAt"]').val('Y');
			} else {
				frm.find('input[name="agentAt"]').val('N');
			}
			
			frm.submit();
		});
	});
</script>

<script type="text/javascript">
	/* 조직도 트리 생성 */
	var url = '<c:url value="/sppartners/org/popup.do"/>';
	$.post(url, '', function(data) {
		var treeList = data.treeList;
		$.each(treeList, function(i, value) {
			if (value.id == 'root') {
				value.parent = '#';
			} else if (value.parent == '') {
				value.parent = '#';
			}
		});
	
		$('#jstree').jstree({
			core : {
				'check_callback' : true,
				'data' : treeList
			},
			types : {
				'user_' : {
					icon : "<c:url value='/js/jstree/themes/default/defaul-offline-icon.png'/>"
				},
				'user' : {
					icon : "<c:url value='/js/jstree/themes/default/defaul-online-icon.png'/>"
				},
				'dept' : {
					icon : 'jstree-default-small jstree-folder'
				},
				'default' : {
					icon : 'jstree-default-small jstree-folder'
				}
			},
			"checkbox" : {
				"keep_selected_style" : false
			},
			plugins : [ 'types', 'search']
		});
	
		$('#jstree').on('loaded.jstree', function() {
			$('#jstree').jstree(true).open_all();
		});
	
		/* 당직자 선택 */
		$('#jstree').on('select_node.jstree', function(e, data) {
			jQuery('input[name="agentId"]').val(data.node.id);
		});

		// 로딩 완료
		$('#jstree').on('ready.jstree', function(e, data) {
			var agentSDate = jQuery('input[name="agentSDate"]').val();
			var agentEDate = jQuery('input[name="agentEDate"]').val();
			if( agentSDate != '' && agentEDate != '') {
				var sTime = agentSDate.split(' ')[1];
				var eTime = agentEDate.split(' ')[1];
				
				jQuery('input[name="tmpSDate"]').val(agentSDate.split(' ')[0]);
				jQuery('select[name="sHour"]').val(sTime.split(':')[0]);
				jQuery('select[name="sMinute"]').val(sTime.split(':')[1]);
				jQuery('input[name="tmpEDate"]').val(agentEDate.split(' ')[0]);
				jQuery('select[name="eHour"]').val(eTime.split(':')[0]);
				jQuery('select[name="eMinute"]').val(eTime.split(':')[1]);
			}
			
			var agentId = jQuery('input[name="agentId"]').val();
			if( agentId != "" ) {
				$('#jstree').jstree('select_node', agentId);
			}
		});
	});

</script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/efd/sanctnAgent.js'/>"></script>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />