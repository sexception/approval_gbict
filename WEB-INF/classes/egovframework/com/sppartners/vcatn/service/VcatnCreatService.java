package egovframework.com.sppartners.vcatn.service;

import java.util.List;

import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;

public interface VcatnCreatService {
	
	/**
	 * 휴가 생성 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public List<VcatnCreatVO> selectVcatnCreatList(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 생성 조회
	 *  
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public VcatnCreatVO selectVcatnCreat(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 생성 목록 총개수 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public int selectVcatnCreatTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 생성 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVcatnCreat(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 생성 수정
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void updateVcatnCreat(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 생성 삭제
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void deleteVcatnCreat(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVcatnUse(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	List<VcatnCreatVO> selectVcatnUseList(VcatnCreatVO vcatnCreatVO) throws Exception;
	
	/**
	 * 휴가 사용 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	int selectVcatnUseTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 사용 일수 조회
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public String selectUseableVcatnDayCnt(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 사용 상세 정보
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public VcatnCreat selectVcatnUse(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 사용 수정
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void updateVcatnUse(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 사용 삭제
	 * 
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void deleteVcatnUse(VcatnCreat vcatnCreat) throws Exception;
	/**
	 * 휴가 승인 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	List<VcatnCreatVO> selectVcatnConfmList(VcatnCreatVO vcatnCreatVO) throws Exception;
	/**
	 * 휴가 승인 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	int selectVcatnConfmTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception;
	
	/**
	 * 등록 휴가 승인/반려
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public void updateVcatnConfm(VcatnCreat vcatnCreat) throws Exception;
	
	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	public List<VcatnCreatVO> selectVcatnCancelList(VcatnCreatVO vcatnCreatVO) throws Exception;
	
	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	public void insertVcatnCancel(VcatnCancel vcatnCancel) throws Exception;
	
	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	public VcatnCancel selectVcatnCancel(VcatnCancel vcatnCancel) throws Exception;
	
	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	public void deleteVcatnCancel(VcatnCancel vcatnCancel) throws Exception;
}
