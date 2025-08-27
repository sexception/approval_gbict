package egovframework.com.dam.per.service.impl;

import java.util.List;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.dam.per.service.KnoPersonal;
import egovframework.com.dam.per.service.KnoPersonalVO;
import egovframework.com.dam.per.service.KnoRepleVO;
import egovframework.com.dam.per.service.KnoSttemntVO;

import org.springframework.stereotype.Repository;

/**
 * 개요
 * - 개인지식정보에 대한 DAO 클래스를 정의한다.
 *
 * 상세내용
 * - 개인지식정보에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * - 개인지식정보의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 박종선
 * @version 1.0
 * @created 12-8-2010 오후 3:44:50
 */

@Repository("KnoPersonalDAO")
public class KnoPersonalDAO extends EgovComAbstractDAO {

	/**
	 * 등록된 개인지식 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	public List<?> selectKnoPersonalList(KnoPersonalVO searchVO) throws Exception {
		return  list("KnoPersonalDAO.selectKnoPersonalList", searchVO);
	}

	/**
	 * 개인지식 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 개인지식 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	public int selectKnoPersonalTotCnt(KnoPersonalVO searchVO) throws Exception {
		return  (Integer)select("KnoPersonalDAO.selectKnoPersonalTotCnt", searchVO);
	}

	/**
	 * 개인지식정보 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	public KnoPersonal selectKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		return (KnoPersonal)select("KnoPersonalDAO.selectKnoPersonal", knoPersonal);
	}

	/**
	 * 개인지식 정보를 신규로 등록한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	public void insertKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		insert("KnoPersonalDAO.insertKnoPersonal", knoPersonal);
	}

	/**
	 * 기 등록 된 개인지식 정보를 수정 한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	public void updateKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		update("KnoPersonalDAO.updateKnoPersonal", knoPersonal);
	}

	/**
	 * 기 등록된 개인지식 정보를 삭제한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	public void deleteKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		delete("KnoPersonalDAO.deleteKnoPersonal", knoPersonal);
	}
	/**
	 * 개인지식 리플 등록
	 *
	 * @param knoRepleVO
	 */
	public void registKnoPersonalReple(KnoRepleVO knoRepleVO) throws Exception {
		insert("KnoPersonalDAO.registKnoPersonalReple", knoRepleVO);
	}
	/**
	 * 개인지식 리플 삭제
	 *
	 * @param knoRepleVO
	 */
	public void deleteKnoPersonalReple(KnoRepleVO knoRepleVO)  throws Exception {
		update("KnoPersonalDAO.deleteKnoPersonalReple", knoRepleVO);
	}
	/**
	 * 개인지식 리플 조회
	 *
	 * @param knoRepleVO
	 */
	public List<?> selectKnoPersonalReple(KnoPersonal knoPersonal) throws Exception {
		return  list("KnoPersonalDAO.selectKnoPersonalReple", knoPersonal);
	}
	/**
	 * 지식 추천
	 *
	 * @param KnoPersonal
	 */
	public void updateKnoPersonalRecommend(KnoPersonal knoPersonal)  throws Exception {
		update("KnoPersonalDAO.updateKnoPersonalRecommend", knoPersonal);
	}
	/**
	 * 지식 신고 등록
	 *
	 * @param KnoSttemntVO
	 */
	public void knoSttemntRegist(KnoSttemntVO knoSttemntVO)  throws Exception {
		insert("KnoPersonalDAO.knoSttemntRegist", knoSttemntVO);
	}
	/**
	 * 지식 신고 유무 업데이트
	 *
	 * @param KnoPersonal
	 */
	public void knoSttemntAtUpdate(KnoPersonal knoPersonal)  throws Exception {
		update("KnoPersonalDAO.knoSttemntAtUpdate", knoPersonal);
	}
	/**
	 * 지식 즐겨찾기 추가
	 *
	 * @param KnoPersonal
	 */
	public void registKnoAddBkmk(KnoPersonal knoPersonal)  throws Exception {
		insert("KnoPersonalDAO.registKnoAddBkmk", knoPersonal);
	}
	/**
	 * 지식 즐겨찾기 삭제
	 *
	 * @param KnoPersonal
	 */
	public void deleteKnoBkmk(KnoPersonal knoPersonal)  throws Exception {
		delete("KnoPersonalDAO.deleteKnoBkmk", knoPersonal);
	}
	/**
	 * 지식 즐겨찾기 추가한 유저 리스트 
	 *
	 * @param KnoPersonal
	 */
	public List<?> selectKnoBkmkList(KnoPersonal knoPersonal)  throws Exception {
		return list("KnoPersonalDAO.selectKnoBkmkList", knoPersonal);
	}
	/**
	 * 지식 요청 등록
	 *
	 * @param KnoQnA
	 */
	public void insertKnoQnA(KnoPersonal knoPersonal)  throws Exception {
		insert("KnoPersonalDAO.insertKnoQnA", knoPersonal);
	}
	/**
	 * 등록된 지식Q&A 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	public List<?> selectKnoQnAList(KnoPersonalVO searchVO) throws Exception {
		return  list("KnoPersonalDAO.selectKnoQnAList", searchVO);
	}
	/**
	 * 지식Q&A 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	public KnoPersonal selectKnoQnA(KnoPersonal knoPersonal) throws Exception {
		return (KnoPersonal)select("KnoPersonalDAO.selectKnoQnA", knoPersonal);
	}

	/**
	 * 지식Q&A 정보 수정 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonal
	 */
	public void updateKnoQnA(KnoPersonal knoPersonal)  throws Exception {
		update("KnoPersonalDAO.updateKnoQnA", knoPersonal);
	}
	/**
	 * 지식Q&A 정보 삭제 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	public void deleteKnoQnA(KnoPersonal knoPersonal) throws Exception{
		update("KnoPersonalDAO.deleteKnoQnA", knoPersonal);
		
	}
	/**
	 * 지식마스터 관리자모드로 지식리스트 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	public List<?> selectKnoMasterMngrList(KnoPersonalVO searchVO) throws Exception {
		return  list("KnoPersonalDAO.selectKnoMasterMngrList", searchVO);
	}
	/**
	 * 지식 신고사유 조회 한다.
	 * @param KnoPersonal - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonal
	 */
	public List<?> selectSttemntPrvonshList(KnoPersonal knoPersonal)  throws Exception {
		return list("KnoPersonalDAO.selectSttemntPrvonshList", knoPersonal);
	}
	/**
	 * 기 등록된 개인지식 정보를 복구한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	public void recovryKnoPersonal(KnoPersonal knoPersonal)  throws Exception {
		update("KnoPersonalDAO.recovryKnoPersonal", knoPersonal);
	}
	/**
	 * 기 등록된 개인지식 정보를 일괄 폐기 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */

	public void DsuseKnoPersonal(KnoPersonal knoPersonal)  throws Exception {
		update("KnoPersonalDAO.DsuseKnoPersonal", knoPersonal);
	}

	/**
	 * 지식QnA 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	public int selectKnoQnATotCnt(KnoPersonalVO searchVO)  throws Exception {
		return (Integer)select("KnoPersonalDAO.selectKnoQnATotCnt", searchVO);
	}
	/**
	 * 지식마스터 관리자모드 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	public int selectKnoMasterMngrTotCnt(KnoPersonalVO searchVO)  throws Exception {
		return (Integer)select("KnoPersonalDAO.selectKnoMasterMngrTotCnt", searchVO);
	}
	/**
	 * 지식 즐겨찾기 조회
	 *
	 * @param KnoPersonal
	 */
	public KnoPersonal knoPersonalBkmk(KnoPersonal knoPersonal) throws Exception {
		return (KnoPersonal)select("KnoPersonalDAO.knoPersonalBkmk", knoPersonal);
	}

	/**
	 * 지식정보 답변 수정
	 *
	 * @param knoRepleVO
	 */
	public void updateKnoPersonalReple(KnoRepleVO knoRepleVO) {
		update("KnoPersonalDAO.updateKnoPersonalReple", knoRepleVO);
	}
	/**
	 * 지식정보 답변
	 *
	 * @param knoRepleVO
	 */
	public KnoRepleVO knoPersonalReple(KnoRepleVO knoRepleVO) {
		return (KnoRepleVO)select("KnoPersonalDAO.knoPersonalReple", knoRepleVO);
	}
}