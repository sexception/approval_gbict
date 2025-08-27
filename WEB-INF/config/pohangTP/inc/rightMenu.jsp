<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>



<!-- 우측 최근게시물 -->

<div class="rlatest">
  <ul class="rmenu">
  	<li></li>
  </ul>
  <div class="latestwrap" id="righthidden">
    <div class="latest" id="latest01">
      <h2>웹메일</h2><a href="<c:url value='/pohangTp/webmail/webmail.do'/>" class="btn_s bgcolor01">전체보기</a>
    </div>
    <div class="latest" id="latest02">
      <h2>결재요청대기</h2><a href="<c:url value='/efd/approval/WaitingList.do'/>" class="btn_s bgcolor01">전체보기</a>
    </div>
    <div class="latest" id="latest03">
      <h2>요청업무</h2><a href="<c:url value="/cop/smt/djm/selectDeptJobList.do?searchDeptId=1"/>" class="btn_s bgcolor01">전체보기</a>
    </div>
  </div>
</div>
<!-- //우측 최근게시물 -->



</div>


<!-- //메인영역 -->



	<div class="footer">
		<h2 class="hidden">member information</h2>
		<ul class="footer_left">
			<li><img src="/img/icon_member.png" alt="직원 아이콘"/><strong class="name"></strong>님 반갑습니다</li>
			<li class="mr0"><img src="/img/icon_member2.png" alt="부서명 아이콘"/><strong id="footer_orgnztNm"></strong><div class="footer_rspofcNm inline"></div></li>
		</ul>
		<ul class="footer_right">
			<!-- <li class="ml0"><img src="/img/icon_bottom1.png" alt="공지사항 아이콘"/>공지사항<em>4</em></li> -->
			<li class="approval"><img src="/img/icon_bottom2.png" alt="결재문서 아이콘"/>결재문서<a href="<c:url value='/efd/approval/WaitingList.do'/>"><em class="newbox10"><div class="boxnum">0</div></em></a></li>
			<li class="refresh"><a href="#" onclick="document.location.reload ();"><span>새로고침</span></a></li>
		</ul>
	</div>



<script type="text/javascript">
/* 새메일 가져오기 */
(function() {
	$.post('<c:url value="/pohangTp/webmail/newMailList.do" />', '', function(data) {
		var html = '<ul class="latest01list">';
		
		if (data == null || data.length < 1) {
			html += '<li>새 메일이 없습니다.</li>';
		} else if (data == 'error') {
			html += '<li>error</li>';
			data = '';
		}
		
		$.each(data, function(i, val) {
			html += '<li style="width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">';
			//html += '<a href="#" knoId="' + val.knoId + '">';
			html += '<span class="latest01title" >' + val.mail_subject;
			html += '</span>';
			html += '<br>';
			html += '<span class="latest01date">' + val.from_name + ' ' + dateToStr(val.receive_time);
			html += '</span>';
			//html += '</a>';
			html += '</li>';
		});
		html += '</ul>';
		$('#latest01').append(html);
	});
	// 날짜 변환 함수
	function dateToStr (param) {
		var year = param.substring(2, 4);
		var month = param.substring(4, 6);
		var day = param.substring(6, 8);
		var hour = param.substring(8, 10);
		var minute = param.substring(10, 12);
		return year + '.' + month + '.' + day + ' ' + hour + ':' + minute;
	}
})();

// /* 지식 관리 */
// (function() {
// 	$.post('<c:url value="/dam/per/EgovComDamPersonalListJson.do"/>', null, function(data) {
// 		// 오른쪽
// 		var html = '<ul class="latest01list">';
		
// 		if (data == null || data.length < 1) {
// 			html += '<li>데이터가 없습니다.</li>';
// 		}
		
// 		$.each(data, function(i, val) {
// 			if (i > 4) { return;}
			
// 			html += '<li style="width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">';
// 			html += '<a href="#" knoId="' + val.knoId + '">';
// 			html += '<span class="latest01title" >' + val.knoNm;
// 			html += '</span>';
// 			html += '<br>';
// 			html += '<span class="latest01date">' + val.userNm + ' ' + dateToStr(val.lastUpdusrPnttm);
// 			html += '</span>';
// 			html += '</a>';
// 			html += '</li>';
// 		});
// 		html += '</ul>';
// 		$('#latest03').append(html);
		
// 		/* 상세보기 버튼 */
// 		(function() {
// 			$('#latest03').on('click', 'a', function() {
// 				var knoId = $(this).attr('knoId');
// 				location.href = '<c:url value="/dam/per/EgovComDamPersonal.do?pageIndex=1&knoId=' + knoId + '&knoListKind=1" />';
// 			});
// 		})();
		
// 	});

// 	// 날짜 변환 함수
// 	function dateToStr (param) {
// 		var date = new Date(param);
// 		var year = date.getFullYear() + '';
// 		var month = date.getMonth() + 1;
// 		if (month < 10) {
// 			month = '0' + month;
// 		}
// 		var day = date.getDay();
// 		if (day < 10) {
// 			day = '0' + day;
// 		}
// 		var hour = date.getHours();
// 		if (hour < 10) {
// 			hour = '0' + hour;
// 		}
// 		var minute = date.getMinutes();
// 		if (minute < 10) {
// 			minute = '0' + minute;
// 		}
// 		return year.substring(2, 4) + '.' + month + '.' + day + ' ' + hour + ':' + minute;
// 	}
// })();

/* 업무지원 조회 */
 (function() {
 	$.post('<c:url value="/cop/smt/djm/selectDeptJobListJson.do?searchDeptId=1"/>', null, function(data) {
 		var html = '<ul class="latest01list">';
		
 		if (data == null || data.length < 1) {
 			html += '<li>데이터가 없습니다.</li>';
 		}

 		$.each(data, function(i, val) {
 			if (i > 4) { return;}
	
 			html += '<li style="width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">';
 			html += '<a href="#" deptJobId="' + val.deptJobId + '">';
 			html += '<span class="latest01title" >' + val.deptJobNm;
 			html += '</span>';
 			html += '<br>';
			html += '<span class="latest01date">' + val.deptJobRqesterNm + ' ' + dateToStr(val.frstRegisterPnttm);
 			html += '</span>';
 			html += '</a>';
 			html += '</li>';
		});
 		html += '</ul>';
 		$('#latest03').append(html);
		
 		/* 상세보기 버튼 */
 		(function() {
 			$('#latest03').on('click', 'a', function() {
				var deptJobId = $(this).attr('deptJobId');
 				location.href = '<c:url value="/cop/smt/djm/selectDeptJob.do?searchDeptId=2&deptJobId=' + deptJobId +'" />';
 			});
 		})();
 	});
	
 	// 날짜 변환 함수
 	function dateToStr (param) {
 		var year = param.substring(2, 4);
 		var month = param.substring(5, 7);
 		var day = param.substring(8, 10);
 		var hour = param.substring(11, 13);
 		var minute = param.substring(14, 16);
 		return year + '.' + month + '.' + day + ' ' + hour + ':' + minute;
 	}
 })();

/* 결재요청대기 */
(function() {
	$.post("<c:url value='/efd/approval/WaitingListJson.do'/>", null, function(data) {
		
		//console.log(data);
		// 오른쪽
	var html = '<ul class="latest01list">';
	
		if (data == null || data.length < 1) {
			html += '<li>데이터가 없습니다.</li>';
		}

		$.each(data, function(i, val) {
			if (i > 4) { return;}
			
			var pUrl = "<c:url value='/efd/approval/WaitingView.do'/>";
		
			html += '<li style="width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; text-align: left;">';
			html += '<a href="#" onclick="location.href=\'' + pUrl + '?sanctnHistId=' + val.sanctnHistId + '&cnsulId=' + val.cnsulId + '\'" >';
			html += '<span class="latest01title" >' + val.cnsulSj;
			html += '</span>';
			html += '<br>';
			html += '<span class="latest01date">' + val.loginVO.name + ' ' + dateToStr(val.reqstDt);
			html += '</span>';
			html += '</a>';
			html += '</li>';
		});
		html += '</ul>';
		$('#latest02').append(html);

	});
	// 날짜 변환 함수
 	function dateToStr (param) {
 		var tmp = param.split(' ')[0];
 		var year = tmp.split('-')[0];
 		var month = tmp.split('-')[1];
 		var day = tmp.split('-')[2];
 		return year.substring(2, 4) + '.' + month + '.' + day;
 	}
 })();
</script>
</body></html>