/**
 * 조직도 > 부서 JS.
 */
$(document).ready(function() {

	/**
	 * 부서 등록 버튼 클릭.
	 */
	$('.deptCreate').click(function() {
		var url = ctx + '/sppartners/org/dept/insertForm.do';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 460px; dialogHeight: 380px; resizable=no;toolbar=no;location=no;status=no";
		window.showModalDialog(url, null, openParam);
	});

	/**
	 * 부서 수정 버튼 클릭.
	 */
	$('.deptUpdate').click(function() {
		var $tree = $('.jstreeWrap').jstree(true);
		var selectedId = $tree.get_selected();

		if (selectedId == null || selectedId == '') {
			alert('부서를 선택해 주십시오.');
			return false;
		}

		var url = ctx + '/sppartners/org/dept/updateForm.do?id=' + selectedId;
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 500px; dialogHeight: 400px; resizable=no;toolbar=no;location=no;status=no";
		window.showModalDialog(url, null, openParam);
	});

	/**
	 * 부서 삭제 버튼 클릭.
	 */
	$('.deptDelete').click(function() {
		if (!confirm('삭제하시겠습니까?')) {
			return false;
		}

		var $tree = $('.jstreeWrap').jstree(true);
		var selectedId = $tree.get_selected();

		if (selectedId == null || selectedId == '') {
			alert('부서를 선택해 주십시오.');
			return false;
		}
		var node = $tree.get_node(selectedId);
		if (node.children.length > 0) {
			alert('하위 부서가 있을 때에는 삭제할 수 없습니다.');
			return false;
		}

		$.post(ctx + '/sppartners/org/user/selectListByDept.do', 'orgnztId=' + selectedId, function(data) {
			if (data.length > 0) {
				alert('사용자가 있는 부서는 삭제할 수 없습니다.');
				return false;
			}
			$.post(ctx + '/sppartners/org/dept/delete.do?', 'id=' + selectedId, function(data) {
				if (data.success) {
					alert('삭제하였습니다.');
					var isChecked = $('[name=isDeleteDept]').is(':checked');
					if (isChecked) {
						selectTreeList('isDeleteDept=Y');
					} else {
						selectTreeList(null);
					}
				} else {
					alert('삭제에 실패하였습니다.');
				}
			});
		});
	});

	/**
	 * 삭제된 부서 보기 클릭.
	 */
	$('[name=isDeleteDept]').click(function() {
		var isChecked = $('[name=isDeleteDept]').is(':checked');
		if (isChecked) {
			selectTreeList('isDeleteDept=Y');
		} else {
			selectTreeList(null);
		}
	});

	/**
	 * 삭제된 부서 복구 버튼 클릭.
	 */
	$('.deptRestore').click(function() {
		var $tree = $('.jstreeWrap').jstree(true);
		var selectedId = $tree.get_selected();

		if (selectedId == null || selectedId == '') {
			alert('부서를 선택해 주십시오.');
			return false;
		}
		var node = $tree.get_node(selectedId);

		if (node.type != 'Y') {
			alert('삭제된 부서가 아닙니다.');
			return false;
		}

		$.post(ctx + '/sppartners/org/dept/restore.do?id=' + selectedId, '', function(data) {
			if (data.success) {
				alert('복구하였습니다.');
				selectTreeList('isDeleteDept=Y');
			} else {
				alert('복구에 실패하였습니다.');
			}
		});
	});

	/**
	 * 부서 트리 조회 함수.
	 */
	function selectTreeList(isDeleteDept) {
		$.post(ctx + '/sppartners/org/dept/selectTreeList.do', isDeleteDept, function(data) {
			var treeList = data.treeList;
			$.each(treeList, function(i, value) {
				if (value.id == 'root') {
					value.parent = '#';
				} else if (value.parent == '') {
					value.parent = '#';
				}
			});

			// 트리 데이터 변경 후, 리플레쉬
			$('.jstreeWrap').jstree(true).settings.core.data = treeList;
			$('.jstreeWrap').jstree('refresh');
		});
	}
});