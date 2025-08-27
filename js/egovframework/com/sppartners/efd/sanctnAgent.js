$(document).ready(function() {

	/**
	 * 대결자 저장 등록폼.
	 */
	$('.create').click(function() {
		var frm = jQuery('form[name="frmAgent"]');
		var agentId = frm.find('input[name="agentId"]').val();
		var selfId = frm.find('input[name="selfId"]').val();
		var tmpSDate = jQuery('input[name="tmpSDate"]').val();
		var sHour = jQuery('select[name="sHour"]').val();
		var sMinute = jQuery('select[name="sMinute"]').val();
		var tmpEDate = jQuery('input[name="tmpEDate"]').val();
		var eHour = jQuery('select[name="eHour"]').val();
		var eMinute = jQuery('select[name="eMinute"]').val();
		
		var sFullDate = tmpSDate + ' ' + sHour + ':' + sMinute;
		var eFullDate = tmpEDate + ' ' + eHour + ':' + eMinute;
		
		if( agentId == "" ) {
			alert('사용자를 선택하여 주십시오.');
			return false;
		} else if( agentId == selfId ) {
			alert('본인을 대결자로 지정할 수 없습니다.');
			return false;
		} else if (tmpSDate == '') {
			alert('시작일자를 선택해 주세요.');
			return false;
		} else if (tmpEDate == '') {
			alert('종료일자를 선택해 주세요.');
			return false;
		} else if (tmpSDate > tmpEDate) {
			alert('종료일자가 변경해 주시기 바랍니다.');
			return false;
		}
		
		$.post(ctx + '/sppartners/sanctnAgent/agentOneCount.do', 'selfId=' + selfId, function(data) {
			if (data.agentOneCount > 0) {
				alert("이미 대결자 등록이 진행중입니다.");
				return false;
			} else if (data.agentOneSelect > sFullDate && data.agentOneSelect != null) {
				alert('등록된 대결자가 아직 진행중입니다.');
				return false;
			} else {
				frm.find('input[name="agentSDate"]').val(sFullDate);
				frm.find('input[name="agentEDate"]').val(eFullDate);
				frm.find('input[name="selfId"]').val(selfId);
				frm.find('input[name="status"]').val("1");
				
				$.post(ctx + '/sppartners/sanctnAgent/insertAgent.do', $('[name=frmAgent]').serialize(), function(data) {
					alert('저장하였습니다.');
					location.href = ctx + '/sppartners/sanctnAgent/list.do';
				});
			}
		});
	});

	/**
	 * 결재 프로세스 버튼.
	 */
	$('.procs').click(function() {
		var sanctnAgentId = $(this).attr('sanctnAgentId');
		var status = $(this).attr('status');
		var agentId = $(this).attr('agentId');
		var departmentHeadId = $(this).attr('departmentHeadId');
		var selfId = $(this).attr('selfId');
		var agentSDate = $(this).attr('agentSDate');
		var frm = jQuery('form[name="frmAgent"]');
		var uniqId = frm.find('input[name="selfId"]').val();
		var param = "";
		
		$.post(ctx + '/sppartners/sanctnAgent/agentOneCount.do', 'selfId=' + selfId, function(data) {
			//날짜 비교
			var today = new Date().format("yyyy-MM-dd hh:mm");
			
			if (data.agentOneSelect > today && data.agentOneSelect != null && status != 3) {
				alert("아직 이전에 진행중인 대결자가 종료되지 않았습니다.");
				return false;
			} else {
				if (status == 1) { // 대결자 결재
					if (!confirm('결재하시겠습니까?')) {
						return false;
					}
					if (uniqId == agentId) {
						if (selfId == departmentHeadId) {
							param = 'sanctnAgentId=' + sanctnAgentId;
							param += '&status=4';
						} else {
							param = 'sanctnAgentId=' + sanctnAgentId;
							param += '&status=2';
						}
						$.post(ctx + '/sppartners/sanctnAgent/confmAgent.do', param, function(data) {
							if (data.success == true) {
								if (selfId == departmentHeadId) {
									param += '&selfId=' + selfId;
									param += '&agentSDate=' + agentSDate;
									
									$.post(ctx + '/sppartners/sanctnAgent/insertAgentRegist.do', param, function(data) {
										if (data.success == true) {
											alert('최종결재를 자동완료 하고, 대결자를 등록 하였습니다.');
											location.href = ctx + '/sppartners/sanctnAgent/list.do';
										}
									});
								} else {
									alert('결재를 하였습니다.');
									location.href = ctx + '/sppartners/sanctnAgent/list.do';
								}
							} else {
								alert('결재에 실패하였습니다.');
							}
						});
					} else {
						alert('권한이 없습니다.');
					}

				} else if (status == 2) { // 부서장 결재
					if (!confirm('결재하시겠습니까?')) {
						return false;
					}

					if (uniqId == departmentHeadId) {
						var param = 'sanctnAgentId=' + sanctnAgentId;
						param += '&status=3';
						param += '&selfId=' + selfId;
						param += '&agentSDate=' + agentSDate;
						$.post(ctx + '/sppartners/sanctnAgent/insertAgentRegist.do', param, function(data) {
							if (data.success == true) {
								$.post(ctx + '/sppartners/sanctnAgent/confmAgent.do', param, function(data) {
									if (data.success == true) {
										alert('최종결재를 완료하고, 대결자를 등록 하였습니다.');
										location.href = ctx + '/sppartners/sanctnAgent/list.do';
									}
								});
							} else {
								alert('대결자 등록에 실패하였습니다.');
							}
						});
					} else {
						alert('권한이 없습니다.');
					}
				} else if (status == 3) {
					alert('결재가 완료 되었습니다.');
				}
			}
		});
	});

	/**
	 * 삭제 프로세스 버튼.
	 */
	$('.delete').click(function() {
		var sanctnAgentId = $(this).attr('sanctnAgentId');
		var status = $(this).attr('status');
		var agentId = $(this).attr('agentId');
		var departmentHeadId = $(this).attr('departmentHeadId');
		var selfId = $(this).attr('selfId');
		var agentSDate = $(this).attr('agentSDate');
		var frm = jQuery('form[name="frmAgent"]');
		var uniqId = frm.find('input[name="selfId"]').val();
		var param = "";
		
		if (status == 1 || status == 2) { // 대결자 결재
			if (!confirm('삭제 하시겠습니까?')) {
				return false;
			}
			if (uniqId == selfId) {
				$.post(ctx + '/sppartners/sanctnAgent/deleteAgent.do', 'sanctnAgentId=' + sanctnAgentId, function(data) {
					if (data.success == true) {
						alert('삭제하였습니다.');
						location.href = ctx + '/sppartners/sanctnAgent/list.do';
					}
				});
			} else {
				alert('권한이 없습니다.');
			}
			
		}
	});

	/**
	 * 검색 버튼 클릭.
	 */
	$('.search').click(function() {
		var frm = jQuery('form[name="frmAgent"]');
		if ($('input:checkbox[name="progressSearch"]').is(":checked") ==  true) {
			$('input[name=agentAt]').val('Y');
		} else {
			$('input[name=agentAt]').val('N');
		}
		var searchCondition = $('select[name=condition]').val();
		frm.find('input[name="searchCondition"]').val(searchCondition);
		var searchKeyword = $('input[name=keyword]').val();
		frm.find('input[name="searchKeyword"]').val(searchKeyword);
		location.href(ctx + '/sppartners/sanctnAgent/list.do?' + $('[name=frmAgent]').serialize());
	});

	//달력 함수
	$(function() {
		$(".datepic, .datepic2").datepicker({
//	 	  showOn: "both", // 버튼과 텍스트 필드 모두 캘린더를 보여준다.
//	 	  buttonImage: "/application/db/jquery/images/calendar.gif", // 버튼 이미지
//	 	  buttonImageOnly: true, // 버튼에 있는 이미지만 표시한다.
//	 	  buttonText: "달력", // 버튼 툴팁
		  changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
		  changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
		  nextText: '다음 달', // next 아이콘의 툴팁.
		  prevText: '이전 달', // prev 아이콘의 툴팁.
		  numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가. 
		  yearRange: '-5:+5', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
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
	
	//데이터 포맷
	String.prototype.string = function(len){var s = '', i = 0; while (i++ < len) { s += this; } return s;};
	String.prototype.zf = function(len){return "0".string(len - this.length) + this;};
	Number.prototype.zf = function(len){return this.toString().zf(len);};
	Date.prototype.format = function(f) {
		if (!this.valueOf()) return " ";
	
		var weekName = ["일요일", "월요일", "화요일", "수요일", "목요일", "금요일", "토요일"];
		var d = this;
		
		return f.replace(/(yyyy|yy|MM|dd|E|hh|mm|ss|a\/p)/gi, function($1) {
			switch ($1) {
				case "yyyy": return d.getFullYear();
				case "yy": return (d.getFullYear() % 1000).zf(2);
				case "MM": return (d.getMonth() + 1).zf(2);
				case "dd": return d.getDate().zf(2);
				case "E": return weekName[d.getDay()];
				case "HH": return d.getHours().zf(2);
				case "hh": return ((h = d.getHours() % 12) ? h : 12).zf(2);
				case "mm": return d.getMinutes().zf(2);
				case "ss": return d.getSeconds().zf(2);
				case "a/p": return d.getHours() < 12 ? "오전" : "오후";
				default: return $1;
			}
		});
	};

});