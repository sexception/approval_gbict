package egovframework.com.sppartners.rep.week.service.impl;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.com.sppartners.rep.week.service.WRDetail;
import egovframework.com.sppartners.rep.week.service.WeeklyReport;
import egovframework.com.sppartners.rep.week.service.WeeklyReportVO;

/**
 * 전자결재 기안작성 처리에 대한 Dao Class 구현
 * 
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */
@Repository("weeklyReportDao")
public class WeeklyReportDao extends EgovComAbstractDAO{
	
	/**
	 * 주간업무보고 목록 
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<WeeklyReportVO> selectWeeklyReportList(WeeklyReportVO wrVO) throws Exception {
		return (List<WeeklyReportVO>) list("WeeklyReport.selectWeeklyReportList", wrVO);
	}
	
	/**
	 * 주간업무보고 총개수
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectWeeklyReportTotCnt(WeeklyReportVO wrVO) throws Exception {
		return (Integer) select("WeeklyReport.selectWeeklyReportTotCnt", wrVO);
	}
	
	/**
	 * 주간업무보고 상세
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	public WeeklyReportVO selectWeeklyReport(WeeklyReportVO wrVO) throws Exception {
		return (WeeklyReportVO) select("WeeklyReport.selectWeeklyReport", wrVO);
	}
	
	/**
	 * 주간업무보고 등록
	 * @param wr
	 * @throws Exception
	 */
	public void insertWeeklyReport(WeeklyReport wr) throws Exception {
		insert("WeeklyReport.insertWeeklyReport", wr);
	}
	
	/**
	 * 주간업무보고 상세 등록
	 * @param wrd
	 * @throws Exception
	 */
	public void insertWRDetail(WRDetail wrd) throws Exception {
		insert("WeeklyReport.insertWRDetail", wrd);
	}
	
	/**
	 * 주간업무보고 수정
	 * @param wr
	 * @throws Exception
	 */
	public void updateWeeklyReport(WeeklyReport wr) throws Exception {
		update("WeeklyReport.updateWeeklyReport", wr);
	}
	
	/**
	 * 주간업무보고 상세 삭제
	 * @param wrd
	 * @throws Exception
	 */
	public void deleteWRDetail(WRDetail wrd) throws Exception {
		delete("WeeklyReport.deleteWRDetail", wrd);
	}
	
	/**
	 * 주간업무보고 머지 목록
	 * @param arrWrId
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<WeeklyReportVO> selectWeeklyReportMergeList(Map<String, Object> param) throws Exception {
		return (List<WeeklyReportVO>) list("WeeklyReport.selectWeeklyReportMergeList", param);
	}
	
	/**
	 * 주간업무보고 삭제
	 * @param wrVO
	 * @throws Exception
	 */
	public void deleteWeeklyReport(WeeklyReportVO wrVO) throws Exception {
		delete("WeeklyReport.deleteWeeklyReport", wrVO);
	}
}
