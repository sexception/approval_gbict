<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="validator" uri="http://www.springmodules.org/tags/commons-validator"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu08" />

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>사용자 등록</h2>
		<div class="rbtn"></div>
	</div>

	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 insertSave">저장</button>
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
			<input type="hidden" name="fileId" />
			<input type="hidden" name="offcsId" />
			<tbody>
				<tr>
					<td rowspan="6">
						<span id="userImgThumbnail" class="thumbnail">
							<img height="140" width="100" src="${ctx}/images/pohangTp/main/nophoto.png" />
						</span>
<!-- 						<button type="button" class="btn_search width100 bgcolor13 userImg">사진등록</button> -->
					</td>
					<th>사용자 아이디<i class="fa fa-check" aria-hidden="true"></i></th>
					<td>
						<form:input path="emplyrId" minlength="3" maxlength="20" class="inputText width150 alphabet-number-bar"/>
						<button type="button" class="btn_search width80 bgcolor13 duplicateUser">중복확인</button>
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
						<form:password path="password" class="inputText width200" />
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
							<img height="50" src="${ctx}/resource/jfile/swfupload/images/preview_img.gif" />
						</span>
						<div class="egov_file_box">
							<input type="file" id="offcsImg" />
							<div id="progress" class="progress mt-3" style="display: none;">
								<div class="progress-bar" style="width: 0%;">0%</div>
							</div>
							<div id="offcsImgList" style="display: none;"></div>
						</div>
<!-- 						<button type="button" class="btn_search width80 bgcolor13 offcsImg">서명등록</button> -->
					</td>
				</tr>
				<tr>
					<th>권한</th>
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
										<option value="${author.code}">${author.codeNm}
									</c:forEach>
								</select>

									<%-- <c:forEach var="author" items="${authorList}">
										<input type="checkbox" name="author" value="${author.code}">${author.codeNm}
									</c:forEach> --%>
							</td>
						<td>
							<button type="button" class="btn_search width40 bgcolor13 addAuthor">▶</button><br><br>
							<button type="button" class="btn_search width40 bgcolor13 removeAuthor">◀</button>
						</td>
						<td>
							<select name="author" id="selectAuthor" class="selectText width300 height200" size="20" multiple="multiple" style="background:none;"></select>
						</td>
					</table>
				</td>
				</tr>
				<tr>
					<th>순번</th>
					<td colspan="2">
						<form:input path="seq" class="inputText width200" />
					</td>
				</tr>
			</tbody>
		</table>
	</form:form>
	</div>

	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13 list">목록</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13 insertSave">저장</button>
		</div>
	</div>
</div>
<script>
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
