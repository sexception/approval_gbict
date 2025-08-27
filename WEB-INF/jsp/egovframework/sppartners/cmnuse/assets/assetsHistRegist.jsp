<%@ page import="egovframework.com.cmm.LoginVO"%>
<%@ page import="egovframework.com.cmm.util.EgovUserDetailsHelper"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
	LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

	pageContext.setAttribute("author", user.getAuthor());
	pageContext.setAttribute("esntlId", user.getUniqId());
%>

<form id="assetsHistForm" name="assetsHistForm" method="post" action="<c:url value="/sppartners/cmnuse/assets/insertAssetsHist.do" />">
<input type="hidden" name="cmnuseassetsId" value="<c:out value='${cmnuseAssets.cmnuseassetsId}'/>" >
<table class="tableview">
	<colgroup>
		<col class="width150"/>
		<col class="widthauto"/>
		<col class="width150"/>
	</colgroup>
	<thead>
		<tr>
			<th>내역</th>
			<td class="replywrite" colspan="2"><textarea class="textArea height100" style="width:calc(100% - 100px);" name="assetsHistCn"></textarea>
			<button type="button" class="btn_search width50 bgcolor14" onclick="fucInsertAssetsHist(); return false;">등록</button></td>
		</tr>
	</thead>
	<tbody id="selectAssetsHistList"></tbody>
</table>
</form>

<script type="text/javascript">
(function() {
	var parentTrHtml = ''; // 리플 수정 시 사용하는 변수.

	fucSelectAssetsHistList();
	
	// 수정 버튼 클릭
	$('#selectAssetsHistList').on('click', '.update', function() {
		var $this = $(this);
		var assetshistId = $this.attr('assetshistId');
		var assetsHistCn = $this.parent().siblings('td').find('span').text();

		parentTrHtml = $this.parents('tr').html();
		$this.parents('tr').hide();

		var html = '';
		html += '<th>내역</th>'
		html += '<td class="replywrite" colspan="2">';
		html += '<textarea class="textArea height100" style="width:calc(100% - 100px);" name="assetsHistCn">'+assetsHistCn+'</textarea>';
		html += '<button type="button" class="btn save" assetshistId="'+assetshistId+'">저장</button>';
		html += '<button type="button" class="btn cancel">취소</button>';
		
		html += '</td>';
		$this.parents('tr').show();
		$this.parents('tr').html(html);
	});

	// 저장 버튼 클릭
	$('#selectAssetsHistList').on('click', '.save', function() {
		var url = '<c:url value="/sppartners/cmnuse/assets/updateAssetsHist.do"/>';
		var param = 'assetshistId=' + $(this).attr('assetshistId');
		param += '&assetsHistCn=' + $(this).siblings("textarea").val();
		$.post(url, param, function(data) {
			if (data == '"success"') {
				fucSelectAssetsHistList();
			}
		});
	});

	// 취소 버튼 클릭
	$('#selectAssetsHistList').on('click', '.cancel', function() {
		$(this).parents('tr').html(parentTrHtml);
	});

	// 삭제 버튼 클릭
	$('#selectAssetsHistList').on('click', '.delete', function() {
		var url = '<c:url value="/sppartners/cmnuse/assets/deleteAssetsHist.do"/>';
		var param = 'assetshistId=' + $(this).attr('assetshistId');
		if (confirm('삭제하시겠습니까?')) {
			$.getJSON(url, param, function(data) {
				fucSelectAssetsHistList();
			});
		}
	});

})();

// 리플 목록 조회 함수
function fucSelectAssetsHistList() {
	var cmnuseassetsId = '${cmnuseAssets.cmnuseassetsId}';
	$.ajax({
		url: '<c:url value="/sppartners/cmnuse/assets/selectAssetsHistList.do" />',
		data: 'cmnuseassetsId='+cmnuseassetsId,
		dataType: 'json',
		type: 'POST',
		success: function(data) {
			fucSetAssetsHistList(data);
		},
		error: function(e) {
		}
	});
}

/* 리플 조회 함수 */
function fucSetAssetsHistList(data) {
	var author = '${author}';
	var esntlId = '${esntlId}';

	var html = '';
	for (var i = 0, n = data.length; i < n; i++) {
		var vo = data[i];
		//console.log(vo);
		html += '<tr>';
		html += '<th>내역</th>';
		html += '<td>';
		html += '<span>' + '[' + vo.frstRegisterNm +'] '+ vo.assetsHistCn + '</span>';
		html += '<br>' + strToDate(vo.frstRegistPnttm);
		html += '</td>';
		html += '<td>';
		if (author.indexOf('A') > -1 || author.indexOf('E') > -1 || esntlId == data[i].frstRegisterId) {
			html += '<button type="button" class="btn delete fr" assetshistId="'+vo.assetshistId+'">삭제</button>'
			html += '<button type="button" class="btn update fr" assetshistId="'+vo.assetshistId+'">수정</button>'
		}

		html += '</td>';
		html += '</tr>';
	}
	$('#selectAssetsHistList').html(html);
	
	function strToDate(param) {
		var year = param.substring(2, 4);
		var month = param.substring(5, 7);
		var day = param.substring(8, 11);
		var hour = param.substring(11, 16);
		
		return year + '.' + month + '.' + day + ' ' + hour;
	}
}

/* 리플 등록 함수 */
function fucInsertAssetsHist() {
	$.ajax({
		url: '<c:url value="/sppartners/cmnuse/assets/insertAssetsHist.do" />',
		data: $('#assetsHistForm').serialize(),
		dataType: 'json',
		type: 'POST',
		success: function(data) {
			if (data == 'success') {
				$('#assetsHistForm textarea').val(''); // 리플 내용 초기화.
				fucSelectAssetsHistList(); // 리플 목록 재조회.
			}
		},
		error: function(e) {
			alert('저장에 실패하였습니다.');
		}
	});
}

</script>
