<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<script type="text/javascript">

function fn_goView() {
	document.frm.password.value = $("#pwd").val();
	document.frm.action = "<c:url value='/eplatform/gscc/Context/gbictBbsChkPwd${actTp}.do'/>";
	document.frm.submit();
}
</script>

<form name="frm" method="post" action="">
	<input type="hidden" name="pageIndex" value="<c:out value='${searchVO.pageIndex}'/>">
	<input type="hidden" name="bbsId" value="<c:out value='${boardVO.bbsId}'/>">
	<input type="hidden" name="nttId" value="<c:out value='${boardVO.nttId}'/>">
	<input type="hidden" name="parnts" value="<c:out value='${boardVO.parnts}'/>">
	<input type="hidden" name="sortOrdr" value="<c:out value='${boardVO.sortOrdr}'/>">
	<input type="hidden" name="replyLc" value="<c:out value='${boardVO.replyLc}'/>">
	<input type="hidden" name="nttSj" value="<c:out value='${boardVO.nttSj}'/>">
	<input type="hidden" name="password">
</form>

<div class="location_wrap">
	<div class="location">
		<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>묻고 답하기
			</strong>
	</div>
</div>
<div id="contents_wrap">
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu04" />
		<div class="right_wrap">
				<div class="right_top04">
					<h3 class="rtop_title">센터에 바란다</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
			<div class="subcontents">
				<table class="tableview">
					<colgroup>
						<col class="width120">
						<col class="width300">
					</colgroup>
					<tbody>

						<tr>
							<th>비밀번호</th>
							<td>
								<input type="password" name="password" class="width566" id="pwd">
							</td>
						</tr>
					</tbody>
				</table>
				<div class="btngroup fright">
					<button type="button" class="btn01 bgcolor01" onClick="javascript:fn_goView();">확인</button>
					<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/gscc/BoardControll.do'/>?bbsId=${boardVO.bbsId}&bbsAttrbCode=BBSA03'">목록보기</button>
				</div>
			</div>
		</div>
	</div>
</div>
</div>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />