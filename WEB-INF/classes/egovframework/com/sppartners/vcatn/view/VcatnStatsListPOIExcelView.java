package egovframework.com.sppartners.vcatn.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.internal.matchers.SubstringMatcher;

import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.com.sppartners.workout.vo.WorkoutVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class VcatnStatsListPOIExcelView extends AbstractPOIExcelView {
	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("휴가 목록");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "휴가 통계 리스트");

		setText(getCell(sheet, 2, 0), "구분");
		setText(getCell(sheet, 2, 1), "휴가자");
		setText(getCell(sheet, 2, 2), "시작일");
		setText(getCell(sheet, 2, 3), "종료일");
		setText(getCell(sheet, 2, 4), "휴가구분");
		setText(getCell(sheet, 2, 5), "일수");
		setText(getCell(sheet, 2, 6), "사유");
		setText(getCell(sheet, 2, 7), "결재상태");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("vcatnStatsListMap");
		List<Object> vcatnStatsList = (List<Object>) map.get("vcatnStatsList");
		for (int i = 0, n = vcatnStatsList.size(); i < n; i++) {
			VcatnCreatVO vcatnCreatVO = (VcatnCreatVO) vcatnStatsList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			String CancelGbNm = "";
			if( vcatnCreatVO.getCancelGb().equals("U") ) {
				CancelGbNm = "휴가신청";
			} else {
				CancelGbNm = "취소신청";
			}
			setText(cell, CancelGbNm);	// 구분

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, vcatnCreatVO.getUserNm());	// 휴가자
			
			cell = getCell(sheet, 3 + i, 2);
			setText(cell, vcatnCreatVO.getVcatnBgnde());	// 시작일

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, vcatnCreatVO.getVcatnEndde());	// 종료일

			cell = getCell(sheet, 3 + i, 4);
			setText(cell, vcatnCreatVO.getVcatnSeNm());	// 휴가구분
			
			cell = getCell(sheet, 3 + i, 5);	
			setText(cell, vcatnCreatVO.getVcatnUseDaycnt());	// 사용일수
			
			cell = getCell(sheet, 3 + i, 6);
			setText(cell, vcatnCreatVO.getVcatnDc());	// 사유
			
			cell = getCell(sheet, 3 + i, 7);
			String sanctnSttus = "";
			if( vcatnCreatVO.getCancelGb().equals("U") ) {
				switch (vcatnCreatVO.getSanctnSttus()) {
				case "02":
					sanctnSttus = "결재대기";
					break;
				case "03":
					sanctnSttus = "반려";
					break;
				case "04":
					sanctnSttus = "최종승인";
					break;
				default:
					break;
				}
			} else {
				switch (vcatnCreatVO.getSanctnSttus()) {
				case "02":
					sanctnSttus = "취소대기";
					break;
				case "03":
					sanctnSttus = "취소반려";
					break;
				case "04":
					sanctnSttus = "취소승인";
					break;
				default:
					break;
				}
			}
			setText(cell, sanctnSttus);	// 결재상태
		}
	}
}
