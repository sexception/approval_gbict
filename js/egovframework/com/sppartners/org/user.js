/**
 * 조직도 > 사용자 JS.
 */
$(document).ready(function() {

	var $tree = $('.jstreeWrap');

	/**
	 * 부서 선택.
	 */
	var OrgnztId = '';
	$tree.on('select_node.jstree', function(e, data) {
		OrgnztId = data.node.id;
		var isChecked = $('[name=isDeleteUser]').is(':checked');
		if (isChecked) {
			selectUserList(OrgnztId, 'isDeleteUser=Y');
		} else {
			selectUserList(OrgnztId, null);
		}
	});

	/**
	 * 검색 조회.
	 */
	$('.search').click(function() {
		var searchKeyword = $('[name=searchKeyword]').val();
		var isChecked = $('[name=isDeleteUser]').is(':checked');
		if (isChecked) {
			isDeleteUser = 'isDeleteUser=Y';
		} else {
			isDeleteUser = null;
		}
		$('#render').load(ctx + '/html/egovframework/com/sppartners/org/user/userList.html');
		$.post(ctx + '/sppartners/org/user/selectList.do', 'searchKeyword=' + searchKeyword + '&isDeleteUser=' + isDeleteUser, function(data) {
			setUserList(data);
		});
	});
	$('[name=searchKeyword]').keydown(function(key) { // 엔터로 검색.
		if (key.keyCode == 13) {
			$('.search').click();
		}
	});

	/**
	 * 사용자 등록 버튼 클릭.
	 */
	$('.userCreate').click(function() {
		location.href = ctx + '/sppartners/org/user/insertForm.do';
	});

	/**
	 * 사용자 수정 버튼 클릭.
	 */
	$('.userUpdate').click(function() {

		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}

		if (checkUserInfo('status') == 'CTS') {
			alert('겸직자는 수정할 수 없습니다.');
			return false;
		} else if (checkUserInfo('status') == 'RETIRE') {
			alert('퇴직자는 수정할 수 없습니다.');
			return false;
		}

		if (author.indexOf('A') > -1 || author.indexOf('D') > -1 || uniqId == esntlId) {
		} else {
			alert('권한이 없습니다.');
			return false;
		}
		location.href = ctx + '/sppartners/org/user/updateForm.do?esntlId=' + esntlId;
	});

	/**
	 * 사용자 이미지 등록 버튼 클릭.
	 */
//	$('.userImg').click(function() {
//		var url = ctx + '/sppartners/org/user/userImgInsertForm.do?prevId=userImgThumbnail&name=fileId';
//		var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 900px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no';
//		window.showModalDialog(url, self, openParam);
//	});

	/**
	 * 서명 이미지 등록 버튼 클릭.
	 */
//	$('.offcsImg').click(function() {
//		var url = ctx + '/sppartners/org/user/userImgInsertForm.do?prevId=offcsImgThumbnail&name=offcsId';
//		var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 900px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no';
//		window.showModalDialog(url, self, openParam);
//	});

	/**
	 * 권한 추가.
	 */
	$('.addAuthor').click(function() {
		$('#author option:selected').each( function() {
			$(this).remove().appendTo('#selectAuthor');
		});
	});

	/**
	 * 권한 삭제.
	 */
	$('.removeAuthor').click(function() {
		$('#selectAuthor option:selected').each( function() {
			$(this).remove().appendTo('#author');
		});
	});

	/**
	 * 로그인 아이디 중복 확인.
	 */
	var duplicateFlag = false;
	$('.duplicateUser').click(function() {
		var emplyrId = $('#emplyrId').val();
		if (emplyrId == '') {
			alert('사용자 아이디를 입력하여 주십시오.');
			return false;
		}
		$.post(ctx + '/sppartners/org/user/duplicateEmplyrId.do', 'emplyrId=' + emplyrId, function(data) {
			if (data.success) {
				duplicateFlag = true;
				alert('사용할 수 있는 아이디 입니다.');
			} else {
				alert('사용할 수 없는 아이디 입니다.');
			}
		});
	});
	$('#emplyrId').keyup(function() {
		duplicateFlag = false; // 입력이 있을 때마다 중복값 체크는 초기화.
	});

	/**
	 * 등록 저장 버튼 클릭.
	 */
	$('.insertSave').click(function() {
		if (!duplicateFlag) {
			alert('중복확인을 하여주십시오.');
			return false;
		}
		$('select[name="selectAuthor"]').html('<option value="">select</option>');
		$('#selectAuthor option').prop('selected', true);
		$.post(ctx + '/sppartners/org/user/insert.do', $('[name=user]').serialize(), function(data) {
			if (data.success) {
				alert('저장하였습니다.');
				location.href = ctx + '/sppartners/org/main.do';
			} else {
				alert('저장에 실패하였습니다.');
			}
		});
	});

	/**
	 * 수정 저장 버튼 클릭.
	 */
	$('.updateSave').click(function() {
		$('select[name="selectAuthor"]').html('<option value="">select</option>');
		$('#selectAuthor option').prop('selected', true);
		$.post(ctx + '/sppartners/org/user/update.do', $('[name=user]').serialize(), function(data) {
			if (data.success == '') {
				alert('저장하였습니다.');
				location.href = ctx + '/sppartners/org/main.do';
			} else {
				alert(data.success);
			}
		});
	});

	/**
	 * 목록 버튼 클릭.
	 */
	$('.list').click(function() {
		location.href = ctx + '/sppartners/org/main.do';
	});

	/**
	 * 상세보기.
	 */
	$('#render').on('click', '.userInfo', function() {
		var esntlId = $(this).parent('tr').attr('esntlId');
		var url = ctx + '/sppartners/org/user/select.do?esntlId=' + esntlId;
		var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 960px; dialogHeight: 880px; resizable=no;toolbar=no;location=no;status=no';
		window.showModalDialog(url, self, openParam);
	});

	/**
	 * 사용자 삭제 버튼 클릭.
	 */
	$('.userDelete').click(function() {
		if (!confirm('삭제하시겠습니까?')) {
			return false;
		}

		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}

		if (checkUserInfo('status') == 'CTS') {
			alert('겸직자는 삭제할 수 없습니다.');
			return false;
		} else if (checkUserInfo('status') == 'RETIRE') {
			alert('퇴직자는 삭제할 수 없습니다.');
			return false;
		}

		// 결재 완료 되지 않은 문서가 있는지 확인.
		$.post(ctx + '/sppartners/org/efd/selectNotComplete.do', 'esntlId=' + esntlId, function(data) {
			if (data < 1) {
				$.post(ctx + '/sppartners/org/user/delete.do', 'esntlId=' + esntlId, function(data) {
					if (data.success) {
						alert('삭제하였습니다.');
						location.href = ctx + '/sppartners/org/main.do';
					} else {
						alert('삭제에 실패하였습니다.');
					}
				});
			} else if (data > 0) {
				alert('완료되지 않은 결재 문서가 있습니다.');
			}
		});

	});

	/**
	 * 삭제된 사용자 보기 클릭.
	 */
	$('[name=isDeleteUser]').click(function() {
		var isChecked = $('[name=isDeleteUser]').is(':checked');
		if (isChecked) {
			selectUserList(OrgnztId, 'isDeleteUser=Y');
		} else {
			selectUserList(OrgnztId, null);
		}
	});

	/**
	 * 삭제된 사용자 복구 버튼 클릭.
	 */
	$('.userRestore').click(function() {
		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}
		var ctsId = checkUserInfo('ctsId');
		if (esntlId != ctsId) {
			alert('겸직자는 복구할 수 없습니다.');
			return false;
		}

		var $tree = $('.jstreeWrap').jstree(true);
		var selectedId = $tree.get_selected();
		var node = $tree.get_node(selectedId);
		if (node.type == 'Y') {
			alert('삭제된 부서에서 사용자를 복구할 수 없습니다.');
			return false;
		}

		$.post(ctx + '/sppartners/org/user/restore.do', 'esntlId=' + esntlId, function(data) {
			if (data.success) {
				alert('복구하였습니다.');
				selectUserList(OrgnztId, 'isDeleteUser=Y');
			} else {
				alert('복구에 실패하였습니다.');
			}
		});
	});

	/**
	 * 겸직 버튼 클릭.
	 */
	$('.userCts').click(function() {
		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}
		var url = ctx + '/sppartners/org/user/cts/list.do?esntlId=' + esntlId;
		var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 600px; dialogHeight: 400px; resizable=no;toolbar=no;location=no;status=no';
		window.showModalDialog(url, self, openParam);
	});

	/**
	 * 겸직 사용자 추가.
	 */
	$('.createCtsUser').click(function() {
		$.post(ctx + '/sppartners/org/user/cts/insert.do', $('[name=orgCts]').serialize(), function(data) {
			alert('추가하였습니다.');
			window.close();
		});
	});

	/**
	 * 겸직 사용자 삭제.
	 */
	$('.deleteCtsUser').click(function() {
		var esntlId = $(this).attr('esntlId');
		var ctsEsntlId = $(this).attr('ctsEsntlId');
		var orgnztId = $(this).attr('orgnztId');
		var rspofcId = $(this).attr('rspofcId');
		$.post(ctx + '/sppartners/org/efd/selectNotComplete.do', 'esntlId=' + ctsEsntlId, function(data) {
			if (data < 1) {
				var param = '';
				param += 'esntlId=' + esntlId;
				param += '&ctsEsntlId=' + ctsEsntlId;
				param += '&orgnztId=' + orgnztId;
				param += '&rspofcId=' + rspofcId;
				$.post(ctx + '/sppartners/org/user/cts/delete.do', param, function(data) {
					alert('삭제하였습니다.');
					window.close();
				});
			} else if (data > 0) {
				alert('완료되지 않은 결재 문서가 있습니다.');
			}
		});
	});

	/**
	 * 겸직 닫기.
	 */
	$('.cancelCtsUser').click(function() {
		window.close();
	});

	/**
	 * 사용자맵 클릭.
	 */
	$('.usermap').click(function() {
		location.href = ctx + '/sppartners/org/user/usermap.do';
	});

	/**
	 * 패스워드 변경폼
	 */
	$('.password').click(function() {
		var esntlId = $(this).attr('esntlId');
		var url = ctx + '/sppartners/org/user/passwordForm.do?esntlId=' + esntlId;
		var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 450px; dialogHeight: 300px; resizable=no;toolbar=no;location=no;status=no';
		window.showModalDialog(url, self, openParam);
	});

	/**
	 * 엑셀 다운로드
	 */
	$('.excel').click(function() {
		var $form = $('[name=excelForm]');
		$form.target = 'hiddenifr';
		$form.submit();
	});

	/**
	 * 사용자 목록 조회 함수.
	 */
	function selectUserList(orgnztId, isDeleteUser) {
		if (orgnztId == null || orgnztId == '') {
			alert('부서를 선택하여 주십시오.');
			return false;
		}

		$('#render').load(ctx + '/html/egovframework/com/sppartners/org/user/userList.html');
		$.post(ctx + '/sppartners/org/user/selectListByDept.do', 'orgnztId=' + orgnztId + '&isDeleteUser=' + isDeleteUser, function(data) {
			setUserList(data);
		});
	}

	/**
	 * 사용자 목록 html 함수.
	 */
	function setUserList(data) {
		var html = '';
		$.each(data, function(i, value) {
			html += '<tr esntlId="' + value.esntlId + '">';
			html += '<td class="alignC" style="vertical-align: middle;"><input name="userCheck" id="' + value.esntlId + '" type="radio" esntlId="' + value.esntlId + '" status="' + value.status + '" ctsId="' + value.ctsId + '"/><label for="' + value.esntlId + '"><span></span></label></td>';
			html += '<td class="alignC" style="vertical-align: middle;">';
			if (value.fileId == null || value.fileId == '') {
				html += '<span id="userImgThumbnail" class="thumbnail"><img height="140" width="100" src="/images/pohangTp/main/nophoto.png" /></span>';
			} else {
				html += '<span id="userImgThumbnail" class="thumbnail"><img height="140" width="100" src="/imageview.do?fileId=' + value.fileId + '" /></span>';
			}
			html += '</td>';
			html += '<td class="alignC userInfo" style="font-size: 1.3em; vertical-align: middle; cursor: pointer;">' + value.emplyrId + '</td>';
			html += '<td class="alignC userInfo" style="font-size: 1.3em; vertical-align: middle; cursor: pointer;">';
			html += value.userNm;
			html += '</td>';
			html += '<td class="alignC userInfo" style="font-size: 1.3em; vertical-align: middle; cursor: pointer;">' + value.ofcpsNm + '</td>';
			html += '<td class="alignC userInfo" style="font-size: 1.3em; vertical-align: middle; cursor: pointer;">' + value.rspofcNm + '</td>';

			// 상태값 설정.
			html += '<td class="alignC userInfo" style="font-size: 1.3em; vertical-align: middle; cursor: pointer;">' + value.statusNm + '</td>';
			html += '</tr>';
		});

		if (data.length < 1) {
			html += '<tr>';
			html += '<td colspan="7" class="alignC">데이터가 없습니다.</td>';
			html += '</tr>';
		}

		$('#userList').html(html);
	}

	/**
	 * 선택된 사용자 아이디 리턴.
	 */
	function checkUserInfo(param) {
		var $checkUser = $('[name=userCheck]:checked');
		var length = $checkUser.length;
		if (length > 1) {
			alert('하나만 선택하여 주십시오.');
			return '';
		} else if (length < 1) {
			alert('사용자를 선택하여 주십시오.');
			return '';
		}

		if (param == 'esntlId') {
			return $checkUser.attr('esntlId');
		} else if (param == 'status') {
			return $checkUser.attr('status');
		} else if (param == 'ctsId') {
			return $checkUser.attr('ctsId');
		}
	}

	/**
	 * 입력 값 체크.
	 */
	$('.onlyNumber').keyup(function() {
		var pattern = /^[0-9-]+$/;
		var val = $(this).val();
		var result = '';
		for (var i = 0, n = val.length; i < n; i++) {
			var ch = val.charAt(i);
			if (pattern.test(ch)) {
				result += ch;
			}
		}
		$(this).val(result);
	});

	/**
	 * 문서공유 > 조직도 팝업창 뛰우기.
	 */
	$('.selectUser').click(function() {
		var esntlId = $(this).attr('esntlId');
		$.post(ctx + '/sppartners/org/efd/selectNotComplete.do', 'esntlId=' + esntlId, function(data) {
			if (data < 1) {
				var retVal;
				var url = ctx + '/sppartners/org/efd/selectViewUser.do?esntlId=' + esntlId;
				var varParam = new Object();
				var openParam = 'scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 340px; dialogHeight: 500px; resizable=no;toolbar=no;location=no;status=no';
				retVal = window.showModalDialog(url, varParam, openParam);

				if(retVal) {
					selectViewUserCallback(retVal, esntlId);
				}
			} else if (data > 0) {
				alert('완료되지 않은 결재 문서가 있습니다.');
			}
		});
	});

	/**
	 * 문서공유 > 선택된 사용자 화면에 보여주기.
	 */
	function selectViewUserCallback(result, esntlId) {
		$('.users').empty();
		for( var j = 0; j < result.length; j++ ) {
			var url = ctx + '/sppartners/adb/selectAdbTree.do';
			var param = 'treeId=INTERNAL&nodeType=user&nodeId=' + result[j];
			jQuery.post(url, param,	function(data) {
				if (typeof data.userNm !== 'undefined' && data.esntlId != esntlId && data.ctsId == data.esntlId && data.userNm != "공석") {
					$('.users').append('<span><input name="transferDeptId" type="hidden" value="'+ data.orgnztId +'"><input name="transferId" type="hidden" value="'+ data.esntlId +'" maxlength="50" title="이관자들 고유 id"><input name="transferNm" type="hidden" value="'+ data.userNm +'" maxlength="50" title="이관자들 이름"><input type="text" size="10" value="'+ data.userNm + " " + data.rspofcNm+'" style="border:none; background-color:transparent;"  disabled="disabled"></span>')
				}
			});
		}
	}

	/**
	 * 사용자 보이기.
	 */
	$('.userShow').click(function() {
		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}

		if (checkUserInfo('status') == 'CTS') {
			alert('겸직자는 수정할 수 없습니다.');
			return false;
		} else if (checkUserInfo('status') == 'RETIRE') {
			alert('퇴직자는 수정할 수 없습니다.');
			return false;
		}

		if (author.indexOf('A') > -1 || author.indexOf('D') > -1 || uniqId == esntlId) {
		} else {
			alert('권한이 없습니다.');
			return false;
		}

		$.post(ctx + '/sppartners/org/user/showUser.do', 'esntlId=' + esntlId, function(data) {
			if (data.success = 'true') {
				alert('저장하였습니다.');
				location.href = ctx + '/sppartners/org/main.do';
			}
		});
	});

	/**
	 * 사용자 숨기기.
	 */
	$('.userHidden').click(function() {
		var esntlId = checkUserInfo('esntlId');
		if (esntlId == '') {
			return false;
		}

		if (checkUserInfo('status') == 'CTS') {
			alert('겸직자는 수정할 수 없습니다.');
			return false;
		} else if (checkUserInfo('status') == 'RETIRE') {
			alert('퇴직자는 수정할 수 없습니다.');
			return false;
		}

		if (author.indexOf('A') > -1 || author.indexOf('D') > -1 || uniqId == esntlId) {
		} else {
			alert('권한이 없습니다.');
			return false;
		}

		$.post(ctx + '/sppartners/org/user/hiddenUser.do', 'esntlId=' + esntlId, function(data) {
			if (data.success = 'true') {
				alert('저장하였습니다.');
				location.href = ctx + '/sppartners/org/main.do';
			}
		});
	});
});