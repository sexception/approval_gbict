package egovframework.com.dam.per.service;

import java.util.List;


/**
 * 개요
 * - 개인지식정보에 대한 Service Interface를 정의한다.
 *
 * 상세내용
 * - 개인지식정보에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * - 개인지식정보의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 박종선
 * @version 1.0
 * @created 12-8-2010 오후 3:44:40
 */

public interface EgovKnoPersonalService {

	/**
	 * 등록된 개인지식 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	List<?> selectKnoPersonalList(KnoPersonalVO searchVO) throws Exception;

	/**
	 * 개인지식 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 개인지식 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	int selectKnoPersonalTotCnt(KnoPersonalVO searchVO) throws Exception;

	/**
	 * 개인지식정보 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	KnoPersonal selectKnoPersonal(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 개인지식 정보를 신규로 등록한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	void insertKnoPersonal(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 기 등록 된 개인지식 정보를 수정 한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	void updateKnoPersonal(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 기 등록된 개인지식 정보를 삭제한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	void deleteKnoPersonal(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 기 등록된 개인지식 정보를 복구한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	void recovryKnoPersonal(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 개인지식 리플 등록
	 *
	 * @param knoRepleVO
	 */
	void registKnoPersonalReple(KnoRepleVO knoRepleVO) throws Exception;
	
	/**
	 * 개인지식 리플 삭제
	 *
	 * @param knoRepleVO
	 */
	void deleteKnoPersonalReple(KnoRepleVO knoRepleVO) throws Exception;
	
	/**
	 * 개인지식 리플 조회
	 *
	 * @param KnoPersonal
	 */
	List<?> selectKnoPersonalReple(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 지식 추천
	 *
	 * @param KnoPersonal
	 */
	void updateKnoPersonalRecommend(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 지식 신고 등록
	 *
	 * @param KnoSttemntVO
	 */
	void knoSttemntRegist(KnoSttemntVO knoSttemntVO) throws Exception;

	/**
	 * 지식 신고 유무 업데이트
	 *
	 * @param KnoPersonal
	 */
	void knoSttemntAtUpdate(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 지식 즐겨찾기 추가
	 *
	 * @param KnoPersonal
	 */
	void registKnoAddBkmk(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 지식 즐겨찾기 삭제
	 *
	 * @param KnoPersonal
	 */
	void deleteKnoBkmk(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 지식 즐겨찾기 추가한 유저 리스트
	 *
	 * @param KnoPersonal
	 */
	List<?> selectKnoBkmkList(KnoPersonal knoPersonal) throws Exception;

	/**
	 * 지식 요청 등록
	 *
	 * @param KnoQnA
	 */
	void insertKnoQnA(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 등록된 지식Q&A 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	List<?> selectKnoQnAList(KnoPersonalVO searchVO) throws Exception;
	
	/**
	 * 지식Q&A 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	KnoPersonal selectKnoQnA(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 지식Q&A 정보 수정 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	void updateKnoQnA(KnoPersonal knoPersonal) throws Exception;
	/**
	 * 지식Q&A 정보 삭제 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	void deleteKnoQnA(KnoPersonal knoPersonal) throws Exception;
	/**
	 * 지식마스터 관리자모드로 지식리스트 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	List<?> selectKnoMasterMngrList(KnoPersonalVO searchVO) throws Exception;
	/**
	 * 지식 신고사유 조회 한다.
	 * @param KnoPersonal - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonal
	 */
	List<?> selectSttemntPrvonshList(KnoPersonal knoPersonal)  throws Exception;
	
	/**
	 * 기 등록된 개인지식 정보를 일괄 삭제/복구 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	void deleteKnoPersonalList(KnoPersonal knoPersonal) throws Exception;
	/**
	 * 기 등록된 개인지식 정보를 일괄 폐기 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	void DsuseKnoPersonal(KnoPersonal knoPersonal)  throws Exception;

	/**
	 * 지식QnA 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	int selectKnoQnATotCnt(KnoPersonalVO searchVO)  throws Exception;
	/**
	 * 지식마스터 관리자모드 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	public int selectKnoMasterMngrTotCnt(KnoPersonalVO searchVO)  throws Exception;

	/**
	 * 지식 즐겨찾기 조회
	 *
	 * @param KnoPersonal
	 */
	KnoPersonal knoPersonalBkmk(KnoPersonal knoPersonal) throws Exception;
	
	/**
	 * 지식정보 답변 수정
	 *
	 * @param knoRepleVO
	 */
	void updateKnoPersonalReple(KnoRepleVO knoRepleVO);
	/**
	 * 지식정보 답변
	 *
	 * @param knoRepleVO
	 */
	KnoRepleVO knoPersonalReple(KnoRepleVO knoRepleVO);

}