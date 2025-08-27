package egovframework.com.sppartners.vcatn.service;

import java.util.List;

import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;

public interface VacationService {

	/**
	 * 휴가 사용 목록 조회
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	List<VcatnCreatVO> selectVacationUseList(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 사용 목록 총 갯수
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	int selectVacationUseTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 휴가 사용 일수 조회
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public String selectUseableVacationDayCnt(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	public VcatnCancel selectVacationCancel(VcatnCancel vcatnCancel) throws Exception;

	/**
	 * 휴가 사용 상세 정보
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	public VcatnCreat selectVacationUse(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	public void insertVacationCancel(VcatnCancel vcatnCancel) throws Exception;

	
	/**
	 * 등록 휴가 승인/반려
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	public void updateVacationConfm(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	public void deleteVacationCancel(VcatnCancel vcatnCancel) throws Exception;

	/**
	 * 휴가 사용 등록
	 * @param vcatnCreat
	 * @throws Exception
	 */
	public void insertVacationUse(VcatnCreat vcatnCreat) throws Exception;

	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	public List<VcatnCreatVO> selectVacationCancelList(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	List<VcatnCreatVO> selectCheckList(VcatnCreatVO vcatnCreatVO) throws Exception;

	/**
	 * 등록된 일정 체크
	 * @param vcatnCreat
	 * @throws Exception
	 */
	int vacationCheck(VcatnCreat vcatnCreat) throws Exception;
}
