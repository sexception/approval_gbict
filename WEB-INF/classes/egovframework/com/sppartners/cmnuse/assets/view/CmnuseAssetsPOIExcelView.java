package egovframework.com.sppartners.cmnuse.assets.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssets;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class CmnuseAssetsPOIExcelView extends AbstractPOIExcelView {

	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("공용자산");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "공용자산 현황");

		setText(getCell(sheet, 2, 0), "자산코드");
		setText(getCell(sheet, 2, 1), "자산명");
		setText(getCell(sheet, 2, 2), "소유부서");
		setText(getCell(sheet, 2, 3), "등록일");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("cmnuseAssetsMap");
		List<Object> cmnuAssetsList = (List<Object>) map.get("cmnuseAssets");

		for (int i = 0, n = cmnuAssetsList.size(); i < n; i++) {
			CmnuseAssets cmnuseAssets = (CmnuseAssets) cmnuAssetsList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			setText(cell, cmnuseAssets.getAssetsCode());

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, cmnuseAssets.getAssetsNm());

			cell = getCell(sheet, 3 + i, 2);
			setText(cell, cmnuseAssets.getManageDeptNm());

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, cmnuseAssets.getFrstRegistPnttm());
		}
	}

}
