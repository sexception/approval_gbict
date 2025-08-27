package egovframework.com.sppartners.bndt.service;

import java.util.List;

import egovframework.com.sppartners.bndt.vo.Bndt;
import egovframework.com.sppartners.bndt.vo.BndtVO;

public interface BndtService {

	/**
	 * 당직 목록 조회.
	 */
	List<BndtVO> selectList(BndtVO bndtVO) throws Exception;

	/**
	 * 당직 총 개수.
	 */
	int selectTotCnt(BndtVO bndtVO) throws Exception;

	/**
	 * 당직 상세조회.
	 */
	BndtVO selectBndt(String bndtId) throws Exception;

	/**
	 * 팀장 조회.
	 */
	String selectTimhder(String charger) throws Exception;

	/**
	 * 당직 명령 등록.
	 */
	void insertBndt(Bndt bndt) throws Exception;

	/**
	 * 당직 명령 수정.
	 */
	boolean updateBndt(Bndt bndt) throws Exception;
	
	/**
	 * 당직 명령 수정 (관리자).
	 */
	boolean updateAdminBndt(Bndt bndt) throws Exception;

	/**
	 * 당직 명령 삭제.
	 */
	boolean deleteBndt(String bndtId) throws Exception;

	/**
	 * 당직 명령 수행 승인 요청.
	 */
	boolean requstBndt(Bndt bndt) throws Exception;

	/**
	 * 당직 명령 승인.
	 */
	boolean confmBndt(Bndt bndt) throws Exception;

	/**
	 * 당직 명령 반려.
	 */
	boolean returnBndt(String bndtId) throws Exception;

	/**
	 * 당직 엑셀 다운로드.
	 */
	List<BndtVO> selectListExcel(BndtVO bndtVO) throws Exception;

	/**
	 * 담당자 (ID,NAME) / 담당자 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	List<BndtVO> selectChargerCheckList(BndtVO bndtVO) throws Exception;
	
	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param BndtVO
	 * @return
	 */
	List<BndtVO> selectCheckList(BndtVO bndtVO) throws Exception;
}
