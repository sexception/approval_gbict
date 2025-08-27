package egovframework.com.sppartners.vcatn.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;

@Repository("vacationDAO")
public class VacationDAO extends EgovComAbstractDAO {

	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVacationUseList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnUseList", vcatnCreatVO);
	}

	/**
	 * 휴가 사용 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public int selectVacationUseTotCnt(VcatnCreatVO vcatnCreatVO) {
		return (Integer)select("vcatnCreatDAO.selectVcatnUseTotCnt", vcatnCreatVO);
	}

	/**
	 * 등록된 휴가 일수 조회
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public int selectVacationCreatDayCnt(VcatnCreat vcatnCreat) throws Exception {
		Integer result = (Integer)select("vcatnCreatDAO.selectVcatnCreatDayCnt", vcatnCreat);
		if (result == null) {
			result = 0;
		}
		return result;
	}

	/**
	 * 휴가 사용 일수 조회
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public String selectVacationUseDayCnt(VcatnCreat vcatnCreat) throws Exception {
		return (String)select("vcatnCreatDAO.selectVcatnUseDayCnt", vcatnCreat);
	}

	/**
	 * 휴가 취소 승인 총 갯수
	 * @param vcatnCreat
	 * @return
	 */
	public String selectVacationCancelDaycnt(VcatnCreat vcatnCreat) {
		return (String) select("vcatnCreatDAO.selectVcatnCancelDayCnt", vcatnCreat);
	}

	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	public VcatnCancel selectVacationCancel(VcatnCancel vcatnCancel) {
		return (VcatnCancel) select("vcatnCreatDAO.selectVcatnCancel", vcatnCancel);
	}

	/**
	 * 휴가 사용 상세 정보
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public VcatnCreat selectVacationUse(VcatnCreat vcatnCreat) throws Exception {
		return (VcatnCreat)select("vcatnCreatDAO.selectVcatnUse", vcatnCreat);
	}

	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	public void insertVacationCancel(VcatnCancel vcatnCancel) {
		update("vcatnCreatDAO.insertVcatnCancel", vcatnCancel);
	}

	/**
	 * 등록 휴가 승인/반려
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public void updateVacationConfm(VcatnCreat vcatnCreat) {
		update("vcatnCreatDAO.updateVcatnConfm", vcatnCreat);
	}

	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	public void deleteVacationCancel(VcatnCancel vcatnCancel) {
		delete("vcatnCreatDAO.deleteVcatnCancel", vcatnCancel);
	}

	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVacationUse(VcatnCreat vcatnCreat)throws Exception {
		insert("vcatnCreatDAO.insertVcatnUse", vcatnCreat);
	}
	
	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVacationApprovalLine(VcatnCreat vcatnCreat)throws Exception {
		insert("vcatnCreatDAO.insertVcatnUse", vcatnCreat);
	}

	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVacationCancelList(VcatnCreatVO vcatnCreatVO) {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnCancelList", vcatnCreatVO);
	}

	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectCheckList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectCheckList", vcatnCreatVO);
	}

	/**
	 * 등록된 일정 체크
	 * @param VcatnCreatVO
	 * @return
	 */
	public int vacationCheck(VcatnCreat vcatnCreat) throws Exception {
		return (int) select("vcatnCreatDAO.vacationCheck", vcatnCreat);
	}
}
