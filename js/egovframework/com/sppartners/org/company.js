/**
 * 조직도 > 회사 JS.
 */
$(document).ready(function() {
	/**
	 * 회사 정보 보기.
	 */
	$('.companyRestore').click(function() {
		var url = ctx + '/sppartners/org/company/list/listForm.do';
		var openParam = "scrollbars:auto;menubar=no; left=200;top=200; dialogWidth: 960px; dialogHeight: 600px; resizable=no;toolbar=no;location=no;status=no";
		window.showModalDialog(url, null, openParam);
	});
});