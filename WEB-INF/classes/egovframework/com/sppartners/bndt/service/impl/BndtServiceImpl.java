package egovframework.com.sppartners.bndt.service.impl;

import java.util.Date;
import java.util.List;
import java.util.Locale;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.bndt.dao.BndtDAO;
import egovframework.com.sppartners.bndt.service.BndtService;
import egovframework.com.sppartners.bndt.vo.Bndt;
import egovframework.com.sppartners.bndt.vo.BndtVO;
import egovframework.com.utl.fcc.service.EgovDateFormat;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("bndtService")
public class BndtServiceImpl implements BndtService {

	@Resource(name = "bndtDAO")
	private BndtDAO bndtDAO;

	@Resource(name = "bndtIdGnrService")
	private EgovIdGnrService bndtIdGnrService;

	/**
	 * 당직 목록 조회.
	 */
	@Override
	public List<BndtVO> selectList(BndtVO bndtVO) throws Exception {
		return bndtDAO.selectList(bndtVO);
	}

	/**
	 * 당직 총 개수.
	 */
	@Override
	public int selectTotCnt(BndtVO bndtVO) throws Exception {
		return bndtDAO.selectTotCnt(bndtVO);
	}

	/**
	 * 당직 상세조회.
	 */
	@Override
	public BndtVO selectBndt(String bndtId) throws Exception {
		return bndtDAO.selectBndt(bndtId);
	}

	/**
	 * 팀장 조회.
	 */
	@Override
	public String selectTimhder(String charger) throws Exception {
		return bndtDAO.selectTimhder(charger);
	}

	/**
	 * 당직 명령 등록.
	 */
	@Override
	public void insertBndt(Bndt bndt) throws Exception {
		bndt.setBndtId(bndtIdGnrService.getNextStringId());
		String today = EgovDateFormat.formatDate(Locale.KOREA, new Date());
		bndt.setFrstRegisterPnttm(today);
		bndt.setLastUpdusrPnttm(today);
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper
				.getAuthenticatedUser();
		bndt.setFrstRegisterId(loginVO.getUniqId());
		bndtDAO.insertBndt(bndt);
	}

	/**
	 * 당직 명령 수정.
	 */
	@Override
	public boolean updateBndt(Bndt bndt) throws Exception {
		String today = EgovDateFormat.formatDate(Locale.KOREA, new Date());
		bndt.setLastUpdusrPnttm(today);
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper
				.getAuthenticatedUser();
		bndt.setLastUpdusrId(loginVO.getUniqId());
		return bndtDAO.updateBndt(bndt);
	}
	
	/**
	 * 당직 명령 수정 (관리자).
	 */
	@Override
	public boolean updateAdminBndt(Bndt bndt) throws Exception {
		String today = EgovDateFormat.formatDate(Locale.KOREA, new Date());
		bndt.setLastUpdusrPnttm(today);
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper
				.getAuthenticatedUser();
		bndt.setLastUpdusrId(loginVO.getUniqId());
		return bndtDAO.updateAdminBndt(bndt);
	}

	/**
	 * 당직 명령 삭제.
	 */
	@Override
	public boolean deleteBndt(String bndtId) throws Exception {
		return bndtDAO.deleteBndt(bndtId);
	}

	/**
	 * 당직 명령 수행 승인 요청.
	 */
	@Override
	public boolean requstBndt(Bndt bndt) throws Exception {
		return bndtDAO.requstBndt(bndt);
	}

	/**
	 * 당직 명령 승인.
	 */
	@Override
	public boolean confmBndt(Bndt bndt) throws Exception {
		String today = EgovDateFormat.formatDate(Locale.KOREA, new Date());
		if (bndt.getSanctnSttus().equals("2")) {
			bndt.setChargerPnttm(today);
		} else if (bndt.getSanctnSttus().equals("3")) {
			bndt.setSanctnPnttm(today);
		}
		return bndtDAO.confmBndt(bndt);
	}

	/**
	 * 당직 명령 반려.
	 */
	@Override
	public boolean returnBndt(String bndtId) throws Exception {
		return bndtDAO.returnBndt(bndtId);
	}

	/**
	 * 당직 엑셀 다운로드.
	 */
	@Override
	public List<BndtVO> selectListExcel(BndtVO bndtVO) throws Exception {
		return bndtDAO.selectListExcel(bndtVO);
	}

	/**
	 * 담당자 (ID,NAME) / 담당자 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	@Override
	public List<BndtVO> selectChargerCheckList(BndtVO bndtVO) throws Exception {
		return bndtDAO.selectChargerCheckList(bndtVO);
	}
	
	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	@Override
	public List<BndtVO> selectCheckList(BndtVO bndtVO) throws Exception {
		return bndtDAO.selectCheckList(bndtVO);
	}
}
