package egovframework.com.sppartners.bndt.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.bndt.vo.BndtVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class BndtPOIExcelView extends AbstractPOIExcelView {

	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("당직 명령 목록");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "당직 명령 목록");

		setText(getCell(sheet, 2, 0), "당직날짜");
		setText(getCell(sheet, 2, 1), "결재상태");
		setText(getCell(sheet, 2, 2), "당직자");
		setText(getCell(sheet, 2, 3), "수행자");
		setText(getCell(sheet, 2, 4), "비고");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("bndtMap");
		List<Object> bndtList = (List<Object>) map.get("bndtList");
		int n = bndtList.size();
		for (int i = 0; i < n; i++) {
			BndtVO bndtVO = (BndtVO) bndtList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			setText(cell, bndtVO.getDtycmmndDate());

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, bndtVO.getSanctnSttus());

			cell = getCell(sheet, 3 + i, 2);
			setText(cell, bndtVO.getDtycmmndUserNm());

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, bndtVO.getExcUserNm());

			cell = getCell(sheet, 3 + i, 4);
			setText(cell, bndtVO.getRm());
		}
	}

}
