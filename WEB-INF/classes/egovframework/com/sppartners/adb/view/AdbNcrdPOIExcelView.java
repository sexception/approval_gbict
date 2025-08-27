package egovframework.com.sppartners.adb.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.adb.vo.AdbNcrd;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class AdbNcrdPOIExcelView extends AbstractPOIExcelView {

	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("개인명함");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "사용자 목록");

		setText(getCell(sheet, 2, 0), "성명");
		setText(getCell(sheet, 2, 1), "회사명");
		setText(getCell(sheet, 2, 2), "부서명");
		setText(getCell(sheet, 2, 3), "직위");
		setText(getCell(sheet, 2, 4), "직책");
		setText(getCell(sheet, 2, 5), "이메일");
		setText(getCell(sheet, 2, 6), "전화번호");
		setText(getCell(sheet, 2, 7), "휴대폰번호");
		setText(getCell(sheet, 2, 8), "주소");
		setText(getCell(sheet, 2, 9), "메모");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("adbNcrdMap");
		List<Object> adbNcrdList = (List<Object>) map.get("adbNcrd");

		for (int i = 0, n = adbNcrdList.size(); i < n; i++) {
			AdbNcrd adbNcrd = (AdbNcrd) adbNcrdList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			setText(cell, adbNcrd.getNm());

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, adbNcrd.getCmpnyNm());

			cell = getCell(sheet, 3 + i, 2);
			setText(cell, adbNcrd.getDeptNm());

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, adbNcrd.getOfcpsNm());

			cell = getCell(sheet, 3 + i, 4);
			setText(cell, adbNcrd.getClsfNm());

			cell = getCell(sheet, 3 + i, 5);
			setText(cell, adbNcrd.getEmailAdres());

			cell = getCell(sheet, 3 + i, 6);
			setText(cell, adbNcrd.getTelno());

			cell = getCell(sheet, 3 + i, 7);
			setText(cell, adbNcrd.getMbtlnum());

			cell = getCell(sheet, 3 + i, 8);
			setText(cell, adbNcrd.getAdres());

			cell = getCell(sheet, 3 + i, 9);
			setText(cell, adbNcrd.getRm());
		}
	}

}
