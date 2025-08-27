package egovframework.com.sppartners.rep.week.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 주간업무보고 처리에 대한 Service Class
 * @author 임종호
 * @since 2018. 4. 4.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2018.4.4.  임종호          최초 생성
 *
 * </pre>
 */
public interface WeeklyReportService {
	/**
	 * 주간업무보고 목록 
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	public List<WeeklyReportVO> selectWeeklyReportList(WeeklyReportVO wrVO) throws Exception;
	
	/**
	 * 주간업무보고 총개수
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectWeeklyReportTotCnt(WeeklyReportVO wrVO) throws Exception;
	
	/**
	 * 주간업무보고 상세
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	public WeeklyReportVO selectWeeklyReport(WeeklyReportVO wrVO) throws Exception;
	
	/**
	 * 주간업무보고 등록
	 * @param wr
	 * @throws Exception
	 */
	public void insertWeeklyReport(WeeklyReportVO wrVO) throws Exception;
	
	/**
	 * 주간업무보고 머지 목록
	 * @param arrWrId
	 * @return
	 * @throws Exception
	 */
	public List<WeeklyReportVO> selectWeeklyReportMergeList(Map<String, Object> param) throws Exception;
	
	/**
	 * 주간업무보고 삭제
	 * @param wrVO
	 * @throws Exception
	 */
	public void deleteWeeklyReport(WeeklyReportVO wrVO) throws Exception;
}
