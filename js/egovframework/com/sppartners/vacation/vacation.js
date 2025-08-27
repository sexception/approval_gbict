$(document).ready(function() {

	/**
	 * 휴가 취소 저장 버튼 클릭.
	 */
	$('.cancelSave').click(function() {
		if( $('#vcatnUse_sch').val() == '' ) {
			alert('취소할 휴가정보를 선택해 주세요.');
		} else {
			$.post(ctx + '/sppartners/vacation/insertCancelVcatnUse.do', $('[name=vcatnCancel]').serialize(), function(data) {
				location.href = ctx + '/sppartners/vacation/list.do';
			});
		}
	});
	
	/**
	 * 휴가 저장 버튼 클릭.
	 */
	$('.insertSave').click(function() {
		var form = document.vcatnUse;
		
		if(!validateVcatnUse(form)){
			return;
		}else{
			var bgnDeVar =jQuery('#vcatnBgnde').val();
			var endDeVar =jQuery('#vcatnEndde').val();
			
			if(bgnDeVar > endDeVar){
				alert("종료일이 시작일보다 빠를수 없습니다.");
				return;
			}
			
			jQuery('#vcatnBgnde').val(getDate(bgnDeVar));
			jQuery('#vcatnEndde').val(getDate(endDeVar));
			
			function getDate(param) {
				var regex = /[^0-9]/g;
				var temp = param.replace(regex, '');
				return temp;
			}
			
			var vcatnUseDaycnt = jQuery('input[name="vcatnUseDaycnt"]').val (); 
			if (vcatnUseDaycnt == "") {
				alert("일수를 입력하세요.");
				return;
			}
			
			$.post(ctx + '/sppartners/vacation/vacationCheck.do', $('[name=vcatnUse]').serialize(), function(data) {
				if (data.vacationCount > 0) {
					alert("등록된일정에 현재 휴가 일정이 포함되어 있습니다.");
				} else {
					$.post(ctx + '/sppartners/vacation/insertVcatnUse.do', $('[name=vcatnUse]').serialize(), function(data) {
						alert("일정이 등록되었습니다.");
						location.href = ctx + '/sppartners/vacation/list.do';
					});
				}
			});
		}
	});
	
	/**
	 * 휴가 목록 버튼 클릭.
	 */
	$('.list').click(function() {
		location.href = ctx + '/sppartners/vacation/list.do';
	});
	
	/**
	 * 휴가 등록 버튼 클릭.
	 */
	$('.create').click(function() {
		location.href = ctx + '/sppartners/vacation/regist.do';
	});

	/**
	 * 휴가 취소등록 버튼 클릭.
	 */
	$('.cancel').click(function() {
		location.href = ctx + '/sppartners/vacation/cancel.do';
	});

	/**
	 * 검색 버튼 클릭.
	 */
	$('.search').click(function() {
		location.href = ctx + '/sppartners/vacation/list.do?' + $('[name=listForm]').serialize();
	});

	/**
	 * 상세조회 클릭.
	 */
	$('.table_list').on('click', 'a', function() {
		var vcatnUseId = $(this).attr('vcatnUseId');
		$('[name=vcatnUseId]').val(vcatnUseId);
		if( $(this).attr('cancelGb') == 'U' ) {
			location.href = ctx + '/sppartners/vacation/updateUseView.do?' + $('[name=listForm]').serialize();
		} else {
			location.href = ctx + '/sppartners/vacation/CancelUseRegistView.do?' + $('[name=listForm]').serialize();
		}
	});

	/**
	 * 결재 프로세스 버튼.
	 */
	$('.procs').click(function() {
		var gb = $(this).attr('cancelGb'); // 취소인지 아닌지 구분
		var vcatnUseId = $(this).attr('vcatnUseId'); // 고유 아이디
		var vcatnBgnde = $(this).attr('vcatnBgnde');
		var vcatnEndde = $(this).attr('vcatnEndde');
		var esntlId = $(this).attr('esntlId');
		var userNm = $(this).attr('userNm');
		var codeNm = $(this).attr('codeNm');
		var sanctnSttus = $(this).attr('sanctnSttus'); // 상태값

		if (sanctnSttus == 02) { // 부서장 결재
			$.post(ctx + '/sppartners/vacation/selectApprovalCheck.do', 'vcatnUseId=' + vcatnUseId, function(data) {
				var challengerId = data.selectCheckList[0].challengerId;
				var challengerNm = data.selectCheckList[0].challengerNm;
				var teamLeaderId = data.selectCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';
				
				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){
					if(confirm("승인하시겠습니까?")){
						$('[name=vcatnUseId]').val(vcatnUseId);
						$('[name=vcatnBgnde]').val(vcatnBgnde);
						$('[name=vcatnEndde]').val(vcatnEndde);
						$('[name=esntlId]').val(esntlId);
						$('[name=userNm]').val(userNm);
						$('[name=codeNm]').val(codeNm);

						if( gb == 'U' ) {
							$.post(ctx + '/sppartners/vacation/updateVcatnConfm.do', $('[name=listForm]').serialize(), function(data) {
								if (data.success == true) {
									alert('휴가 승인 하였습니다.');
									location.href = ctx + '/sppartners/vacation/list.do';
								} else {
									alert('휴가 승인에 실패 하였습니다.');
								}
							});
						} else {
							$.post(ctx + '/sppartners/vacation/updateVcatnCancelConfm.do', $('[name=listForm]').serialize(), function(data) {
								console.log(data);
								if (data.success == true) {
									alert('휴가취소 승인 하였습니다.');
									location.href = ctx + '/sppartners/vacation/list.do';
								} else {
									alert('휴가취소 승인에 실패 하였습니다.');
								}
							});
						}
					} else {
						return false;
					}
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 승인이 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 승인이 가능합니다.");
					}
				}
			});
			
		} else if (status == 04) {
			alert('부서장 결재가 완료 되었습니다.');
		}
	});

	/**
	 * 휴가 반려.
	 */
	$('.return').click(function(data) {
		var gb = $(this).attr('cancelGb'); // 취소인지 아닌지 구분
		var vcatnUseId = $(this).attr('vcatnUseId'); // 고유 아이디
		var vcatnBgnde = $(this).attr('vcatnBgnde');
		var vcatnEndde = $(this).attr('vcatnEndde');
		var esntlId = $(this).attr('esntlId');
		var userNm = $(this).attr('userNm');
		var codeNm = $(this).attr('codeNm');
		var sanctnSttus = $(this).attr('sanctnSttus'); // 상태값

		if (sanctnSttus == 02) { // 부서장 결재
			$.post(ctx + '/sppartners/vacation/selectApprovalCheck.do', 'vcatnUseId=' + vcatnUseId, function(data) {
				var challengerId = data.selectCheckList[0].challengerId;
				var challengerNm = data.selectCheckList[0].challengerNm;
				var teamLeaderId = data.selectCheckList[0].teamLeaderId;
				var teamLeaderNm = data.selectCheckList[0].teamLeaderNm;
				var adbCtsList = '${adbCtsList}';

				if(challengerId == uniqId || adbCtsList.indexOf(challengerId) > -1 || teamLeaderId == uniqId || adbCtsList.indexOf(teamLeaderId) > -1){
					if(confirm("반려하시겠습니까?")){
						$('[name=vcatnUseId]').val(vcatnUseId);
						$('[name=vcatnBgnde]').val(vcatnBgnde);
						$('[name=vcatnEndde]').val(vcatnEndde);
						$('[name=esntlId]').val(esntlId);
						$('[name=userNm]').val(userNm);
						$('[name=codeNm]').val(codeNm);

						if( gb == 'U' ) {
							$.post(ctx + '/sppartners/vacation/updateVcatnReturn.do', $('[name=listForm]').serialize(), function(data) {
								if (data.success == true) {
									alert('휴가 반려 하였습니다.');
									location.href = ctx + '/sppartners/vacation/list.do';
								} else {
									alert('휴가 반려에 실패 하였습니다.');
								}
							});
						} else {
							$.post(ctx + '/sppartners/vacation/updateVcatnCancelReject.do', $('[name=listForm]').serialize(), function(data) {
								if (data.success == true) {
									alert('휴가취소 반려 하였습니다.');
									location.href = ctx + '/sppartners/vacation/list.do';
								} else {
									alert('휴가취소 반려에 실패 하였습니다.');
								}
							});
						}
					} else {
						return false;
					}
				} else {
					if (challengerId == null) {
						alert("결재자 :: [" + teamLeaderNm + "] 반려가 가능합니다.");
					} else {
						alert("결재자 :: [" + teamLeaderNm + "] / 대결자 :: [" + challengerNm + "] 반려가 가능합니다.");
					}
				}
			});
		} else if (status == 03) {
			alert('반려 결재가 완료 되었습니다.');
		}
	});
});