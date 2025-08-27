package egovframework.com.sppartners.workout.view;

import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import egovframework.com.sppartners.workout.vo.WorkoutVO;
import egovframework.rte.fdl.excel.util.AbstractPOIExcelView;

public class WorkoutStatsListPOIExcelView extends AbstractPOIExcelView {
	@SuppressWarnings("unchecked")
	@Override
	protected void buildExcelDocument(Map<String, Object> model,
			XSSFWorkbook workbook, HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		XSSFCell cell = null;
		XSSFSheet sheet = workbook.createSheet("사용자 목록");
		sheet.setDefaultColumnWidth(12);
		cell = getCell(sheet, 0, 0);
		setText(cell, "외근 통계 리스트");

		setText(getCell(sheet, 2, 0), "소속");
		setText(getCell(sheet, 2, 1), "출장자");
		setText(getCell(sheet, 2, 2), "일시");
		setText(getCell(sheet, 2, 3), "출장지");
		setText(getCell(sheet, 2, 4), "출장내용");
		setText(getCell(sheet, 2, 5), "출장비");
		setText(getCell(sheet, 2, 6), "예산명");
		setText(getCell(sheet, 2, 7), "결제상태");
		setText(getCell(sheet, 2, 7), "결제상태");
		setText(getCell(sheet, 2, 8), "동승유무");

		Map<String, Object> map = null;
		map = (Map<String, Object>) model.get("workoutStatsListMap");
		List<Object> workoutStatsList = (List<Object>) map.get("workoutStatsList");
		for (int i = 0, n = workoutStatsList.size(); i < n; i++) {
			WorkoutVO workoutVO = (WorkoutVO) workoutStatsList.get(i);

			cell = getCell(sheet, 3 + i, 0);
			setText(cell, workoutVO.getOrgnztNm());

			cell = getCell(sheet, 3 + i, 1);
			setText(cell, workoutVO.getUserNm());

			cell = getCell(sheet, 3 + i, 2);
			setText(cell, workoutVO.getWorkoutDay()+"/"+workoutVO.getWorkoutDayBgnde()+"시~"+workoutVO.getWorkoutDayEndde()+"시");

			cell = getCell(sheet, 3 + i, 3);
			setText(cell, workoutVO.getWorkoutLc());

			cell = getCell(sheet, 3 + i, 4);
			setText(cell, workoutVO.getWorkoutDc());

			int startTm = Integer.parseInt(workoutVO.getWorkoutDayBgnde());
			int endTm = Integer.parseInt(workoutVO.getWorkoutDayEndde());
			String money = "0";
			if(workoutVO.getWorkoutCarPoolYn().equals("N")){
				if(endTm - startTm <= 3){
					money = "10.000";
				}
				else if(endTm - startTm > 3) {
					money = "20.000";
				}
			}
			cell = getCell(sheet, 3 + i, 5);
			setText(cell, money);

			cell = getCell(sheet, 3 + i, 6);
			setText(cell, workoutVO.getWorkoutBudget());

			String state = "결재완료";
			if(workoutVO.getSanctnSttus().equals("02")){
				state = "결재대기";
			}
			else if(workoutVO.getSanctnSttus().equals("03")){
				state = "반려";
			}
			cell = getCell(sheet, 3 + i, 7);
			setText(cell, state);

			String carPool = "-";
			if (workoutVO.getWorkoutCarPoolYn().equals("Y")) {
				carPool = "동승";
			}
			cell = getCell(sheet, 3 + i, 8);
			setText(cell, carPool);
		}
	}
}
