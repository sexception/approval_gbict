package egovframework.com.sppartners.rep.week.service.impl;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.rep.week.service.WRDetail;
import egovframework.com.sppartners.rep.week.service.WeeklyReportService;
import egovframework.com.sppartners.rep.week.service.WeeklyReportVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 주간업무보고 처리에 대한 ServiceImpl Class 구현
 * 
 * @author 임종호
 * @since 2018. 4. 4.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2018. 4. 4.  임종호         최초 생성
 *
 * </pre>
 */
@Service("weeklyReportService")
public class WeeklyReportServiceImpl extends EgovAbstractServiceImpl implements WeeklyReportService {
	
	@Resource(name = "weeklyReportDao")
	private WeeklyReportDao dao;
	
	/** 품의정보 키 생성 */
	@Resource(name = "weeklyReportIdGnrService")
	private EgovIdGnrService weeklyReportIdGnrService;
	
	/**
	 * 주간업무보고 목록 
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<WeeklyReportVO> selectWeeklyReportList(WeeklyReportVO wrVO) throws Exception {
		return dao.selectWeeklyReportList(wrVO);
	}
	
	/**
	 * 주간업무보고 총개수
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public Integer selectWeeklyReportTotCnt(WeeklyReportVO wrVO) throws Exception {
		return dao.selectWeeklyReportTotCnt(wrVO);
	}
	
	/**
	 * 주간업무보고 상세
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public WeeklyReportVO selectWeeklyReport(WeeklyReportVO wrVO) throws Exception {
		return dao.selectWeeklyReport(wrVO);
	}
	
	/**
	 * 주간업무보고 등록
	 * @param wr
	 * @throws Exception
	 */
	@Override
	public void insertWeeklyReport(WeeklyReportVO wrVO) throws Exception {
		if( wrVO.getWrId() == null || wrVO.getWrId().equals("") ) {
			wrVO.setWrId(weeklyReportIdGnrService.getNextStringId());
			dao.insertWeeklyReport(wrVO);
		} else {
			dao.updateWeeklyReport(wrVO);
		};
		WRDetail wrd = new WRDetail();
		wrd.setWrId(wrVO.getWrId());
		dao.deleteWRDetail(wrd);
		for( WRDetail vo : wrVO.getWrDetailList() ) {
			vo.setWrId(wrVO.getWrId());
			dao.insertWRDetail(vo);
		}
	}
	
	/**
	 * 주간업무보고 머지 목록
	 * @param arrWrId
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<WeeklyReportVO> selectWeeklyReportMergeList(Map<String, Object> param) throws Exception {
		return dao.selectWeeklyReportMergeList(param);
	}
	
	/**
	 * 주간업무보고 삭제
	 * @param wrVO
	 * @throws Exception
	 */
	@Override
	public void deleteWeeklyReport(WeeklyReportVO wrVO) throws Exception {
		dao.deleteWeeklyReport(wrVO);
	}
}
