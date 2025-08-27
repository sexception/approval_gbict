package egovframework.com.dam.per.service.impl;

import java.util.List;

import egovframework.com.dam.map.mat.service.MapMaterialVO;
import egovframework.com.dam.map.mat.service.impl.MapMaterialDAO;
import egovframework.com.dam.per.service.EgovKnoPersonalService;
import egovframework.com.dam.per.service.KnoPersonal;
import egovframework.com.dam.per.service.KnoPersonalVO;
import egovframework.com.dam.per.service.KnoRepleVO;
import egovframework.com.dam.per.service.KnoSttemntVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;


/**
 * 개요
 * - 개인지식정보에 대한 ServiceImpl 클래스를 정의한다.
 *
 * 상세내용
 * - 개인지식정보에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * - 개인지식정보의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 박종선
 * @version 1.0
 * @created 12-8-2010 오후 3:44:41
 */

@Service("KnoPersonalService")
public class EgovKnoPersonalServiceImpl extends EgovAbstractServiceImpl implements EgovKnoPersonalService {

	@Resource(name="KnoPersonalDAO")
	private KnoPersonalDAO KnoPersonalDAO;
	
	@Resource(name="MapMaterialDAO")
	private MapMaterialDAO MapMaterialDAO;


    /** ID Generation */
	@Resource(name="egovDamManageIdGnrService")
	private EgovIdGnrService idgenService;
	
	@Resource(name="knoRepleIdGnrService")
	private EgovIdGnrService idgenKnoRepleService;
	
	@Resource(name="knoSttemntIdGnrService")
	private EgovIdGnrService idgenKnoSttemntService;

	/**
	 * 등록된 개인지식 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public List<?> selectKnoPersonalList(KnoPersonalVO searchVO) throws Exception {
		return KnoPersonalDAO.selectKnoPersonalList(searchVO);
	}

	/**
	 * 개인지식 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 개인지식 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public int selectKnoPersonalTotCnt(KnoPersonalVO searchVO) throws Exception {
		return KnoPersonalDAO.selectKnoPersonalTotCnt(searchVO);
	}

	/**
	 * 개인지식정보 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public KnoPersonal selectKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		KnoPersonal kpm = KnoPersonalDAO.selectKnoPersonal(knoPersonal);
		return kpm;
	}

	/**
	 * 개인지식 정보를 신규로 등록한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	@Override
	public void insertKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		egovLogger.debug(knoPersonal.toString());

		String knoId = idgenService.getNextStringId();
		knoPersonal.setKnoId(knoId);

		KnoPersonalDAO.insertKnoPersonal(knoPersonal);
	}

	/**
	 * 기 등록 된 개인지식 정보를 수정 한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	@Override
	public void updateKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.updateKnoPersonal(knoPersonal);
	}

	/**
	 * 기 등록된 개인지식 정보를 삭제한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	@Override
	public void deleteKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.deleteKnoPersonal(knoPersonal);
	}

	/**
	 * 개인지식 리플 등록
	 *
	 * @param knoRepleVO
	 */
	public void registKnoPersonalReple(KnoRepleVO knoRepleVO) throws Exception {
		String knoRepleId = idgenKnoRepleService.getNextStringId();
		knoRepleVO.setKnoRepleId(knoRepleId);
		KnoPersonalDAO.registKnoPersonalReple(knoRepleVO);
	}
	
	/**
	 * 개인지식 리플 삭제
	 *
	 * @param knoRepleVO
	 */
	public void deleteKnoPersonalReple(KnoRepleVO knoRepleVO) throws Exception {
		KnoPersonalDAO.deleteKnoPersonalReple(knoRepleVO);
	}

	/**
	 * 개인지식 리플 조회
	 *
	 * @param KnoPersonal
	 */
	public List<?> selectKnoPersonalReple(KnoPersonal knoPersonal) throws Exception {
		return KnoPersonalDAO.selectKnoPersonalReple(knoPersonal);
	}

	/**
	 * 지식 추천
	 *
	 * @param KnoPersonal
	 */
	public void updateKnoPersonalRecommend(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.updateKnoPersonalRecommend(knoPersonal);
		
	}

	/**
	 * 지식 신고 등록
	 *
	 * @param KnoSttemntVO
	 */
	public void knoSttemntRegist(KnoSttemntVO knoSttemntVO) throws Exception {
		String knoSttemntId =idgenKnoSttemntService.getNextStringId();
		knoSttemntVO.setKnoSttemntId(knoSttemntId);
		KnoPersonalDAO.knoSttemntRegist(knoSttemntVO);
	}

	/**
	 * 지식 신고 유무 업데이트
	 *
	 * @param KnoPersonal
	 */
	public void knoSttemntAtUpdate(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.knoSttemntAtUpdate(knoPersonal);
	}

	/**
	 * 지식 즐겨찾기 추가
	 *
	 * @param KnoPersonal
	 */
	public void registKnoAddBkmk(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.registKnoAddBkmk(knoPersonal);
		
	}
	
	/**
	 * 지식 즐겨찾기 추가
	 *
	 * @param KnoPersonal
	 */
	public void deleteKnoBkmk(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.deleteKnoBkmk(knoPersonal);
		
	}
	
	/**
	 * 지식 즐겨찾기 추가한 유저 리스트
	 *
	 * @param KnoPersonal
	 */
	public List<?> selectKnoBkmkList(KnoPersonal knoPersonal) throws Exception {
		return KnoPersonalDAO.selectKnoBkmkList(knoPersonal);
		
	}

	/**
	 * 지식 요청 등록
	 *
	 * @param KnoQnA
	 */
	public void insertKnoQnA(KnoPersonal knoPersonal) throws Exception {
		String knoId = idgenService.getNextStringId();
		knoPersonal.setKnoId(knoId);
		KnoPersonalDAO.insertKnoQnA(knoPersonal);
	}
	/**
	 * 등록된 지식Q&A 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public List<?> selectKnoQnAList(KnoPersonalVO searchVO) throws Exception {
		return KnoPersonalDAO.selectKnoQnAList(searchVO);
	}

	/**
	 * 지식Q&A 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public KnoPersonal selectKnoQnA(KnoPersonal knoPersonal) throws Exception {
		KnoPersonal selectKnoQnA = KnoPersonalDAO.selectKnoQnA(knoPersonal);
		return selectKnoQnA;
	}

	/**
	 * 지식Q&A 정보 수정 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 * @return String - 개인지식 VO
	 *
	 * @param KnoPersonal
	 */
	@Override
	public void updateKnoQnA(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.updateKnoQnA(knoPersonal);
		
	}
	/**
	 * 지식Q&A 정보 삭제 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	@Override
	public void deleteKnoQnA(KnoPersonal knoPersonal) throws Exception{
		KnoPersonalDAO.deleteKnoQnA(knoPersonal);
		
	}
		/**
		 * 지식마스터 관리자모드로 지식리스트 조회 한다.
		 * @param KnoPersonalVO - 개인지식 VO
		 * @return String - 개인지식정보 목록
		 *
		 * @param KnoPersonalVO
		 */
	@Override
	public List<?> selectKnoMasterMngrList(KnoPersonalVO searchVO) throws Exception{
		return KnoPersonalDAO.selectKnoMasterMngrList(searchVO);
		}
	/**
	 * 지식 신고사유 조회 한다.
	 * @param KnoPersonal - 개인지식 VO
	 * @return String - 개인지식정보 목록
	 *
	 * @param KnoPersonal
	 */
	@Override
	public List<?> selectSttemntPrvonshList(KnoPersonal knoPersonal)  throws Exception {
		return KnoPersonalDAO.selectSttemntPrvonshList(knoPersonal);
	}
	/**
	 * 기 등록된 개인지식 정보를 복구한다.
	 * @param KnoNm - 개인지식정보 model
	 *
	 * @param KnoNm
	 */
	@Override
	public void recovryKnoPersonal(KnoPersonal knoPersonal) throws Exception {
		KnoPersonalDAO.recovryKnoPersonal(knoPersonal);
	}
	
	/**
	 * 기 등록된 개인지식 정보를 일괄 삭제/복구 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	@Override
	public void deleteKnoPersonalList(KnoPersonal knoPersonal) throws Exception {
		KnoRepleVO knoRepleVO = new KnoRepleVO();
		String[] knoIds = knoPersonal.getKnoId().split(",");
		knoRepleVO.setLastUpdusrId(knoPersonal.getLastUpdusrId());

		if(knoPersonal.getKnoListKind()==13){
			knoRepleVO.setDeleteAt("Y");
			for(int i=0; i<knoIds.length; i++){
				knoPersonal.setKnoId(knoIds[i]);
				knoRepleVO.setKnoId(knoIds[i]);
				KnoPersonalDAO.deleteKnoPersonal(knoPersonal);
				KnoPersonalDAO.deleteKnoPersonalReple(knoRepleVO);
			}
		}
		else if (knoPersonal.getKnoListKind()==12){
			knoRepleVO.setDeleteAt("N");
			for(int i=0; i<knoIds.length; i++){
				knoPersonal.setKnoId(knoIds[i]);
				knoRepleVO.setKnoId(knoIds[i]);
				KnoPersonalDAO.recovryKnoPersonal(knoPersonal);
				KnoPersonalDAO.deleteKnoPersonalReple(knoRepleVO);
			}
		}
		
	}
	/**
	 * 기 등록된 개인지식 정보를 일괄 폐기 한다.
	 * @param KnoPersonal - 개인지식정보 VO
	 *
	 * @param KnoPersonal
	 */
	@Override
	public void DsuseKnoPersonal(KnoPersonal knoPersonal)  throws Exception {
		KnoRepleVO knoRepleVO = new KnoRepleVO();
		String[] knoIds = knoPersonal.getKnoId().split(",");
		knoRepleVO.setDeleteAt("N");
		knoRepleVO.setLastUpdusrId(knoPersonal.getLastUpdusrId());
		for(int i=0; i<knoIds.length; i++){
			knoPersonal.setKnoId(knoIds[i]);
			knoRepleVO.setKnoId(knoIds[i]);
			KnoPersonalDAO.DsuseKnoPersonal(knoPersonal);
			KnoPersonalDAO.deleteKnoPersonalReple(knoRepleVO);
		}
	}

	/**
	 * 지식QnA 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	@Override
	public int selectKnoQnATotCnt(KnoPersonalVO searchVO)  throws Exception {
		return KnoPersonalDAO.selectKnoQnATotCnt(searchVO);
	}
	/**
	 * 지식마스터 관리자모드 목록 총 갯수를 조회한다.
	 * @param KnoPersonalVO - 개인지식 Vo
	 * @return int - 지식QnA 토탈 카운트 수
	 *
	 * @param KnoPersonalVO
	 */
	public int selectKnoMasterMngrTotCnt(KnoPersonalVO searchVO)  throws Exception {
		return KnoPersonalDAO.selectKnoMasterMngrTotCnt(searchVO);
	}
	/**
	 * 지식 즐겨찾기 조회
	 *
	 * @param KnoPersonal
	 */
	@Override
	public KnoPersonal knoPersonalBkmk(KnoPersonal knoPersonal) throws Exception {
		return KnoPersonalDAO.knoPersonalBkmk(knoPersonal);
	}
	/**
	 * 지식정보 답변 수정
	 *
	 * @param knoRepleVO
	 */
	@Override
	public void updateKnoPersonalReple(KnoRepleVO knoRepleVO) {
		KnoPersonalDAO.updateKnoPersonalReple(knoRepleVO);
	}
	/**
	 * 지식정보 답변
	 *
	 * @param knoRepleVO
	 */
	public KnoRepleVO knoPersonalReple(KnoRepleVO knoRepleVO) {
		return KnoPersonalDAO.knoPersonalReple(knoRepleVO);
	}
}