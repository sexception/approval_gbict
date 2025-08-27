package egovframework.com.sppartners.vcatn.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class VacationStatsListPOIExcelView extends AbstractPOIExcelView {
	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("휴가 생성 목록");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "휴가 생성 통계 리스트");

		setText(getCell(sheet, 2, 0), "생성휴가일수");
		setText(getCell(sheet, 2, 1), "엄무사용자");
		setText(getCell(sheet, 2, 2), "생성년도");
		setText(getCell(sheet, 2, 3), "생성휴가구분");
		setText(getCell(sheet, 2, 4), "일수");
		
		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("vacationStatsListMap");
		List<Object> vacationStatsList = (List<Object>) map.get("vacationStatsList");
		int column = 3;
		int k =  0;
		for (int i = 0, n = vacationStatsList.size(); i < n; i++) {
			VcatnCreatVO vacationCreatVO = (VcatnCreatVO) vacationStatsList.get(i);

			cell = getCell(sheet, column + k, 0);
			setText(cell, vacationCreatVO.getVcatnCreatDaycnt());	// 생성휴가일수

			cell = getCell(sheet, column + k, 1);
			setText(cell, vacationCreatVO.getUserNm());	// 엄무사용자
			
			cell = getCell(sheet, column + k, 2);
			setText(cell, vacationCreatVO.getCreatYear());	// 생성년도

			for (int j = 0, m = 4; j < m; j++) {
				if (j == 0) {
					cell = getCell(sheet, column + k, 3);
					setText(cell, "정기생성휴가");
					cell = getCell(sheet, column + k, 4);
					setText(cell, vacationCreatVO.getRegular());	// 정기생성휴가
				} else if (j == 1) {
					cell = getCell(sheet, column + k, 3);
					setText(cell, "대체생성휴가");
					cell = getCell(sheet, column + k, 4);
					setText(cell, vacationCreatVO.getSpecial());	// 대체생성휴가
				} else if (j == 2) {
					cell = getCell(sheet, column + k, 3);
					setText(cell, "대체생성휴가");
					cell = getCell(sheet, column + k, 4);	
					setText(cell, vacationCreatVO.getYearbefore());	// 이월생성휴가
				} else {
					cell = getCell(sheet, column + k, 3);
					setText(cell, "기타휴가");
					cell = getCell(sheet, column + k, 4);
					setText(cell, vacationCreatVO.getEtc());	// 기타휴가
				}
				k++;
			}
			k++;
		}
	}
}
