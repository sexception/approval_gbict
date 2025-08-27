$(document).ready(function() {

	/**
	 * 당직 명령 등록폼.
	 */
	$('.create').click(function() {
		location.href = ctx + '/sppartners/bndt/insertBndtForm.do';
	});

	/**
	 * 당직 명령 저장.
	 */
	$('.insertSave').click(function() {
		
		var dtycmmndUserId = $('[name=dtycmmndUserId]').val();
		if (dtycmmndUserId == null || dtycmmndUserId == '') {
			alert('당직자를 선택하여 주십시오.');
			return false;
		}
		var dtycmmndDate = $('[name=dtycmmndDate]').val();
		if (dtycmmndDate == null || dtycmmndDate == '') {
			alert('당직날짜를 선택하여 주십시오.');
			return false;
		}
		
		$.post(ctx + '/sppartners/bndt/insertBndt.do', $('[name=bndt]').serialize(), function(data) {
			alert('저장하였습니다.');
			location.href = ctx + '/sppartners/bndt/list.do';
		});
	});

	/**
	 * 당직 명령 받은 직원 선택.
	 */
	$('.dtycmmndUserSearch').click(function() {
		var url = ctx + '/sppartners/bndt/org.do';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 510px; resizable=no;toolbar=no;location=no;status=no";
		window.showModalDialog(url, self, openParam);
	});
	
	/**
	 * 수행자 선택.
	 */
	$('.excUserSearch').click(function() {
		var url = ctx + '/sppartners/bndt/orgExcUser.do';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 510px; resizable=no;toolbar=no;location=no;status=no";
		window.showModalDialog(url, self, openParam);
	});

	/**
	 * 결재 프로세스 버튼.
	 */
	$('.procs').click(function() {
		// 날짜비교.
		var dtycmmndDate = $(this).attr('dtycmmndDate');
		var charger = $(this).attr('charger');
		var year = dtycmmndDate.substring(0, 4);
		var month = dtycmmndDate.substring(5, 7);
		var day = dtycmmndDate.substring(8, 10);
		var date = new Date(year, month - 1, day);
		var today = new Date();
		today.setDate(today.getDate() + 2);
		if (date > today) {
			alert('당직날짜  이후에 결재를 진행할 수 있습니다.');
			return false;
		}

		var bndtId = $(this).attr('bndtId');
		var sanctnSttus = $(this).attr('sanctnSttus');
		if (sanctnSttus == 0) { // 당직 수행 요청

			// 당직명령 받은자가 수행자를 변경할 수 있다.
			if (uniqId != $(this).attr('dtycmmndUserId') && author.indexOf('A') < 0) {
				alert('권한이 없습니다.');
				return false;
			}

			var url = ctx + '/sppartners/bndt/requstForm.do?bndtId=' + bndtId;
			var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 350px; dialogHeight: 610px; resizable=no;toolbar=no;location=no;status=no";
			window.showModalDialog(url, self, openParam);

		} else if (sanctnSttus == 1) { // 담당자 결재
			$.post(ctx + '/sppartners/bndt/selectApprovalChargerCheck.do', 'bndtId=' + bndtId, function(data) {
				var challengerId = data.selectChargerCheckList[0].challengerId;
				var challengerNm = data.selectChargerCheckList[0].challengerNm;
				var teamLeaderId = data.selectChargerCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectChargerCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';

				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){
					if (!confirm('결재하시겠습니까?')) {
						return false;
					}
		
					if (author.indexOf('Q') > -1) {
						var param = 'bndtId=' + bndtId;
						param += '&sanctnSttus=2';
						$.post(ctx + '/sppartners/bndt/confmBndt.do', param, function(data) {
							if (data.success == true) {
								alert('결재를 하였습니다.');
								location.href = ctx + '/sppartners/bndt/list.do';
							} else {
								alert('결재에 실패하였습니다.');
							}
						});
					} else {
						alert('권한이 없습니다.');
					}
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 승인이 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 승인이 가능합니다.");
					}
				}
			});

		} else if (sanctnSttus == 2) { // 결재자 결재
			$.post(ctx + '/sppartners/bndt/selectApprovalCheck.do', 'bndtId=' + bndtId, function(data) {
				var challengerId = data.selectCheckList[0].challengerId;
				var challengerNm = data.selectCheckList[0].challengerNm;
				var teamLeaderId = data.selectCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';

				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){

					$.post(ctx + '/sppartners/bndt/selectTimhder.do', 'charger=' + charger, function(data) {
		
						if (!confirm('결재하시겠습니까?')) {
							return false;
						}
		
						if (data.esntlId == uniqId) {
							var param = 'bndtId=' + bndtId;
							param += '&sanctnSttus=3';
							$.post(ctx + '/sppartners/bndt/confmBndt.do', param, function(data) {
								if (data.success == true) {
									alert('결재를 하였습니다.');
									location.href = ctx + '/sppartners/bndt/list.do';
								} else {
									alert('결재에 실패하였습니다.');
								}
							});
						} else {
							alert('권한이 없습니다.');
						}
					});
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 승인이 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 승인이 가능합니다.");
					}
				}
			});
		} else if (sanctnSttus == 3) {
			alert('결재가 완료 되었습니다.');
		}
	});

	/**
	 * 당직 반려.
	 */
	$('.return').click(function(data) {
		var bndtId = $(this).attr('bndtId');
		var charger = $(this).attr('charger');
		var sanctnSttus = $(this).attr('sanctnSttus');
		if (sanctnSttus == 1) {
			$.post(ctx + '/sppartners/bndt/selectApprovalChargerCheck.do', 'bndtId=' + bndtId, function(data) {
				var challengerId = data.selectChargerCheckList[0].challengerId;
				var challengerNm = data.selectChargerCheckList[0].challengerNm;
				var teamLeaderId = data.selectChargerCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectChargerCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';

				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){
					if (!confirm('반려하시겠습니까?')) {
						return false;
					}
		
					if (author.indexOf('Q') > -1) {
						var param = 'bndtId=' + bndtId;
						$.post(ctx + '/sppartners/bndt/returnBndt.do', param, function(data) {
							if (data.success == true) {
								alert('반려를 하였습니다.');
								location.href = ctx + '/sppartners/bndt/list.do';
							} else {
								alert('반려에 실패하였습니다.');
							}
						});
					} else {
						alert('권한이 없습니다.');
					}
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 반려가 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 반려가 가능합니다.");
					}
				}
			});
		} else if (sanctnSttus == 2) {
			$.post(ctx + '/sppartners/bndt/selectApprovalCheck.do', 'bndtId=' + bndtId, function(data) {
				var challengerId = data.selectCheckList[0].challengerId;
				var challengerNm = data.selectCheckList[0].challengerNm;
				var teamLeaderId = data.selectCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';

				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){

					$.post(ctx + '/sppartners/bndt/selectTimhder.do', 'charger=' + charger, function(data) {
						if (!confirm('반려하시겠습니까?')) {
							return false;
						}
		
						if (data.esntlId == uniqId) {
							var param = 'bndtId=' + bndtId;
							$.post(ctx + '/sppartners/bndt/returnBndt.do', param, function(data) {
								if (data.success == true) {
									alert('반려를 하였습니다.');
									location.href = ctx + '/sppartners/bndt/list.do';
								} else {
									alert('반려에 실패하였습니다.');
								}
							});
						} else {
							alert('권한이 없습니다.');
						}
					});
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 반려가 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 반려가 가능합니다.");
					}
				}
			});
		}
	});

	/**
	 * 검색 버튼 클릭.
	 */
	$('.search').click(function() {
		location.href(ctx + '/sppartners/bndt/list.do?' + $('[name=listForm]').serialize());
	});

	/**
	 * 검색 select.
	 */
	$('[name=searchCondition]').change(function() {
		var selected = $(this).val();
		if (selected == 1) {
			$('[name=searchYear]').show();
			$('[name=searchMonth]').show();
			$('[name=searchKeyword]').hide();
		} else {
			$('[name=searchYear]').hide();
			$('[name=searchMonth]').hide();
			$('[name=searchKeyword]').show();
		}
	});

	/**
	 * 상세보기.
	 */
	$('.table_list a').click(function(data) {
		var bndtId = $(this).attr('bndtId');
		location.href(ctx + '/sppartners/bndt/select.do?bndtId=' + bndtId);
	});

	/**
	 * 목록 버튼 클릭.
	 */
	$('.list').click(function() {
		location.href = ctx + '/sppartners/bndt/list.do';
	});

	/**
	 * 수정 버튼 클릭.
	 */
	$('.update').click(function() {
		var bndtId = $(this).attr('bndtId');
		location.href(ctx + '/sppartners/bndt/updateForm.do?bndtId=' + bndtId);
	});

	/**
	 * 당직 명령 수정.
	 */
	$('.updateSave').click(function() {
		var sanctnSttus = $('[name=sanctnSttus]').val();
		/*
		 * 관리자가 수정 시 진행중으로 변경 (
		 * 당직날짜, 당직자 - 수정가능
		 * )
		 * if (author.indexOf('A') > -1) {
			$.post(ctx + '/sppartners/bndt/updateAdminBndt.do', $('[name=bndt]').serialize(), function(data) {
				if (data.success) {
					alert('저장하였습니다.');
					location.href = ctx + '/sppartners/bndt/list.do';
				} else {
					alert('저장에 실패하였습니다.');
				}
			});
		} else {
			if (sanctnSttus != '0') {
				alert('당직명령 상태에서만 수정할 수 있습니다.');
				return false;
			} else {
				$.post(ctx + '/sppartners/bndt/updateBndt.do', $('[name=bndt]').serialize(), function(data) {
					if (data.success) {
						alert('저장하였습니다.');
						location.href = ctx + '/sppartners/bndt/list.do';
					} else {
						alert('저장에 실패하였습니다.');
					}
				});
			}
		}*/
		
		/*
		 * 관리자가 수정 시 값만 변경 (
		 * 당직자, 수행자, 당직날짜, 비고 - 수정가능
		 * )
		 * */
		if (author.indexOf('A') > -1) {
		} else {
			if (sanctnSttus != '0') {
				alert('당직명령 상태에서만 수정할 수 있습니다.');
				return false;
			}
		}
		
		$.post(ctx + '/sppartners/bndt/updateBndt.do', $('[name=bndt]').serialize(), function(data) {
			if (data.success) {
				alert('저장하였습니다.');
				location.href = ctx + '/sppartners/bndt/list.do';
			} else {
				alert('저장에 실패하였습니다.');
			}
		});
		
	});

	/**
	 * 삭제 버튼 클릭.
	 */
	$('.delete').click(function() {
		if (!confirm('삭제하시겠습니까?')) {
			return false;
		}

		var sanctnSttus = $(this).attr('sanctnSttus');
		if (author.indexOf('A') > -1) {
		} else {
			if (sanctnSttus != '0') {
				alert('당직명령 상태에서만 삭제할 수 있습니다.');
				return false;
			}
		}

		var bndtId = $(this).attr('bndtId');
		$.post(ctx + '/sppartners/bndt/deleteBndt.do', 'bndtId=' + bndtId, function(data) {
			if (data.success) {
				alert('삭제하였습니다.');
				location.href = ctx + '/sppartners/bndt/list.do';
			}
		});
	});

	/**
	 * 엑셀 다운로드.
	 */
	$('.excel').click(function() {
		var $form = $('[name=listForm]');
		$form.target = 'hiddenifr';
		$form.attr('action', ctx + '/sppartners/bndt/excel.do');
		$form.submit();
	});

	//달력 함수
	$(function() {
		$(".datepic").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-20:+10', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
		  defaultDate: new Date(),
		  dateFormat: "yy-mm-dd", // 텍스트 필드에 입력되는 날짜 형식.
		  showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다. 
		  showButtonPanel: true,
		  closeText: '닫기',
		  dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
		  monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		  monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
		});
	});
});