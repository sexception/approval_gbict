<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	//리스트 페이지로 이동
	function fn_goList() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList.do'/>"
		document.subForm.submit();
	}

	//게시물 저장
	function fn_modifyBsns() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModifyBsns.do'/>"
		document.subForm.submit();
	}
</script>


<!-- 컨텐츠영역 -->
<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>과제 정보 수정</h2>
		<div class="rbtn"></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_goList();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_modifyBsns();">다음</button>
		</div>
	</div>
	<form name="subForm" method="post"></form>
	<div class="subcontents top110 calc160">
		<ul class="tabmenu">
			<li class="actived"><a href="#">과제 정보</a></li>
			<li><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModifyBsns.do'/>">사업계획서</a></li>
		</ul>
		<div class="tabmenuline"></div>
		<div class="writepagetxt fr">
			<i class="fa fa-check" aria-hidden="true"></i>필수 입력항목
		</div>
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>공고정보
		</h3>
		<!-- 문서검색 팝업 (선택값 전송) -->
		<script type="text/javascript">
			$(function() {
				$('.popuplink').on('click', act);
			});

			function act() {
				window.open('/popup/popup01.php', '', 'left=200, top=200, width=850, height=780, scrollbars=yes, status=no, resizable=no, fullscreen=no, channelmode=no');
			}
		</script>
		<!-- //문서검색 팝업 (선택값 전송) -->
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>
						공고명<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<div class="inline">
							<input type="text" class="inputText popuptext disabled" style="width: calc(100% - 50px)" value="" readonly>
							<button type="button" class="btn popuplink">검색</button>
						</div>
					</td>
				</tr>
				<tr>
					<th rowspan="2">
						과제명<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<input type="text" class="inputText width100p" placeholder="국문">
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<input type="text" class="inputText width100p" placeholder="영문">
					</td>
				</tr>
				<tr>
					<th>
						당해연도 사업기간<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td>
						<input type="text" class="inputText" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true"></i></a> ~
						<input type="text" class="inputText" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true"></i></a>
					</td>
					<th>보안등급</th>
					<td>
						<label> <input type="radio" name="RadioGroup1" value="radio" id="RadioGroup1_0" checked> 보안과제
						</label> <label> <input type="radio" name="RadioGroup1" value="radio" id="RadioGroup1_1"> 일반과제
						</label>
					</td>
				</tr>
				<tr>
					<th>과제신청일</th>
					<td>
						<input type="text" class="inputText" style="width: calc(50% - 30px)">
						<a href="#"><i class="fa fa-calendar-o" aria-hidden="true"></i></a>
					</td>
					<th>과제접수번호</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th rowspan="2">
						핵심키워드<i class="fa fa-check" aria-hidden="true"></i>
					</th>
					<td colspan="3">
						<input type="text" class="inputText width100p" placeholder="국문">
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<input type="text" class="inputText width100p" placeholder="영문">
					</td>
				</tr>
				<tr>
					<th>과제진행상태</th>
					<td colspan="3">
						<div class="inline">
							<select class="selectText width150" onchange="getval(this);">
								<option>선택</option>
								<option>작성중</option>
								<option>결재중</option>
								<option>신청중</option>
								<option>진행중</option>
								<option>완료</option>
								<option value="6">중단</option>
							</select>
							<!-- 중단사유 활성화 -->
							<script type="text/javascript">
								function getval(sel) {
									if (sel.value == 6) {
										$(".reason").removeClass("disabled");
										$('.reason').attr("readonly", false);
										$(".reason").attr("placeholder", "중단사유").placeholder();
									} else {
										$(".reason").addClass("disabled");
										$('.reason').attr("readonly", true);
										$('.reason').val("");
										$(".reason").attr("placeholder", "").placeholder();
									}
								}
							</script>
							<!-- //중단사유 활성화 -->
							<input type="text" class="inputText reason disabled" style="width: calc(100% - 154px)" placeholder="" readonly>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>사업비 정보
		</h3>
		<div class="writepagetxt2 fr">단위:천원</div>
		<script>
			// 자동 합계
			$(document).ready(function() {

				//iterate through each textboxes and add keyup
				//handler to trigger sum event
				$(".snumber").each(function() {

					$(this).keyup(function() {
						calculateSum();
					});
				});

			});

			function calculateSum() {

				var sum = 0;
				//iterate through each textboxes and add the values
				$(".snumber").each(function() {

					//add only if the value is number
					if (!isNaN(this.value) && this.value.length != 0) {
						sum += parseFloat(this.value);
					}

				});
				//.toFixed() method will roundoff the final sum to 2 decimal places
				$(".sum").val(sum.toFixed(0));
			}
		</script>
		<table class="tablewriteline">
			<colgroup>
				<col class="width150">
				<col class="width200">
				<col class="width200">
				<col class="width200">
				<col class="width200">
			</colgroup>
			<tbody>
				<tr>
					<th rowspan="3">사업비</th>
					<th rowspan="2">정부출연금</th>
					<th colspan="2">민간부담금(지방비 포함)</th>
					<th rowspan="2">총 사업비</th>
				</tr>
				<tr>
					<th>현금</th>
					<th>현물</th>
				</tr>
				<tr>
					<td>
						<input type="text" class="inputText width100p snumber">
					</td>
					<td>
						<input type="text" class="inputText width100p snumber">
					</td>
					<td>
						<input type="text" class="inputText width100p snumber">
					</td>
					<td>
						<input type="text" class="inputText width100p sum" value="" readonly>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>주관기관
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>주관기관명</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<th>사업자 등록번호</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>주소</th>
					<td colspan="3">
						<input type="text" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>총괄책임자 성명</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<th>총괄책임자 지위</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>실무담당자
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>성명</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<th>부서/직위</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>전화번호</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<th>휴대전화</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
				<tr>
					<th>팩스번호</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<th>이메일</th>
					<td>
						<input type="text" class="inputText width100p">
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>참여기관
		</h3>
		<div class="fr topbtn">
			<button type="button" onClick="location.href='#'" class="btn">참여기관 추가</button>
		</div>
		<table class="tablewriteline">
			<colgroup>
				<col class="width200">
				<col class="width200">
				<col class="width200">
				<col class="width250">
				<col class="width80">
			</colgroup>
			<thead>
				<tr>
					<th>기관명</th>
					<th>책임자</th>
					<th>연락처</th>
					<th>비고</th>
					<th>삭제</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<td>
						<input type="text" class="inputText width100p">
					</td>
					<td>
						<button type="button" class="btn">삭제</button>
					</td>
				</tr>
			</tbody>
		</table>
		<div class="space40"></div>
		<h3 class="subtitle2 fl">
			<i class="fa fa-th-large" aria-hidden="true"></i>첨부파일
		</h3>
		<table class="tablewrite">
			<colgroup>
				<col class="width150">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th>첨부파일</th>
					<td>
						<div class="inline">
							<input class="inputFile width300" type="file">
							<button type="button" class="btn fileplus">추가</button>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
	<div class="bottombtngroup">
		<div class="fl">
			<button type="button" class="btn" onClick="javascript:fn_goList();">취소</button>
		</div>
		<div class="fr">
			<button type="button" class="btn" onClick="javascript:fn_modifyBsns();">다음</button>
		</div>
	</div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
