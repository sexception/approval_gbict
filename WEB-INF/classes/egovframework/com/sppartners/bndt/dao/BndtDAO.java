package egovframework.com.sppartners.bndt.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.bndt.vo.Bndt;
import egovframework.com.sppartners.bndt.vo.BndtVO;

@Repository("bndtDAO")
public class BndtDAO extends EgovComAbstractDAO {

	/**
	 * 당직 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<BndtVO> selectList(BndtVO bndtVO) throws Exception {
		return (List<BndtVO>) list("bndtDAO.selectList", bndtVO);
	}

	/**
	 * 당직 총 개수.
	 */
	public int selectTotCnt(BndtVO bndtVO) throws Exception {
		return (int) select("bndtDAO.selectTotCnt", bndtVO);
	}

	/**
	 * 당직 상세조회.
	 */
	public BndtVO selectBndt(String bndtId) throws Exception {
		return (BndtVO) select("bndtDAO.selectBndt", bndtId);
	}

	/**
	 * 팀장 조회.
	 */
	public String selectTimhder(String excUserId) throws Exception {
		return (String) select("bndtDAO.selectTimhder", excUserId);
	}

	/**
	 * 당직 명령 등록.
	 */
	public void insertBndt(Bndt bndt) throws Exception {
		insert("bndtDAO.insertBndt", bndt);
	}

	/**
	 * 당직 명령 수정.
	 */
	public boolean updateBndt(Bndt bndt) throws Exception {
		return update("bndtDAO.updateBndt", bndt) > 0;
	}
	
	/**
	 * 당직 명령 수정 (관리자).
	 */
	public boolean updateAdminBndt(Bndt bndt) throws Exception {
		return update("bndtDAO.updateAdminBndt", bndt) > 0;
	}

	/**
	 * 당직 명령 삭제.
	 */
	public boolean deleteBndt(String bndtId) throws Exception {
		return delete("bndtDAO.deleteBndt", bndtId) > 0;
	}

	/**
	 * 당직 명령 수행 승인 요청.
	 */
	public boolean requstBndt(Bndt bndt) throws Exception {
		return update("bndtDAO.requstBndt", bndt) > 0;
	}

	/**
	 * 당직 명령 승인.
	 */
	public boolean confmBndt(Bndt bndt) throws Exception {
		return update("bndtDAO.confmBndt", bndt) > 0;
	}

	/**
	 * 당직 명령 반려.
	 */
	public boolean returnBndt(String bndtId) throws Exception {
		return update("bndtDAO.returnBndt", bndtId) > 0;
	}

	/**
	 * 당직 엑셀 다운로드.
	 */
	@SuppressWarnings("unchecked")
	public List<BndtVO> selectListExcel(BndtVO bndtVO) throws Exception {
		return (List<BndtVO>) list("bndtDAO.selectListExcel", bndtVO);
	}

	/**
	 * 담당자 (ID,NAME) / 담당자 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<BndtVO> selectChargerCheckList(BndtVO bndtVO) throws Exception {
		return (List<BndtVO>) list("bndtDAO.selectChargerCheckList", bndtVO);
	}
	
	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<BndtVO> selectCheckList(BndtVO bndtVO) throws Exception {
		return (List<BndtVO>) list("bndtDAO.selectCheckList", bndtVO);
	}
}
