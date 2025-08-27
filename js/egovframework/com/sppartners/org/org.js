/**
 * 조직도 JS.
 */
$(document).ready(function() {

	/**
	 * 부서 트리 목록 조회.
	 */
	$.post(ctx + '/sppartners/org/dept/selectTreeList.do', '', function(data) {
		var treeList = data.treeList;
		$.each(treeList, function(i, value) {
			if (value.id == 'root') {
				value.parent = '#';
			} else if (value.parent == '') {
				value.parent = '#';
			}
		});

		$('.jstreeWrap').jstree({
			'core' : {
				'check_callback' : true,
				'data' : treeList
			},
			'types' : {
				'default' : {'icon' : 'jstree-default-small jstree-folder'},
				'Y' : {'icon' : ctx + '/js/jstree/themes/default/defaul-offline-icon.png'}
			},
			plugins : ['types']
		});

		$('.jstreeWrap').on('loaded.jstree', function() {
			$('.jstreeWrap').jstree(true).open_all();
		});
	});

});