<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<%
	LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", loginVO.getAuthor());
	pageContext.setAttribute("uniqId", loginVO.getUniqId());
%>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>사용자 수정</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 updateSave">저장</button>
		</div>
	</div>

	<div class="subcontents">
	<form:form commandName="user" action="<c:url value=''/>" name="user" method="post">
		<table class="tableview">
			<colgroup>
				<col class="width130">
				<col class="width130">
				<col class="widthauto">
			</colgroup>
			<input type="hidden" name="fileId" value="${user.fileId}"/>
			<input type="hidden" name="offcsId" value="${user.offcsId}"/>
			<input type="hidden" name="esntlId" value="${user.esntlId}"/>
			<input type="hidden" name="status" value="${user.status}"/>
			<tbody>
				<tr>
					<td rowspan="6">
						<span id="userImgThumbnail" class="thumbnail">
							<c:if test="${!empty user.fileId}">
								<img alt="이미지" height="140" width="100" src="<c:url value="/imageview.do"/>?fileId=${user.fileId}">
							</c:if>
							<c:if test="${empty user.fileId}">
								<img height="140" width="100" src="${ctx}/images/pohangTp/main/nophoto.png" />
							</c:if>
						</span>
<!-- 						<button type="button" class="btn_search width100 bgcolor13 userImg">사진등록</button> -->
<!-- 						<button type="button" id="btnDelUserImg" class="btn_search width100 bgcolor13" style="margin-top: 5px;">사진삭제</button> -->
					</td>
					<th>사용자 아이디<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="emplyrId" maxlength="20" class="inputText width150 alphabet-number-bar" readonly="true"/>
					</td>
				</tr>
				<tr>
					<th>성명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="userNm" maxlength="20" class="inputText width150"/>
					</td>
				</tr>
				<tr>
					<th>부서명<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:select path="orgnztId" class="selectText width150">
							<form:options items="${deptList}" itemValue="orgnztId" itemLabel="orgnztNm"/>
						</form:select>
					</td>
				</tr>
				<tr>
					<th>직위<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:select path="ofcpsId" class="selectText width150">
							<form:options items="${ofcpsList}" itemValue="code" itemLabel="codeNm"/>
						</form:select>
					</td>
				</tr>
				<tr>
					<th>직책<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:select path="rspofcId" class="selectText width150">
							<form:options items="${rspofcList}" itemValue="code" itemLabel="codeNm"/>
						</form:select>
					</td>
				</tr>
				<tr>
					<th>사진이미지</th>
					<td>
						<div class="egov_file_box">
							<input type="file" id="userImg" />
							<div id="progress" class="progress mt-3" style="display: none;">
								<div class="progress-bar" style="width: 0%;">0%</div>
							</div>
							<div id="userImgList" style="display: none;"></div>
						</div>
					</td>
				</tr>
				<tr>
					<th>학력</th>
					<td colspan="2">
						<table>
							<tr>
								<th>학교명</th>
								<th>구분</th>
								<th>졸업년도</th>
								<th>전공</th>
								<th>부전공</th>
							</tr>
								<td>
									<form:input path="univNm" maxlength="20" class="inputText width200"/>
								</td>
								<td>
									<!-- <select class="selectText width100" name="se">
										<option value=""></option>
										<option value="1">졸업</option>
										<option value="2">재학중</option>
										<option value="3">휴학중</option>
										<option value="4">수료</option>
										<option value="5">중퇴</option>
										<option value="6">자퇴</option>
										<option value="7">졸업예정</option>
									</select> -->

									<form:select path="se" class="selectText width150">
										<form:option value=""></form:option>
										<form:option value="1">졸업</form:option>
										<form:option value="2">재학중</form:option>
										<form:option value="3">휴학중</form:option>
										<form:option value="4">수료</form:option>
										<form:option value="5">중퇴</form:option>
										<form:option value="6">자퇴</form:option>
										<form:option value="7">졸업예정</form:option>
									</form:select>
								</td>
								<td>
									<form:input path="grdtnDe" class="inputText width100"/>
								</td>
								<td>
									<form:input path="major" class="inputText width150"/>
								</td>
								<td>
									<form:input path="minor" class="inputText width150"/>
								</td>
						</table>
					</td>
				</tr>
				<tr>
					<th>전표 아이디</th>
					<td colspan="2">
						<form:input path="cubeId" class="inputText width200" maxlength="10"/>
					</td>
				</tr>
				<tr>
					<th>입사일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="2">
						<form:input path="encpn" class="inputText width200 onlyNumber" maxlength="10"/>
					</td>
				</tr>
				<tr>
					<th>생년월일<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="2">
						<form:input path="brthdy" class="inputText width200 onlyNumber" maxlength="10"/>
					</td>
				</tr>
				<tr>
					<th>외부메일</th>
					<td colspan="2">
						<form:input path="emailAdres" class="inputText width200" />
					</td>
				</tr>
				<tr>
					<th>사무실 전화번호</th>
					<td colspan="2">
						<form:input path="offmTelno" class="inputText width200 onlyNumber" />
					</td>
				</tr>
				<tr>
					<th>팩스 번호</th>
					<td colspan="2">
						<form:input path="fxnum" class="inputText width200 onlyNumber" />
					</td>
				</tr>
				<tr>
					<th>휴대폰 전화번호</th>
					<td colspan="2">
						<form:input path="mbtlnum" class="inputText width200 onlyNumber" />
					</td>
				</tr>
				<tr>
					<th>주택주소</th>
					<td colspan="2">
						<form:input path="houseAdres" class="inputText width100p" />
					</td>
				</tr>
				<tr>
					<th>패스워드<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="2">
						<%-- <form:password path="password" class="inputText width200" /> --%>
						<button type="button" class="btn_search width120 bgcolor13 password" esntlId="${user.esntlId}" emplyrId="${user.emplyrId}">패스워드 변경</button>
					</td>
				</tr>
				<tr>
					<th>패스워드 힌트<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="2">
						<form:input path="passwordHint" class="inputText width200" />
					</td>
				</tr>
				<tr>
					<th>패스워드 정답<i class="fa fa-check" aria-hidden="true"></i></th>
					<td colspan="2">
						<form:input path="passwordCnsr" class="inputText width200" />
					</td>
				</tr>
				<tr>
					<th>서명이미지</th>
					<td colspan="2">
						<span id="offcsImgThumbnail" class="thumbnail">
							<c:if test="${!empty user.offcsId}">
								<img alt="이미지" height="50" src="<c:url value="/imageview.do"/>?fileId=${user.offcsId}">
							</c:if>
							<c:if test="${empty user.offcsId}">
								<img height="50" src="${ctx}/resource/jfile/swfupload/images/preview_img.gif" />
							</c:if>
						</span>
						<div class="egov_file_box">
							<input type="file" id="offcsImg" />
							<div id="progress" class="progress mt-3" style="display: none;">
								<div class="progress-bar" style="width: 0%;">0%</div>
							</div>
							<div id="offcsImgList" style="display: none;"></div>
						</div>
<!-- 						<button type="button" class="btn_search width80 bgcolor13 offcsImg">서명등록</button> -->
<!-- 						<button type="button" id="btnDelOffcsImg" class="btn_search width80 bgcolor13" style="margin-left: 5px;">서명삭제</button> -->
					</td>
				</tr>
				<c:if test="${author.indexOf('A') > -1 || author.indexOf('D') > -1}">
					<tr>
						<th>권한</th>
						<input type="hidden" name="authorArr" value="${user.author}">
							<td colspan="2">
								<table>
									<tr>
										<th>권한 목록</th>
										<th></th>
										<th>선택</th>
									</tr>
									<td>
										<select name="selectAuthor" id="author" class="selectText width300 height200" size="20" style="background:none;">
											<c:forEach var="author" items="${authorList}">
												<c:if test="${user.author.indexOf(author.code) < 0}">
													<option value="${author.code}">${author.codeNm}
												</c:if>
												<c:if test="${user.author eq null || user.author eq ''}">
													<option value="${author.code}">${author.codeNm}
												</c:if>
											</c:forEach>
										</select>
									</td>
								<td>
									<button type="button" class="btn_search width40 bgcolor13 addAuthor">▶</button><br><br>
									<button type="button" class="btn_search width40 bgcolor13 removeAuthor">◀</button>
								</td>
								<td>
									<select name="author" id="selectAuthor" class="selectText width300 height200" size="20" multiple="multiple" style="background:none;">
										<c:forEach var="author" items="${authorList}">
											<c:if test="${user.author.indexOf(author.code) > -1}">
												<option value="${author.code}">${author.codeNm}
											</c:if>
										</c:forEach>
									</td>
								</table>
							</td>
						</tr>
						<tr>
							<th>사용중지</th>
							<td colspan="2"><form:select path="emplyrSttusCode" style="width:200px;">
									<form:option value="P">사용중</form:option>
									<form:option value="L">휴직</form:option>
									<form:option value="S">병가</form:option>
								</form:select></td>
						</tr>
						<tr>
					<th>순번</th>
					<td colspan="2">
						<form:input path="seq" class="inputText width200" />
					</td>
				</tr>
				<tr>
					<th>공유</th>
					<td colspan="2">
						<button type="button" class="btn_search width120 bgcolor13 selectUser" esntlId="${user.esntlId}" emplyrId="${user.emplyrId}">담당자 선택</button>
					</td>
				</tr>
				<tr>
					<th>공유자</th>
					<td colspan="2">
						<div class="fl users">
							<c:forEach var="list" items="${transferList}">
								<span>
									<input name="transferDeptId" type="hidden" value="${list.orgnztId}">
									<input name="transferId" type="hidden" value="${list.esntlId}" maxlength="50" title="이관자들 고유 id">
									<input name="transferNm" type="hidden" value="${list.userNm}" maxlength="50" title="이관자들 이름">
									<input type="text" size="10" value="${list.userNm} ${list.rspofcNm }" style="border:none; background-color:transparent;"  disabled="disabled">
								</span>
							</c:forEach>
						</div>
					</td>
				</tr>
				</c:if>
			</tbody>
		</table>
	</form:form>
	</div>

	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 updateSave">저장</button>
		</div>
	</div>
</div>
<script>
$(document).ready(function() {
	/* 권한 체크박스 값 세팅. */
	var authorArr = [];
	var authorArrStr = $('[name=authorArr]').val();
	if (authorArrStr != null && authorArrStr != '') {
		authorArr = authorArrStr.split(',');
	}
	$.each(authorArr, function(i, author) {
		$.each($('[name=author]'), function() {
			if ($(this).val() == author) {
				$(this).prop('checked', true);
			}
		})
	});

	/* 겸직은 정보 수정이 되지 않도록 함. */
	if ($('[name=status]').val() == 'CTS') {
		$('input').prop('readonly', true);
		$('input[name=seq]').prop('readonly', false);
		$('select option').not(':selected').attr('disabled', 'disabled');
	}
});

//파일업로드
$(function() {
	var userImgOptions = {
		fileListDivId : 'userImgList',
		inputFileId : 'userImg',
		hiddenFileName : 'fileId',
		progress : 'progress',
		maxSize : 1, // 첨부파일 등록개수
		fileAllowedTypes : ['jpg', 'jpeg', 'png', 'svg'
		], // 확장자 체크 ['png', 'pdf']
		fileMaxSize : 1,
		thumbnail : "userImgThumbnail"
	// 첨부파일 사이즈
	};

	var offcsImgOptions = {
			fileListDivId : 'offcsImgList',
			inputFileId : 'offcsImg',
			hiddenFileName : 'offcsId',
			progress : 'progress',
			maxSize : 1, // 첨부파일 등록개수
			fileAllowedTypes : ['jpg', 'jpeg', 'png', 'svg'
			], // 확장자 체크 ['png', 'pdf']
			fileMaxSize : 1,
			thumbnail : "offcsImgThumbnail"

		// 첨부파일 사이즈
	};

	var defaultsDom = function(html, options) {
		var fileIcon = fileExtIcon(html.fileExtsn);
		var fileSize = fileSizeConvert(html.fileSize);

		if(options.inputFileId == "userImg"){
			$("#userImgThumbnail").empty();
			$("#userImgThumbnail").append('<img alt="이미지" height="140" width="100" src="<c:url value="/imageview.do"/>?fileId=' + html.fileId + '">');
		}else if(options.inputFileId == "offcsImg"){
			$("#offcsImgThumbnail").empty();
			$("#offcsImgThumbnail").append('<img alt="이미지" height="50" src="<c:url value="/imageview.do"/>?fileId=' + html.fileId + '">');
		}

		var dom = '<div id=' + html.fileId + '>';
		dom += '<a href="javascript:void(0)">삭제</a>&nbsp;';
		dom += '<a href="' + html.link + '">다운로드</a>';
		dom += '</div>';
		return dom;
	};

	$.initFileUpload(userImgOptions, defaultsDom);
	$.initFileUpload(offcsImgOptions, defaultsDom);
});
</script>
<script type="text/javascript" src="/js/fileupload/fileUpload.js"></script>
<script type="text/javascript" src="<c:url value='/js/egovframework/com/sppartners/org/user.js'/>"></script>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
