<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Header" />

</head>

<body>
	<section id="wrap">
		<div class="location_wrap">
			<div class="location">
				<span class="home"><img src="<c:url value='/images/clsub/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>참여마당</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>묻고
					답하기</strong>
			</div>
		</div>
		<div id="contents_wrap">
			<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/leftmenu05" />
			<div class="right_wrap">
				<div class="right_top05">
					<h3 class="rtop_title">묻고 답하기</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합클러스터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
					<div class="subcontents">
						<table class="tableview">
							<colgroup>
								<col class="width120">
								<col class="width300">
								<col class="width120">
								<col class="width120">
							</colgroup>
							<tbody>
								<tr>
									<th>제목</th>
									<td colspan="3"><c:out value="${boatdVO.nttSj}"/></td>
								</tr>
								<tr>
									<th>작성자</th>
									<td><c:out value="${boatdVO.ntcrNm}"/></td>
									<th>작성일</th>
									<td><c:out value="${boatdVO.frstRegisterPnttm}"/></td>
								</tr>
								<c:if test="${not empty boatdVO.atchFileId}">
								<tr>
                					<th>첨부파일</th>
                					<td colspan="3">
										<c:import url="/cmm/fms/selectFileInfs.do" charEncoding="utf-8">
										<c:param name="param_atchFileId" value="${boatdVO.atchFileId}" />
										</c:import>
		    						</td>
              					</tr>
              					</c:if>

								<tr>
									<td class="pd20" colspan="4">
										<c:out value="${boatdVO.nttCn}"/>
									</td>
								</tr>
							</tbody>
						</table>
						
						<div class="btngroup fleft">
							<button type="button" class="btn01 bgcolor01" onClick="location.href='/subpage/clsub0302.php?method=pu_result'">삭제</button>
							<button type="button" class="btn01 bgcolor01" onClick="location.href='/subpage/clsub0302write.php?method=pu_result'">수정</button>
						</div>
						<div class="btngroup fright">
							<button type="button" class="btn01 bgcolor01" onClick="location.href='<c:url value='/eplatform/clsub/BoardControll.do'/>?bbsId=BBSMSTR_000000000061&bbsAttrbCode=BBSA03'">목록보기</button>
						</div>
					</div>
				</div>
			</div>
		</div>
		
		<div id="footer">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/clsub/inc/Footer" />
		</div>
	</section>
</body>
</html>