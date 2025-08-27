package egovframework.com.sppartners.adb.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class AdbUserPOIExcelView extends AbstractPOIExcelView {

	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {
		
		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("사용자 목록");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "사용자 목록");

		setText(getCell(sheet, 2, 0), "부서");
		setText(getCell(sheet, 2, 1), "직책");
		setText(getCell(sheet, 2, 2), "성명");
		setText(getCell(sheet, 2, 3), "전화번호");
		setText(getCell(sheet, 2, 4), "휴대전화");
		setText(getCell(sheet, 2, 5), "회사메일");
		setText(getCell(sheet, 2, 6), "개인메일");
		setText(getCell(sheet, 2, 7), "자택주소");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("adbUserMap");
		List<Object> adbUserList = (List<Object>) map.get("adbUser");
		int n = adbUserList.size();
		for (int i = 0; i < n; i++) {
			AdbUserVO adbUserVO = (AdbUserVO) adbUserList.get(i);
			
			if (adbUserVO.getEmplyrId().equals("gbict")) {
				continue;
			}
			
			cell = getCell(sheet, 3 + i, 0);
			setText(cell, adbUserVO.getOrgnztNm());
			
			cell = getCell(sheet, 3 + i, 1);
			setText(cell, adbUserVO.getRspofcNm());
			
			cell = getCell(sheet, 3 + i, 2);
			setText(cell, adbUserVO.getUserNm());
			
			cell = getCell(sheet, 3 + i, 3);
			setText(cell, adbUserVO.getOffmTelno());
			
			cell = getCell(sheet, 3 + i, 4);
			setText(cell, adbUserVO.getMbtlnum());
			
			cell = getCell(sheet, 3 + i, 5);
			setText(cell, adbUserVO.getSystemMail());
			
			cell = getCell(sheet, 3 + i, 6);
			setText(cell, adbUserVO.getEmailAdres());
			
			cell = getCell(sheet, 3 + i, 7);
			setText(cell, adbUserVO.getHouseAdres());
		}
		
		setText(getCell(sheet, 4 + n, 0), "연락처명 / 연락처");
		
		setText(getCell(sheet, 5 + n, 0), "대표전화");
		setText(getCell(sheet, 5 + n, 1), "안내실");
		setText(getCell(sheet, 5 + n, 2), "중앙감사실");
		setText(getCell(sheet, 5 + n, 3), "접견실");
		
		setText(getCell(sheet, 6 + n, 0), "223-2114");
		setText(getCell(sheet, 6 + n, 0), "223-2224");
		setText(getCell(sheet, 6 + n, 0), "223-2222~3");
		setText(getCell(sheet, 6 + n, 0), "223-2207");
		
		setText(getCell(sheet, 7 + n, 0), "다목적실");
		setText(getCell(sheet, 7 + n, 1), "작업준비실");
		setText(getCell(sheet, 7 + n, 2), "구내식당(풀무원)");
		setText(getCell(sheet, 7 + n, 3), "공용 갤럭시탭");
		setText(getCell(sheet, 7 + n, 4), "1인창조기업 비즈니스센터");
		
		setText(getCell(sheet, 8 + n, 0), "223-2238");
		setText(getCell(sheet, 8 + n, 1), "223-2221");
		setText(getCell(sheet, 8 + n, 2), "223-2021");
		setText(getCell(sheet, 8 + n, 3), "010-2027-8005");
		setText(getCell(sheet, 8 + n, 4), "223-2244");
		
		setText(getCell(sheet, 9 + n, 0), "팩스");
		setText(getCell(sheet, 10 + n, 0), "포항TP(기업지원실)");
		setText(getCell(sheet, 10 + n, 1), "054)223-2220, 2233");
		setText(getCell(sheet, 11 + n, 0), "포항TP(경영지원실)");
		setText(getCell(sheet, 11 + n, 1), "054)223-2230");
		setText(getCell(sheet, 12 + n, 0), "포항S/W지원센터");
		setText(getCell(sheet, 12 + n, 1), "054)249-7073");
		setText(getCell(sheet, 13 + n, 0), "포항바이오정보지원센터");
		setText(getCell(sheet, 13 + n, 1), "054)223-2250");
		setText(getCell(sheet, 14 + n, 0), "1인창조기업 비지니스센터");
		setText(getCell(sheet, 14 + n, 1), "054)223-2246");
	}

}
