package egovframework.com.sppartners.org.user.view;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.org.company.service.CompanyService;
import egovframework.com.sppartners.org.company.vo.Company;
import egovframework.com.sppartners.org.user.vo.UserVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class OrgUserPOIExcelView extends AbstractPOIExcelView {

	@Resource(name = "companyService")
	private CompanyService companyService;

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
		map = (Map<String, Object>) model.get("orgUserMap");
		List<Object> orgUserList = (List<Object>) map.get("orgUser");
		int n = orgUserList.size();
		for (int i = 0; i < n; i++) {
			UserVO userVO = (UserVO) orgUserList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			setText(cell, userVO.getOrgnztNm());

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, userVO.getRspofcNm());

			cell = getCell(sheet, 3 + i, 2);
			setText(cell, userVO.getUserNm());

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, userVO.getOffmTelno());

			cell = getCell(sheet, 3 + i, 4);
			setText(cell, userVO.getMbtlnum());

			cell = getCell(sheet, 3 + i, 5);
			setText(cell, userVO.getSystemMail());

			cell = getCell(sheet, 3 + i, 6);
			setText(cell, userVO.getEmailAdres());

			cell = getCell(sheet, 3 + i, 7);
			setText(cell, userVO.getHouseAdres());
		}

		Company company = new Company();
		company = companyService.selectCompany();

		setText(getCell(sheet, 4 + n, 0), "연락처명 / 연락처");

		setText(getCell(sheet, 5 + n, 0), "대표전화");
		setText(getCell(sheet, 5 + n, 1), "안내실");
		setText(getCell(sheet, 5 + n, 2), "중앙감사실");
		setText(getCell(sheet, 5 + n, 3), "접견실");

		setText(getCell(sheet, 6 + n, 0), company.getRepNumber());
		setText(getCell(sheet, 6 + n, 1), company.getInfNumber());
		setText(getCell(sheet, 6 + n, 2), company.getCentralAudNumber());
		setText(getCell(sheet, 6 + n, 3), company.getRecNumber());

		setText(getCell(sheet, 7 + n, 0), "다목적실");
		setText(getCell(sheet, 7 + n, 1), "작업준비실");
		setText(getCell(sheet, 7 + n, 2), "구내식당(풀무원)");
		setText(getCell(sheet, 7 + n, 3), "공용 갤럭시탭");
		setText(getCell(sheet, 7 + n, 4), "1인창조기업 비즈니스센터");

		setText(getCell(sheet, 8 + n, 0), company.getMultiNumber());
		setText(getCell(sheet, 8 + n, 1), company.getWorkNumber());
		setText(getCell(sheet, 8 + n, 2), company.getCantreenNumber());
		setText(getCell(sheet, 8 + n, 3), company.getCommonTabNumber());
		setText(getCell(sheet, 8 + n, 4), company.getBusinessCenterNumber());

		setText(getCell(sheet, 9 + n, 0), "팩스");
		setText(getCell(sheet, 10 + n, 0), "포항TP(기업지원실)");
		setText(getCell(sheet, 10 + n, 1), company.getCorporateFax());
		setText(getCell(sheet, 11 + n, 0), "포항TP(경영지원실)");
		setText(getCell(sheet, 11 + n, 1), company.getManagementFax());
		setText(getCell(sheet, 12 + n, 0), "포항S/W지원센터");
		setText(getCell(sheet, 12 + n, 1), company.getSoftwareFax());
		setText(getCell(sheet, 13 + n, 0), "포항바이오정보지원센터");
		setText(getCell(sheet, 13 + n, 1), company.getBioInformationFax());
		setText(getCell(sheet, 14 + n, 0), "1인창조기업 비지니스센터");
		setText(getCell(sheet, 14 + n, 1), company.getBusinessCenterFax());
	}

}
