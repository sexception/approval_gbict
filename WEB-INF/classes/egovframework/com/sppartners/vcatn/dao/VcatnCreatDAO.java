package egovframework.com.sppartners.vcatn.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;

@Repository("vcatnCreatDAO")
public class VcatnCreatDAO extends EgovComAbstractDAO {

	/**
	 * 휴가 생성 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVcatnCreatList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnCreatList", vcatnCreatVO);
	}

	/**
	 * 휴가 생성 조회
	 */
	public VcatnCreatVO selectVcatnCreat(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (VcatnCreatVO) select("vcatnCreatDAO.selectVcatnCreat", vcatnCreatVO);
	}

	/**
	 * 생성된 휴가 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVcatnCreatByUser(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnCreatByUser", vcatnCreatVO);
	}
	
	/**
	 * 휴가 생성 목록 총개수 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public int selectVcatnCreatTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (Integer) select("vcatnCreatDAO.selectVcatnCreatTotCnt", vcatnCreatVO);
	}

	/**
	 * 휴가 생성 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		insert("vcatnCreatDAO.insertVcatnCreat", vcatnCreat);
	}

	/**
	 * 휴가 생성 수정
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void updateVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		update("vcatnCreatDAO.updateVcatnCreate", vcatnCreat);
	}

	/**
	 * 휴가 생성 삭제
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void deleteVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		delete("vcatnCreatDAO.deleteVcatnCreat", vcatnCreat);
	}

	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVcatnUse(VcatnCreat vcatnCreat)throws Exception {
		insert("vcatnCreatDAO.insertVcatnUse", vcatnCreat);
	}
	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVcatnUseList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnCreatList", vcatnCreatVO);
	}
	/**
	 * 등록된 휴가 일수 조회
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public int selectVcatnCreatDayCnt(VcatnCreat vcatnCreat) throws Exception {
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
	public String selectVcatnUseDayCnt(VcatnCreat vcatnCreat) throws Exception {
		return (String)select("vcatnCreatDAO.selectVcatnUseDayCnt", vcatnCreat);
	}
	/**
	 * 휴가 사용 상세 정보
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public VcatnCreat selectVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		return (VcatnCreat)select("vcatnCreatDAO.selectVcatnUse", vcatnCreat);
	}
	/**
	 * 휴가 사용 수정
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void updateVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		update("vcatnCreatDAO.updateVcatnUse", vcatnCreat);
	}
	/**
	 * 휴가 사용 삭제
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void deleteVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		delete("vcatnCreatDAO.deleteVcatnUse", vcatnCreat);
	}
	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVcatnConfmList(VcatnCreatVO vcatnCreatVO) {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnConfmList", vcatnCreatVO);
	}
	/**
	 * 등록 휴가 승인/반려
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public void updateVcatnConfm(VcatnCreat vcatnCreat) {
		update("vcatnCreatDAO.updateVcatnConfm", vcatnCreat);
	}
	/**
	 * 휴가 사용 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public int selectVcatnUseTotCnt(VcatnCreatVO vcatnCreatVO) {
		return (Integer)select("vcatnCreatDAO.selectVcatnUseTotCnt", vcatnCreatVO);
	}
	/**
	 * 휴가 승인 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public int selectVcatnConfmTotCnt(VcatnCreatVO vcatnCreatVO) {
		return (Integer)select("vcatnCreatDAO.selectVcatnConfmTotCnt", vcatnCreatVO);
	}
	
	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<VcatnCreatVO> selectVcatnCancelList(VcatnCreatVO vcatnCreatVO) {
		return (List<VcatnCreatVO>) list("vcatnCreatDAO.selectVcatnCancelList", vcatnCreatVO);
	}
	
	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	public VcatnCancel selectVcatnCancel(VcatnCancel vcatnCancel) {
		return (VcatnCancel) select("vcatnCreatDAO.selectVcatnCancel", vcatnCancel);
	}
	
	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	public void insertVcatnCancel(VcatnCancel vcatnCancel) {
		update("vcatnCreatDAO.insertVcatnCancel", vcatnCancel);
	}
	
	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	public void deleteVcatnCancel(VcatnCancel vcatnCancel) {
		delete("vcatnCreatDAO.deleteVcatnCancel", vcatnCancel);
	}
	
	/**
	 * 휴가 취소 승인 총 갯수
	 * @param vcatnCreat
	 * @return
	 */
	public String selectVcatnCancelDaycnt(VcatnCreat vcatnCreat) {
		return (String) select("vcatnCreatDAO.selectVcatnCancelDayCnt", vcatnCreat);
	}
}
