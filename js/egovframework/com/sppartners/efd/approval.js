/**
 * approval js
 */
/* ********************************************************
 * 첨부파일 추가
 ******************************************************** */
function addAtchFile() {
	var template = "<tr>";
	template += "<th>첨부파일</th>";
	template += "		<td>";
	template += "	<div class=\"inline\">";
	template += "			<input name=\"\" class=\"inputFile width300 atchFile\" type=\"file\">";
	template += "			<button type=\"button\" class=\"btn fileplus\" onclick=\"deleteAtchFile(this)\">삭제</button>";
	template += "	</div>";
	template += "		</td>";
	template += "</tr>";
	$("#atchFile").after(template);
}
//추가된 첨부파일 삭제
function deleteAtchFile(obj) {
	$(obj).closest('tr').remove();
}