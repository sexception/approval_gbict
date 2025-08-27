package egovframework.rte.fdl.excel.download;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.BorderFormatting;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.ComparisonOperator;
import org.apache.poi.ss.usermodel.ConditionalFormattingRule;
import org.apache.poi.ss.usermodel.FontFormatting;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.PatternFormatting;
import org.apache.poi.ss.usermodel.PrintSetup;
import org.apache.poi.ss.usermodel.SheetConditionalFormatting;
import org.apache.poi.ss.util.CellRangeAddress;
import org.springframework.web.servlet.view.document.AbstractExcelView;

import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelVO;
import egovframework.com.utl.fcc.service.EgovDateUtil;
import egovframework.rte.psl.dataaccess.util.EgovMap;


public class EvlReceptListExcelView extends AbstractExcelView {
	@Override
	protected void buildExcelDocument(Map model, HSSFWorkbook wb, HttpServletRequest req, HttpServletResponse resp) throws Exception {
			
		/*
		 * ModalAndView에서 값 받기
		 */
		Map<String, Object> map= (Map<String, Object>) model.get("categoryMap");
        List<?> categories = (List<?>) map.get("excelList");
        String BsnsNum     = (String) map.get("BsnsNum");
        String BsnsName     = (String) map.get("BsnsName");
        
        /*
		 * 다운로드 파일 이름  지정
		 */
        ExcelFileName.setFileNmae(BsnsNum + "년도 " + BsnsName + "_평가현황.xls", req, resp);

        /*
         * sheet 생성
         */
		HSSFSheet sheet = wb.createSheet("sheet1");
//		sheet.setDefaultColumnWidth(15);
//		sheet.setDefaultRowHeight((short) (20*20));

		/*
		 * Style 가져오기
		 */	
		CellStyle headCs = ExcelStyle.getHeadCellStyle(wb);//제목 style
		CellStyle mainCs = ExcelStyle.getMainCellStyle(wb);//내용 style
		
		/*
		 * 엑셀 내용 작성
		 */
		HSSFCell cell = null;
		int rowIdx  = 0;
		int cellIdx = 0;
		
		//head(항목)---------------------------------------------------------
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "번호");

		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "기업명");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "과제명");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "실무자명");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "연락처");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "이메일");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "합격여부");
		
		cell = getCell(sheet, rowIdx, cellIdx++);
		cell.setCellStyle(headCs);
		setText(cell, "평가점수");
		
		//main(내용)---------------------------------------------------------
		rowIdx++;
		for (int i = 0; i < categories.size(); i++) {
			
			cellIdx = 0;
			TbSpmgExcelVO list = (TbSpmgExcelVO) categories.get(i);

			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, String.valueOf(i+1));
			
			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, list.getEsntlId());

			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, list.getPblancSj());
			
			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, list.getChargerNm());

			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, list.getChargerOfcps());
			
			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			setText(cell, list.getChargerEmail());
			
			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			String psexamCd = "";
			if(list.getPsexamCd() == null || list.getPsexamCd().equals("1")){
				psexamCd = "평가중";
			}else if(list.getPsexamCd().equals("2")){
				psexamCd = "합격";
			}else if(list.getPsexamCd().equals("3")){
				psexamCd = "탈락";
			}
			setText(cell, psexamCd);
			
			cell = getCell(sheet, rowIdx, cellIdx++);
			cell.setCellStyle(mainCs);
			if(list.getEvlPoint() == null){
				list.setEvlPoint(new BigDecimal("0"));
			}
			setText(cell, String.valueOf(list.getEvlPoint()));
			
			rowIdx++;
		}
		
		/*
		 * 셀 넓이 수동조정
		 */
		sheet.setColumnWidth(0, 5*256);
		sheet.setColumnWidth(1, 20*256);
		sheet.setColumnWidth(2, 70*256);
		sheet.setColumnWidth(3, 20*256);
		sheet.setColumnWidth(4, 15*256);
		sheet.setColumnWidth(5, 25*256);
		sheet.setColumnWidth(6, 15*256);
		sheet.setColumnWidth(7, 15*256);

		/*
		 * print 영역 셋팅
		 */
	    wb.setPrintArea(
		    0,     //sheet index
		    0,     //start column
		    7,     //end column
		    0,     //start row
		    rowIdx //end row
	    );
	    sheet.getPrintSetup().setPaperSize(PrintSetup.A4_PAPERSIZE);//a4용지 맞춤
	    sheet.getPrintSetup().setLandscape(true);//가로 페이지
	    sheet.setAutobreaks(true);//자동맞춤
	}
}
